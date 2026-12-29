-- fsautocomplete is a .NET app: same DOTNET_ROOT handling as csharp_ls
return {
  cmd_env = { DOTNET_ROOT = require('util.dotnet').root() },
}
