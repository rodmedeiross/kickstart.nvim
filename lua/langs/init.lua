-- Language registry. Every other file in this folder describes one language (or one
-- family of languages) and returns a table with any of these fields:
--
--   requires    executables that must be on PATH. An entry can be a list of alternatives
--               ({ 'python3', 'python' }). When something is missing the file is skipped.
--   enabled     function for a requirement that is more than an executable on PATH;
--               returns false plus what is missing, and the file is skipped
--   treesitter  parser names
--   tools       Mason package names (servers, formatters, debug adapters)
--   lsp         server name -> overrides for vim.lsp.config ({} keeps nvim-lspconfig defaults)
--   format      filetype -> conform.nvim formatters
--   dap         { adapters = { name = adapter }, configurations = { filetype = { ... } } }
--   plugins     lazy.nvim specs for plugins that only make sense with this language
--
-- `lsp` and `dap` may be functions returning those tables; they run after Mason is on PATH.
-- Adding a language is adding a file here. Removing one is deleting its file.
local M = {}

local reserved = { init = true, health = true }
local active, skipped

local function missing_requirements(spec)
  local platform = require 'core.platform'
  local missing = {}
  for _, requirement in ipairs(spec.requires or {}) do
    local alternatives = type(requirement) == 'table' and requirement or { requirement }
    if not platform.first_executable(alternatives) then
      table.insert(missing, table.concat(alternatives, ' or '))
    end
  end
  if spec.enabled then
    local ok, reason = spec.enabled()
    if not ok then
      table.insert(missing, reason or 'a requirement of its own')
    end
  end
  return missing
end

local function load()
  active, skipped = {}, {}
  for _, path in ipairs(vim.api.nvim_get_runtime_file('lua/langs/*.lua', true)) do
    local name = vim.fn.fnamemodify(path, ':t:r')
    if not reserved[name] then
      local spec = require('langs.' .. name)
      local missing = missing_requirements(spec)
      if #missing == 0 then
        active[name] = spec
      else
        skipped[name] = missing
      end
    end
  end
end

local function resolve(value)
  if type(value) == 'function' then
    return value() or {}
  end
  return value or {}
end

-- Languages in use on this machine: name -> spec
function M.active()
  if not active then
    load()
  end
  return active
end

-- Languages left out on this machine: name -> missing executables
function M.skipped()
  M.active()
  return skipped
end

local function collect_list(field)
  local seen, list = {}, {}
  for _, spec in pairs(M.active()) do
    for _, item in ipairs(spec[field] or {}) do
      if not seen[item] then
        seen[item] = true
        table.insert(list, item)
      end
    end
  end
  table.sort(list)
  return list
end

function M.treesitter()
  return collect_list 'treesitter'
end

function M.tools()
  return collect_list 'tools'
end

-- lazy.nvim specs declared by the active languages
function M.plugins()
  local specs = {}
  for _, spec in pairs(M.active()) do
    vim.list_extend(specs, spec.plugins or {})
  end
  return specs
end

-- server name -> vim.lsp.config overrides
function M.servers()
  local servers = {}
  for _, spec in pairs(M.active()) do
    for name, config in pairs(resolve(spec.lsp)) do
      servers[name] = config
    end
  end
  return servers
end

-- filetype -> formatters
function M.formatters()
  local formatters = {}
  for _, spec in pairs(M.active()) do
    for filetype, list in pairs(spec.format or {}) do
      formatters[filetype] = list
    end
  end
  return formatters
end

function M.dap()
  local result = { adapters = {}, configurations = {} }
  for _, spec in pairs(M.active()) do
    local dap = resolve(spec.dap)
    for name, adapter in pairs(dap.adapters or {}) do
      result.adapters[name] = adapter
    end
    for filetype, configurations in pairs(dap.configurations or {}) do
      result.configurations[filetype] = configurations
    end
  end
  return result
end

return M
