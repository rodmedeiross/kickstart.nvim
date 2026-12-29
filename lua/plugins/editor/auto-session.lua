-- Save and restore sessions per directory
return {
  'rmagatti/auto-session',
  lazy = false,
  keys = {
    { '<leader>sss', '<cmd>SessionSearch<CR>', desc = '[S]ession [S]earch' },
    { '<leader>ssd', '<cmd>SessionDelete<CR>', desc = '[S]ession [D]elete' },
    { '<leader>ssv', '<cmd>SessionSave<CR>', desc = '[S]ession Sa[V]e' },
  },
  opts = {
    suppressed_dirs = { '~/', '~/Projects', '~/Downloads', '/' },
    auto_save = false,
    session_lens = {
      load_on_setup = true,
      previewer = false,
    },
  },
}
