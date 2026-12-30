-- Edit the filesystem like a buffer
return {
  'stevearc/oil.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  cmd = 'Oil',
  keys = {
    { '-', '<CMD>Oil<CR>', desc = 'Open parent directory' },
    {
      '<space>-',
      function()
        require('oil').toggle_float()
      end,
      desc = 'Open parent directory (float)',
    },
    {
      '<A-n>',
      function()
        require('oil').toggle_float()
      end,
      desc = 'Open parent directory (float)',
    },
  },
  opts = {
    default_file_explorer = false,
    columns = { 'icon' },
    keymaps = {
      ['<C-h>'] = false,
      ['<M-h>'] = 'actions.select_split',
    },
    view_options = { show_hidden = true },
  },
}
