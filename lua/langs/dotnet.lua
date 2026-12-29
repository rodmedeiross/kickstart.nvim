-- C# and F#. Both servers are .NET apps and must run on the .NET behind the `dotnet`
-- command on PATH, so DOTNET_ROOT is taken from `dotnet --list-runtimes`
-- ("Microsoft.NETCore.App 10.0.5 [<root>/shared/Microsoft.NETCore.App]").
local function dotnet_root()
  for _, line in ipairs(vim.fn.systemlist { 'dotnet', '--list-runtimes' }) do
    local shared_dir = line:match '%[(.-)%]'
    if shared_dir then
      return vim.fs.dirname(vim.fs.dirname(vim.fs.normalize(shared_dir)))
    end
  end
  return nil
end

return {
  requires = { 'dotnet' },
  treesitter = { 'c_sharp', 'fsharp' },
  tools = { 'csharp-language-server', 'fsautocomplete', 'fantomas', 'netcoredbg' },
  plugins = {
    {
      'ionide/ionide-vim',
      ft = 'fsharp',
      init = function()
        vim.g['fsharp#show_signature_on_cursor_move'] = 0
        vim.g['fsharp#lsp_auto_setup'] = 0
        vim.g['fsharp#workspace_mode_peek_deep_level'] = 4
      end,
    },
  },
  lsp = function()
    local env = { DOTNET_ROOT = dotnet_root() }
    return {
      csharp_ls = { cmd_env = env },
      fsautocomplete = { cmd_env = env },
    }
  end,
  format = { fsharp = { 'fantomas' } },
  dap = function()
    return {
      adapters = {
        coreclr = {
          type = 'executable',
          command = require('core.platform').mason_bin 'netcoredbg',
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
              return vim.fn.input('Path to dll: ', vim.fs.joinpath(vim.fn.getcwd(), 'bin', 'Debug') .. '/', 'file')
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
  end,
}
