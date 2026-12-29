-- A random colorscheme from this list is picked on every start
local themes = { 'rose-pine', 'catppuccin-macchiato', 'tokyonight', 'kanagawa' }

return {
  { 'catppuccin/nvim', name = 'catppuccin', priority = 1000 },
  { 'rebelot/kanagawa.nvim', priority = 1000 },
  { 'folke/tokyonight.nvim', priority = 1000, opts = {} },
  {
    'rose-pine/neovim',
    name = 'rose-pine',
    priority = 1000,
    lazy = false,
    config = function()
      require('rose-pine').setup {
        variant = 'auto',
        dark_variant = 'moon',
        extend_background_behind_borders = true,
        enable = { terminal = true },
      }

      math.randomseed(os.time())
      vim.api.nvim_create_autocmd('VimEnter', {
        callback = function()
          local theme = themes[math.random(#themes)]
          vim.cmd.colorscheme(theme)
          vim.notify('Colorscheme: ' .. theme)
        end,
      })
    end,
  },
  {
    'xiyaowong/transparent.nvim',
    lazy = false,
    keys = { { '<leader>tr', '<cmd>TransparentToggle<CR>', desc = 'Toggle transparency' } },
    opts = { extra_groups = { 'NormalFloat' } },
  },
}
