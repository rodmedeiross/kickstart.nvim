-- Bookmark files and jump between them
return {
  'ThePrimeagen/harpoon',
  branch = 'harpoon2',
  dependencies = { 'nvim-lua/plenary.nvim' },
  opts = {},
  keys = {
    {
      '<leader>pp',
      function()
        require('harpoon'):list():add()
      end,
      desc = 'Harpoon: mark current file',
    },
    {
      '<leader>ph',
      function()
        local harpoon = require 'harpoon'
        harpoon.ui:toggle_quick_menu(harpoon:list())
      end,
      desc = 'Harpoon: open marked files',
    },
  },
}
