-- The language server comes from GHCup (it has to match the GHC version), not from Mason.
-- Falls back to the current directory when there is no project file, so single files work.
local project_markers = { 'hie.yaml', 'stack.yaml', 'cabal.project', 'package.yaml' }

return {
  requires = { 'haskell-language-server-wrapper' },
  treesitter = { 'haskell' },
  lsp = {
    hls = {
      cmd = { 'haskell-language-server-wrapper', '--lsp', '--log-level', 'Warning' },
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
    },
  },
}
