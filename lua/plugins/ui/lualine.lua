local searchcount = { 'searchcount', padding = { left = 1, right = 1 } }
local selectioncount = { 'selectioncount', icon = '󰫙', padding = { left = 1, right = 1 } }
local branch = { 'branch', icon = '󰊢 ' }
local progress = { 'progress', icon = ' ', padding = { left = 1, right = 1 } }

local diagnostics = {
  'diagnostics',
  update_in_insert = false,
  symbols = { error = '  ', warn = '  ', hint = '󰌶  ', info = '󰋽  ' },
}

local diff = {
  'diff',
  symbols = { added = '  ', modified = '  ', removed = '  ' },
  padding = { left = 1, right = 1 },
}

local encoding = {
  'encoding',
  fmt = string.upper,
  padding = { left = 1, right = 1 },
}

local tabsize = {
  function()
    local kind = vim.bo.expandtab and 'Spaces' or 'Tabs'
    local size = vim.bo.expandtab and vim.bo.shiftwidth or vim.bo.tabstop
    return kind .. ':' .. size
  end,
  padding = { left = 1, right = 1 },
  cond = function()
    return vim.bo.filetype ~= ''
  end,
}

local file_name = { 'filename', file_status = false, path = 3, color = { fg = '#ea9a97' } }

local theme = {
  function()
    return '󰉦  ' .. vim.g.colors_name
  end,
  padding = { left = 1, right = 1 },
}

local debug_status = {
  function()
    return '  ' .. require('dap').status()
  end,
  cond = function()
    return package.loaded['dap'] and require('dap').status() ~= ''
  end,
}

local command_history = {
  function()
    return ' : ' .. require('noice').api.status.command.get()
  end,
  cond = function()
    return package.loaded['noice'] and require('noice').api.status.command.has()
  end,
}

local session = {
  function()
    return require('auto-session.lib').current_session_name(true) or ''
  end,
}

-- LSP clients attached to the current buffer
local lsp_clients = function()
  local names = vim.tbl_map(function(client)
    return client.name
  end, vim.lsp.get_clients { bufnr = 0 })
  if #names == 0 then
    return ''
  end
  return '  LSP: ' .. table.concat(names, ' ')
end

return {
  'nvim-lualine/lualine.nvim',
  event = 'VeryLazy',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  opts = {
    options = {
      icons_enabled = true,
      globalstatus = true,
      component_separators = { left = ' ', right = '' },
      section_separators = { left = '', right = '' },
    },
    sections = {
      lualine_a = { 'mode', searchcount, selectioncount },
      lualine_b = { branch, diff, diagnostics },
      lualine_c = { file_name, session },
      lualine_x = { theme, command_history, lsp_clients, debug_status, tabsize, encoding, 'fileformat' },
      lualine_y = { progress },
      lualine_z = { 'location' },
    },
  },
}
