-- JavaScript and TypeScript, including React. ESLint only starts in projects that have an ESLint config.
local prettier = { 'prettier' }

local node_configurations = {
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

local chrome_configuration = {
  type = 'pwa-chrome',
  request = 'launch',
  name = 'Chrome (localhost:3000)',
  url = 'http://localhost:3000',
  webRoot = '${workspaceFolder}',
}

return {
  requires = { 'npm' },
  treesitter = { 'javascript', 'jsdoc', 'tsx', 'typescript' },
  tools = { 'typescript-language-server', 'eslint-lsp', 'prettier', 'js-debug-adapter' },
  lsp = {
    ts_ls = {},
    eslint = {},
  },
  format = {
    javascript = prettier,
    javascriptreact = prettier,
    typescript = prettier,
    typescriptreact = prettier,
    json = prettier,
    jsonc = prettier,
  },
  dap = function()
    local js_debug = {
      type = 'server',
      host = 'localhost',
      port = '${port}',
      executable = { command = require('core.platform').mason_bin 'js-debug-adapter', args = { '${port}' } },
    }
    local react = vim.list_extend({ chrome_configuration }, node_configurations)
    return {
      adapters = { ['pwa-node'] = js_debug, ['pwa-chrome'] = js_debug },
      configurations = {
        javascript = node_configurations,
        typescript = node_configurations,
        javascriptreact = react,
        typescriptreact = react,
      },
    }
  end,
}
