-- Haskell: the server comes from GHCup. Falls back to the cwd when no project file is found,
-- so single files still get a server.
local project_markers = { 'hie.yaml', 'stack.yaml', 'cabal.project', 'package.yaml' }

return {
  cmd = { vim.fn.expand '~/.ghcup/bin/haskell-language-server-wrapper', '--lsp', '--log-level', 'Warning' },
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
}
