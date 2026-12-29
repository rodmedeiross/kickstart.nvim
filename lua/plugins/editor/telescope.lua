-- Fuzzy finder (files, grep, LSP symbols, ...)
local function builtin(name, opts)
  return function()
    require('telescope.builtin')[name](opts)
  end
end

return {
  'nvim-telescope/telescope.nvim',
  branch = '0.1.x',
  cmd = 'Telescope',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-telescope/telescope-ui-select.nvim',
    {
      'nvim-telescope/telescope-fzf-native.nvim',
      build = 'make',
      cond = function()
        return vim.fn.executable 'make' == 1
      end,
    },
  },
  keys = {
    { '<leader>?', builtin 'oldfiles', desc = '[?] Recently opened files' },
    { '<leader><space>', builtin 'buffers', desc = '[ ] Open buffers' },
    { '<leader>gf', builtin 'git_files', desc = 'Search [G]it [F]iles' },
    { '<leader>sf', builtin 'find_files', desc = '[S]earch [F]iles' },
    { '<leader>sh', builtin 'help_tags', desc = '[S]earch [H]elp' },
    { '<leader>sw', builtin 'grep_string', desc = '[S]earch current [W]ord' },
    { '<leader>sg', builtin 'live_grep', desc = '[S]earch by [G]rep' },
    { '<leader>sd', builtin 'diagnostics', desc = '[S]earch [D]iagnostics' },
    { '<leader>sr', builtin 'resume', desc = '[S]earch [R]esume' },
    {
      '<leader>/',
      function()
        require('telescope.builtin').current_buffer_fuzzy_find(require('telescope.themes').get_dropdown { winblend = 10, previewer = false })
      end,
      desc = '[/] Fuzzy search in current buffer',
    },
  },
  config = function()
    local telescope = require 'telescope'
    telescope.setup {
      defaults = {
        mappings = {
          i = { ['<C-u>'] = false, ['<C-d>'] = false },
        },
      },
      pickers = {
        find_files = {
          file_ignore_patterns = { 'node_modules', '.git', '.venv' },
          hidden = true,
        },
      },
      extensions = {
        ['ui-select'] = { require('telescope.themes').get_dropdown {} },
      },
    }

    pcall(telescope.load_extension, 'fzf')
    pcall(telescope.load_extension, 'ui-select')
    pcall(telescope.load_extension, 'noice')
  end,
}
