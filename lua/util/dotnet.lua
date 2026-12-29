local M = {}

-- Root of the .NET installation behind the `dotnet` command on PATH, taken from
-- `dotnet --list-runtimes` ("Microsoft.NETCore.App 10.0.5 [<root>/shared/Microsoft.NETCore.App]").
-- Servers written in .NET (csharp-ls, fsautocomplete) need it as DOTNET_ROOT.
function M.root()
  if vim.fn.executable 'dotnet' == 0 then
    return nil
  end
  for _, line in ipairs(vim.fn.systemlist { 'dotnet', '--list-runtimes' }) do
    local shared_dir = line:match '%[(.-)%]'
    if shared_dir then
      return vim.fs.dirname(vim.fs.dirname(shared_dir))
    end
  end
  return nil
end

return M
