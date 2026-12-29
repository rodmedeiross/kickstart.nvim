-- Folds from LSP, falling back to indentation (fold options are in config/options.lua)
return {
  'kevinhwang91/nvim-ufo',
  dependencies = { 'kevinhwang91/promise-async' },
  lazy = false,
  opts = {
    provider_selector = function()
      return { 'lsp', 'indent' }
    end,
  },
}
