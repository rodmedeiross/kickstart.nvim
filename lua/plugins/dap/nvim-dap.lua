-- Debug Adapter Protocol client. Adapters and launch configurations are declared
-- per language in plugins/dap/languages/*.lua; the UI lives in plugins/dap/dap-ui.lua.
local languages = { 'go', 'javascript', 'dotnet' }

local function dap_fn(name)
  return function()
    require('dap')[name]()
  end
end

return {
  'mfussenegger/nvim-dap',
  dependencies = {
    'rcarriga/nvim-dap-ui',
    -- launch.json files often contain comments, which plain JSON cannot parse
    { 'Joakker/lua-json5', build = './install.sh' },
  },
  keys = {
    { '<F5>', dap_fn 'continue', desc = 'Debug: Start/Continue' },
    { '<leader>di', dap_fn 'step_into', desc = 'Debug: Step [I]nto' },
    { '<leader>do', dap_fn 'step_over', desc = 'Debug: Step [O]ver' },
    { '<leader>dso', dap_fn 'step_out', desc = 'Debug: [S]tep [O]ut' },
    { '<leader>dt', dap_fn 'terminate', desc = 'Debug: [T]erminate' },
    { '<leader>dr', dap_fn 'run_last', desc = 'Debug: [R]un last' },
    {
      '<leader>dR',
      function()
        require('dap').repl.open()
      end,
      desc = 'Debug: Open [R]EPL',
    },
    { '<leader>b', dap_fn 'toggle_breakpoint', desc = 'Debug: Toggle [B]reakpoint' },
    {
      '<leader>B',
      function()
        require('dap').set_breakpoint(vim.fn.input 'Breakpoint condition: ')
      end,
      desc = 'Debug: Conditional [B]reakpoint',
    },
  },
  config = function()
    local dap = require 'dap'

    for _, language in ipairs(languages) do
      local spec = require('plugins.dap.languages.' .. language)
      for name, adapter in pairs(spec.adapters) do
        dap.adapters[name] = adapter
      end
      for filetype, configurations in pairs(spec.configurations) do
        dap.configurations[filetype] = configurations
      end
    end

    -- .vscode/launch.json is read automatically on continue; map its types to filetypes
    local vscode = require 'dap.ext.vscode'
    local js_filetypes = { 'typescript', 'javascript', 'typescriptreact', 'javascriptreact' }
    for _, type in ipairs { 'pwa-node', 'node', 'chrome', 'pwa-chrome' } do
      vscode.type_to_filetypes[type] = js_filetypes
    end

    local has_json5, json5 = pcall(require, 'json5')
    if has_json5 then
      vscode.json_decode = json5.parse
    end
  end,
}
