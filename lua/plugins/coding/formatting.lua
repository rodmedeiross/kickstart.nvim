-- Format on save. Each language names its formatters in lua/langs; when it names none,
-- the language server formats. :FormatToggle turns format on save off and on.
return {
  'stevearc/conform.nvim',
  event = 'BufWritePre',
  cmd = 'ConformInfo',
  keys = {
    {
      '<leader>cf',
      function()
        require('conform').format { async = true }
      end,
      mode = { 'n', 'v' },
      desc = '[C]ode [F]ormat',
    },
  },
  init = function()
    vim.g.format_on_save = true
    vim.api.nvim_create_user_command('FormatToggle', function()
      vim.g.format_on_save = not vim.g.format_on_save
      vim.notify('Format on save: ' .. tostring(vim.g.format_on_save))
    end, { desc = 'Toggle format on save' })
  end,
  opts = function()
    return {
      formatters_by_ft = require('langs').formatters(),
      default_format_opts = { lsp_format = 'fallback' },
      format_on_save = function()
        if vim.g.format_on_save then
          return { timeout_ms = 2000 }
        end
      end,
    }
  end,
}
