return {
  requires = { { 'python3', 'python' }, 'npm' },
  treesitter = { 'python', 'requirements' },
  tools = { 'pyright' },
  lsp = {
    pyright = {},
  },
}
