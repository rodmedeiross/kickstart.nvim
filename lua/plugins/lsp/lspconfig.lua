-- Language servers. nvim-lspconfig ships the defaults for each server;
-- per-server overrides live in after/lsp/<name>.lua and are merged by Neovim.
-- Java is started by nvim-jdtls instead (ftplugin/java.lua).
local servers = {
  'buf_ls',
  'clangd',
  'csharp_ls',
  'fsautocomplete',
  'golangci_lint_ls',
  'gopls',
  'hls', -- installed by GHCup, not Mason
  'html',
  'kotlin_lsp',
  'lua_ls',
  'pyright',
  'rust_analyzer',
  'tailwindcss',
  'ts_ls',
}

local function on_attach(args)
  local bufnr = args.buf
  local client = vim.lsp.get_client_by_id(args.data.client_id)
  local telescope = require 'telescope.builtin'

  local function map(keys, func, desc)
    vim.keymap.set('n', keys, func, { buffer = bufnr, desc = 'LSP: ' .. desc })
  end

  map('gd', telescope.lsp_definitions, '[G]oto [D]efinition')
  map('gr', telescope.lsp_references, '[G]oto [R]eferences')
  map('gI', telescope.lsp_implementations, '[G]oto [I]mplementation')
  map('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
  map('<leader>D', telescope.lsp_type_definitions, 'Type [D]efinition')
  map('<leader>ds', telescope.lsp_document_symbols, '[D]ocument [S]ymbols')
  map('<leader>ws', telescope.lsp_dynamic_workspace_symbols, '[W]orkspace [S]ymbols')
  map('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
  map('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction')
  map('K', vim.lsp.buf.hover, 'Hover documentation')
  map('<leader>wa', vim.lsp.buf.add_workspace_folder, '[W]orkspace [A]dd folder')
  map('<leader>wr', vim.lsp.buf.remove_workspace_folder, '[W]orkspace [R]emove folder')
  map('<leader>wl', function()
    print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
  end, '[W]orkspace [L]ist folders')

  if client and client:supports_method 'textDocument/inlayHint' then
    map('<leader>ti', function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = bufnr }, { bufnr = bufnr })
    end, '[T]oggle [I]nlay hints')
  end
end

return {
  'neovim/nvim-lspconfig',
  event = { 'BufReadPre', 'BufNewFile' },
  dependencies = {
    'mason-org/mason.nvim',
    'hrsh7th/cmp-nvim-lsp',
    { 'j-hui/fidget.nvim', opts = {} },
  },
  config = function()
    vim.lsp.config('*', { capabilities = require('cmp_nvim_lsp').default_capabilities() })
    vim.lsp.enable(servers)

    vim.diagnostic.config {
      virtual_text = true,
      severity_sort = true,
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = ' ',
          [vim.diagnostic.severity.WARN] = ' ',
          [vim.diagnostic.severity.HINT] = '󰌶 ',
          [vim.diagnostic.severity.INFO] = ' ',
        },
      },
    }

    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
      callback = on_attach,
    })
  end,
}
