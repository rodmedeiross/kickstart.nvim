-- Mason installs external tools. This is the single list of what gets installed:
-- language servers, debug adapters, formatters and linters (Mason package names).
return {
  'WhoIsSethDaniel/mason-tool-installer.nvim',
  lazy = false,
  dependencies = { { 'mason-org/mason.nvim', opts = {} } },
  opts = {
    ensure_installed = {
      -- Language servers (enabled in plugins/lsp/lspconfig.lua)
      'clangd',
      'csharp-language-server',
      'fsautocomplete',
      'gopls',
      'golangci-lint-langserver',
      'html-lsp',
      'jdtls',
      'kotlin-lsp',
      'lua-language-server',
      'pyright',
      'rust-analyzer',
      'tailwindcss-language-server',
      'typescript-language-server',
      'buf',

      -- Debug adapters (wired in plugins/dap/languages)
      'delve',
      'js-debug-adapter',
      'netcoredbg',

      -- Formatters and linters (wired in plugins/coding/formatting.lua)
      'stylua',
      'prettier',
      'fantomas',
      'eslint_d',
    },
  },
}
