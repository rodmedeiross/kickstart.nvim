return {
  treesitter = { 'lua', 'luadoc' },
  tools = { 'lua-language-server', 'stylua' },
  lsp = {
    lua_ls = {
      settings = {
        Lua = {
          workspace = { checkThirdParty = false },
          telemetry = { enable = false },
        },
      },
    },
  },
  format = { lua = { 'stylua' } },
}
