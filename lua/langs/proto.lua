-- Protocol Buffers: the `buf` binary is both the language server and the formatter
return {
  treesitter = { 'proto' },
  tools = { 'buf' },
  lsp = {
    buf_ls = {},
  },
  format = { proto = { 'buf' } },
}
