-- F#: syntax and project support. The language server (fsautocomplete) is enabled in plugins/lsp/lspconfig.lua
return {
  'ionide/ionide-vim',
  ft = 'fsharp',
  init = function()
    vim.g['fsharp#show_signature_on_cursor_move'] = 0
    vim.g['fsharp#lsp_auto_setup'] = 0
    vim.g['fsharp#workspace_mode_peek_deep_level'] = 4
  end,
  config = function()
    vim.api.nvim_create_user_command('FSharpRefreshCodeLens', function()
      vim.lsp.codelens.refresh()
    end, { desc = 'Refresh F# code lenses' })
  end,
}
