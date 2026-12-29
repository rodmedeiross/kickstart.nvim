-- Formatters and linters exposed as an LSP client (none-ls), plus format on save.
-- The binaries are installed by Mason (plugins/lsp/mason.lua).
local eslint_configs = {
  '.eslintrc',
  '.eslintrc.js',
  '.eslintrc.cjs',
  '.eslintrc.json',
  'eslint.config.js',
  'eslint.config.mjs',
  'eslint.config.cjs',
  'eslint.config.ts',
}

local format_on_save = true

local function format(bufnr)
  -- Prefer none-ls when it is attached, otherwise let the language server format
  local has_null_ls = #vim.lsp.get_clients { bufnr = bufnr, name = 'null-ls' } > 0
  vim.lsp.buf.format {
    bufnr = bufnr,
    async = false,
    filter = function(client)
      if has_null_ls then
        return client.name == 'null-ls'
      end
      return client:supports_method 'textDocument/formatting'
    end,
  }
end

return {
  'nvimtools/none-ls.nvim',
  event = { 'BufReadPre', 'BufNewFile' },
  dependencies = { 'nvim-lua/plenary.nvim', 'nvimtools/none-ls-extras.nvim' },
  keys = {
    {
      '<leader>cf',
      function()
        format(0)
      end,
      desc = '[C]ode [F]ormat',
    },
  },
  config = function()
    local null_ls = require 'null-ls'
    local formatting = null_ls.builtins.formatting

    null_ls.setup {
      sources = {
        formatting.stylua,
        formatting.prettier,
        formatting.buf,
        formatting.fantomas,
        require('none-ls.diagnostics.eslint_d').with {
          condition = function(utils)
            return utils.root_has_file(eslint_configs)
          end,
        },
      },
    }

    vim.api.nvim_create_user_command('FormatToggle', function()
      format_on_save = not format_on_save
      vim.notify('Format on save: ' .. tostring(format_on_save))
    end, { desc = 'Toggle format on save' })

    vim.api.nvim_create_autocmd('BufWritePre', {
      group = vim.api.nvim_create_augroup('format-on-save', { clear = true }),
      callback = function(args)
        if format_on_save then
          format(args.buf)
        end
      end,
    })
  end,
}
