-- Shows pending keybinds after pressing <leader>
return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  opts = {
    spec = {
      { '<leader>c', group = '[C]ode' },
      { '<leader>d', group = '[D]ebug' },
      { '<leader>g', group = '[G]it' },
      { '<leader>h', group = 'Git [H]unks' },
      { '<leader>n', group = '[N]otifications' },
      { '<leader>p', group = 'Har[P]oon' },
      { '<leader>r', group = '[R]ename' },
      { '<leader>s', group = '[S]earch / [S]ession' },
      { '<leader>ss', group = '[S]ession manager' },
      { '<leader>t', group = '[T]oggle UI' },
      { '<leader>u', group = '[U]tils' },
      { '<leader>w', group = '[W]orkspace' },
    },
  },
}
