-- csharp-ls is a .NET app: run it with the .NET behind the `dotnet` command on PATH,
-- otherwise it fails with "You must install .NET to run this application".
return {
  cmd_env = { DOTNET_ROOT = require('util.dotnet').root() },
}
