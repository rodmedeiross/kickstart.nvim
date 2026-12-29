-- Debugger windows (scopes, stack, breakpoints, console) and inline variable values.
-- Opens when a session starts and closes when it ends.
return {
  'rcarriga/nvim-dap-ui',
  dependencies = { 'nvim-neotest/nvim-nio', 'theHamsta/nvim-dap-virtual-text' },
  keys = {
    {
      '<F7>',
      function()
        require('dapui').toggle()
      end,
      desc = 'Debug: Toggle UI',
    },
  },
  config = function()
    local dap = require 'dap'
    local dapui = require 'dapui'

    dapui.setup {
      icons = { expanded = '▾', collapsed = '▸', current_frame = '*' },
      controls = {
        icons = {
          pause = '⏸',
          play = '',
          step_into = '',
          step_over = '',
          step_out = '',
          step_back = '',
          run_last = '',
          terminate = '',
          disconnect = '',
        },
      },
      floating = {
        border = 'single',
        mappings = { close = { 'q', '<Esc>' } },
      },
    }

    require('nvim-dap-virtual-text').setup {
      highlight_new_as_changed = true,
      commented = true,
    }

    dap.listeners.after.event_initialized['dapui_config'] = dapui.open
    dap.listeners.before.event_terminated['dapui_config'] = dapui.close
    dap.listeners.before.event_exited['dapui_config'] = dapui.close
  end,
}
