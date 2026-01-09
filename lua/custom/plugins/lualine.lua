-- Elements configuration
local searchcount = {
  'searchcount',
  padding = { left = 1, right = 1 },
}

local selectioncount = {
  'selectioncount',
  icon = '󰫙',
  padding = { left = 1, right = 1 },
}

local branch = {
  'branch',
  icon = '󰊢 '
}

local diagnostics = {
  'diagnostics',
  update_in_insert = false,
  -- always_visible = true,
  symbols = { error = "  ", warn = "  ", hint = "󰌶  ", info = "󰋽  " },
}

local progress = {
  'progress',
  icon = " ",
  padding = { left = 1, right = 1 }

}

local diff = {
  'diff',
  symbols = { added = '  ', modified = '  ', removed = '  ' },
  padding = { left = 1, right = 1 }
}

local encoding = {
  'encoding',
  fmt = function(str) return string.upper(str) end,
  padding = { left = 1, right = 1 }
}

local tabsize = {
  function()
    local type = vim.bo.expandtab and "Spaces" or "Tabs"
    local size = vim.bo.expandtab and vim.bo.shiftwidth or vim.bo.tabstop
    return type .. ":" .. size
  end,
  padding = { left = 1, right = 1 },
  cond = function()
    return vim.bo.filetype ~= ""
  end,
}

local file_name = {
  'filename',
  file_status = false,
  path = 3,
  color = { fg = "#ea9a97" }
}

local theme = {
  function() return "󰉦  " .. vim.g.colors_name end,
  padding = { left = 1, right = 1 }
}

local debug_status = {
  function() return "  " .. require("dap").status() end,
  cond = function() return package.loaded["dap"] and require("dap").status() ~= "" end,
}

local commandHistory = {
  function() return " : " .. require("noice").api.status.command.get() end,
  cond = function() return package.loaded["noice"] and require("noice").api.status.command.has() end,
}

-- local statusMode = {
--   function() return require("noice").api.status.mode.get() end,
--   cond = function() return package.loaded["noice"] and require("noice").api.status.mode.has() end,
-- }

local autosessions = {
  function()
    return require('auto-session').current_session_name() or ''
  end,
}

local lsp_clients = function()
  local clients = vim.lsp.get_clients()
  local clients_lists = {}
  local copilot = nil

  for _, client in pairs(clients) do
    local name = client.name
    if client.name == "copilot" then
      copilot = "  "
      goto continue
    end

    table.insert(clients_lists, name)

    ::continue::
  end

  if copilot ~= nil then
    table.insert(clients_lists, copilot)
  end

  if copilot ~= nil and table.getn(clients_lists) == 1 then
    return table.concat(clients_lists, " ")
  end

  return '  LSP: ' .. table.concat(clients_lists, " ")
end

return {
  'nvim-lualine/lualine.nvim',
  event = "VeryLazy",
  config = function()
    require('lualine').setup {
      options = {
        icons_enabled = true,
        globalstatus = true,
        -- theme = 'rose-pine',
        component_separators = { left = ' ', right = '' },
        -- component_separators = { left = '', right = '' },
        -- section_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
      },
      sections = {
        lualine_a = { 'mode', searchcount, selectioncount },
        lualine_b = { branch, diff, diagnostics },
        -- lualine_c = { 'filename', 'filetype'},
        -- lualine_c = { commandHistory, statusMode },
        lualine_c = { file_name, autosessions },
        lualine_x = { theme, commandHistory, lsp_clients, debug_status, tabsize, encoding, 'fileformat' },
        lualine_y = { progress },
        lualine_z = { 'location' }
      },
    }
  end,
}
