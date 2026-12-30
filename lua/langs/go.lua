-- Prompts for program arguments when the debug configuration runs
local function ask_arguments()
  local co = coroutine.running()
  if co then
    return coroutine.create(function()
      vim.ui.input({ prompt = 'Args: ' }, function(input)
        coroutine.resume(co, vim.split(input or '', ' '))
      end)
    end)
  end
  return vim.split(vim.fn.input 'Args: ', ' ')
end

return {
  requires = { 'go' },
  treesitter = { 'go', 'gomod', 'gosum', 'gowork' },
  tools = { 'gopls', 'golangci-lint', 'golangci-lint-langserver', 'delve' },
  lsp = {
    gopls = {
      settings = {
        gopls = {
          completeUnimported = true,
          usePlaceholders = true,
          analyses = { unusedparams = true },
        },
      },
    },
    golangci_lint_ls = {},
  },
  dap = function()
    local dlv = require('core.platform').mason_bin 'dlv'
    return {
      adapters = {
        go = {
          type = 'server',
          port = '${port}',
          executable = { command = dlv, args = { 'dap', '-l', '127.0.0.1:${port}' } },
        },
      },
      configurations = {
        go = {
          { type = 'go', name = 'Debug', request = 'launch', program = '${file}' },
          { type = 'go', name = 'Debug (Arguments)', request = 'launch', program = '${file}', args = ask_arguments },
          { type = 'go', name = 'Debug Test (main)', request = 'launch', mode = 'test', program = '${file}' },
          { type = 'go', name = 'Debug Test (package)', request = 'launch', mode = 'test', program = './${relativeFileDirname}' },
          { type = 'go', name = 'Attach To Port (:9080)', request = 'attach', mode = 'remote', port = '9080' },
        },
      },
    }
  end,
}
