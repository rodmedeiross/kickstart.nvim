-- The language server comes from GHCup (it has to match the GHC version), not from Mason.
-- A project pins a server version in a .hls-version file, the way .tool-versions works for asdf.
-- Falls back to the current directory when there is no project file, so single files work.
local project_markers = { 'hie.yaml', 'stack.yaml', 'cabal.project', 'package.yaml' }
local wrapper = { 'haskell-language-server-wrapper', '--lsp', '--log-level', 'Warning' }

local function pinned_version(root)
  local file = vim.fs.find('.hls-version', { path = root, upward = true, type = 'file' })[1]
  local line = file and vim.fn.readfile(file, '', 1)[1]
  return line and line:match '^%s*([%w%.%-]+)'
end

local function start_command(root)
  local version = pinned_version(root)
  if not version then
    return wrapper
  end
  local problem
  if vim.fn.executable 'ghcup' == 0 then
    problem = 'ghcup is not on PATH'
  elseif vim.system({ 'ghcup', 'whereis', '--directory', 'hls', version }):wait().code ~= 0 then
    problem = ('it is not installed, run `ghcup install hls %s --no-set`'):format(version)
  end
  if problem then
    vim.notify(('hls: .hls-version asks for %s but %s. Using the default server.'):format(version, problem), vim.log.levels.WARN)
    return wrapper
  end
  return vim.list_extend({ 'ghcup', 'run', '--quick', '--hls', version, '--' }, wrapper)
end

return {
  requires = { 'haskell-language-server-wrapper' },
  treesitter = { 'haskell' },
  lsp = {
    hls = {
      -- The wrapper picks the server binary from the GHC of the directory it starts in.
      cmd = function(dispatchers, config)
        local root = config.root_dir or vim.fn.getcwd()
        return vim.lsp.rpc.start(start_command(root), dispatchers, { cwd = config.cmd_cwd or root, env = config.cmd_env, detached = config.detached })
      end,
      filetypes = { 'haskell', 'lhaskell', 'cabal' },
      settings = {
        haskell = { formattingProvider = 'ormolu' },
      },
      root_dir = function(bufnr, on_dir)
        local root = vim.fs.root(bufnr, function(name)
          return vim.tbl_contains(project_markers, name) or name:match '%.cabal$' ~= nil
        end)
        on_dir(root or vim.fn.getcwd())
      end,
      on_init = function(client)
        if not client.server_capabilities.hoverProvider then
          vim.notify('hls: no installed server supports the GHC of this project, pin one that does in .hls-version', vim.log.levels.WARN)
        end
      end,
    },
  },
}
