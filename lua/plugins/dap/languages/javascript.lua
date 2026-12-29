-- JavaScript / TypeScript debugging through vscode-js-debug (Mason: js-debug-adapter)
local js_debug = vim.fn.stdpath 'data' .. '/mason/bin/js-debug-adapter'

local function js_debug_adapter()
  return {
    type = 'server',
    host = 'localhost',
    port = '${port}',
    executable = { command = js_debug, args = { '${port}' } },
  }
end

local node = {
  {
    type = 'pwa-node',
    request = 'launch',
    name = 'Launch file',
    program = '${file}',
    cwd = '${workspaceFolder}',
    sourceMaps = true,
    console = 'integratedTerminal',
    skipFiles = { '<node_internals>/**' },
  },
  {
    type = 'pwa-node',
    request = 'attach',
    name = 'Attach to process',
    processId = function()
      return require('dap.utils').pick_process()
    end,
    cwd = '${workspaceFolder}',
    sourceMaps = true,
    skipFiles = { '<node_internals>/**' },
  },
  {
    type = 'pwa-node',
    request = 'launch',
    name = 'Vitest: current file',
    cwd = '${workspaceFolder}',
    program = '${workspaceFolder}/node_modules/vitest/vitest.mjs',
    args = { '--threads', 'false', 'run', '${file}' },
    autoAttachChildProcesses = true,
    smartStep = true,
    console = 'integratedTerminal',
    skipFiles = { '<node_internals>/**', 'node_modules/**' },
  },
}

local chrome = {
  type = 'pwa-chrome',
  request = 'launch',
  name = 'Chrome (localhost:3000)',
  url = 'http://localhost:3000',
  webRoot = '${workspaceFolder}',
}

return {
  adapters = {
    ['pwa-node'] = js_debug_adapter(),
    ['pwa-chrome'] = js_debug_adapter(),
  },
  configurations = {
    javascript = node,
    typescript = node,
    javascriptreact = vim.list_extend({ chrome }, node),
    typescriptreact = vim.list_extend({ chrome }, node),
  },
}
