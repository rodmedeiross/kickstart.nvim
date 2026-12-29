-- .NET debugging through netcoredbg (installed by Mason)
local netcoredbg = vim.fn.stdpath 'data' .. '/mason/bin/netcoredbg'

return {
  adapters = {
    coreclr = {
      type = 'executable',
      command = netcoredbg,
      args = { '--interpreter=vscode' },
    },
  },
  configurations = {
    cs = {
      {
        type = 'coreclr',
        name = 'Launch - netcoredbg',
        request = 'launch',
        cwd = '${workspaceFolder}',
        program = function()
          return vim.fn.input('Path to dll: ', vim.fn.getcwd() .. '/bin/Debug/', 'file')
        end,
        env = function()
          return {
            ASPNETCORE_ENVIRONMENT = vim.fn.input('ASPNETCORE_ENVIRONMENT: ', 'Development'),
            ASPNETCORE_URLS = vim.fn.input('ASPNETCORE_URLS: ', 'http://localhost:5000'),
          }
        end,
      },
    },
  },
}
