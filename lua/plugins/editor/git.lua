return {
  'tpope/vim-fugitive',
  'tpope/vim-rhubarb',
  {
    -- Git signs in the gutter and hunk actions
    'lewis6991/gitsigns.nvim',
    event = 'VeryLazy',
    opts = {
      signs = {
        add = { text = ' ' },
        change = { text = ' ' },
        delete = { text = ' ' },
        topdelete = { text = ' ' },
        changedelete = { text = '' },
      },
      on_attach = function(bufnr)
        local gs = require 'gitsigns'
        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map('n', '<leader>hp', gs.preview_hunk, 'Preview git hunk')
        map('n', '<leader>hb', gs.toggle_current_line_blame, 'Toggle git line blame')

        -- Keep the built-in behaviour inside diff views
        map({ 'n', 'v' }, ']c', function()
          if vim.wo.diff then
            vim.cmd.normal { ']c', bang = true }
          else
            gs.nav_hunk 'next'
          end
        end, 'Next hunk')
        map({ 'n', 'v' }, '[c', function()
          if vim.wo.diff then
            vim.cmd.normal { '[c', bang = true }
          else
            gs.nav_hunk 'prev'
          end
        end, 'Previous hunk')
      end,
    },
  },
  {
    'sindrets/diffview.nvim',
    cmd = { 'DiffviewOpen', 'DiffviewClose', 'DiffviewFileHistory' },
    keys = {
      { '<leader>gd', '<CMD>DiffviewOpen<CR>', desc = 'Open [G]it [D]iffview' },
      { '<leader>gc', '<CMD>DiffviewClose<CR>', desc = '[C]lose [G]it diffview' },
    },
  },
}
