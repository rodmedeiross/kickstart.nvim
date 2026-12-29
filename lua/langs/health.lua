-- :checkhealth langs
local M = {}

local function sorted_keys(tbl)
  local keys = vim.tbl_keys(tbl)
  table.sort(keys)
  return keys
end

-- Visual Studio Build Tools are found by the parser build without being on PATH
local function msvc_installed()
  local program_files = vim.env['ProgramFiles(x86)']
  if not program_files then
    return false
  end
  return vim.uv.fs_stat(vim.fs.joinpath(program_files, 'Microsoft Visual Studio', 'Installer', 'vswhere.exe')) ~= nil
end

local function check_editor()
  local health = vim.health
  local platform = require 'core.platform'
  health.start 'Editor prerequisites'

  if vim.fn.has 'nvim-0.12' == 1 then
    health.ok('Neovim ' .. tostring(vim.version()))
  else
    health.error('Neovim 0.12 or newer is required, found ' .. tostring(vim.version()))
  end

  local required = {
    { names = { 'git' }, why = 'plugin manager' },
    { names = { 'curl', 'wget' }, why = 'Mason and parser downloads' },
    { names = { 'tar' }, why = 'Mason and parser downloads' },
    { names = { 'cc', 'gcc', 'clang', 'cl', 'zig' }, why = 'compiles treesitter parsers', found_elsewhere = msvc_installed },
    { names = { 'tree-sitter' }, why = 'builds treesitter parsers (Mason installs it on first start)' },
    { names = { 'rg' }, why = 'live grep in Telescope' },
  }
  for _, tool in ipairs(required) do
    local found = platform.first_executable(tool.names)
    if found then
      health.ok(found)
    elseif tool.found_elsewhere and tool.found_elsewhere() then
      health.ok(tool.names[1] .. ' (Visual Studio Build Tools)')
    else
      health.error(('%s not found: %s'):format(table.concat(tool.names, ' / '), tool.why), { 'Run scripts/bootstrap.sh or scripts/bootstrap.ps1' })
    end
  end
end

local function check_languages()
  local health = vim.health
  local langs = require 'langs'
  health.start 'Languages'

  -- Server commands are only known once nvim-lspconfig is loaded
  pcall(function()
    require('lazy').load { plugins = { 'nvim-lspconfig' } }
  end)

  local active = langs.active()
  for _, name in ipairs(sorted_keys(active)) do
    local spec = active[name]
    local problems = {}
    local lsp = type(spec.lsp) == 'function' and spec.lsp() or spec.lsp or {}
    for server in pairs(lsp) do
      local config = vim.lsp.config[server]
      local cmd = config and config.cmd
      if type(cmd) == 'table' and vim.fn.executable(cmd[1]) == 0 then
        table.insert(problems, ('%s: `%s` is not installed yet'):format(server, cmd[1]))
      end
    end
    if #problems == 0 then
      health.ok(name)
    else
      health.warn(name, problems)
    end
  end

  local skipped = langs.skipped()
  for _, name in ipairs(sorted_keys(skipped)) do
    health.info(('%s: off on this machine, missing %s'):format(name, table.concat(skipped[name], ', ')))
  end
end

function M.check()
  check_editor()
  check_languages()
end

return M
