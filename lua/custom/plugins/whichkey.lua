-- Useful plugin to show you pending keybinds.
return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  opts = {
    spec = {
      { '<leader>c', group = '[C]ode' },
      { '<leader>d', group = '[D]ocument' },
      { '<leader>g', group = '[G]it' },
      { '<leader>h', group = 'More git' },
      { '<leader>n', group = '[N]oice options' },
      { '<leader>p', group = 'Har[P]oon' },
      { '<leader>r', group = '[R]ename' },
      { '<leader>s', group = '[S]earch / [S]ession' },
      { '<leader>ss', group = '[S]ession Manager' },
      { '<leader>w', group = '[W]orkspace' },
      { '<leader>t', group = 'UI changes' },
      { '<leader>u', group = '[U]tils Tools' },
    },
  },
}
