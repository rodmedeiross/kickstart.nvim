return {
  requires = { 'cargo' },
  treesitter = { 'rust' },
  tools = { 'rust-analyzer' },
  lsp = {
    rust_analyzer = {
      settings = {
        ['rust-analyzer'] = {
          cargo = { allFeatures = true },
        },
      },
    },
  },
}
