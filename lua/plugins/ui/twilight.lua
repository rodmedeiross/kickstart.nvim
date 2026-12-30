-- Dims everything except the code block under the cursor
return {
  'folke/twilight.nvim',
  cmd = { 'Twilight', 'TwilightEnable', 'TwilightDisable' },
  keys = { { '<leader>tt', '<cmd>Twilight<CR>', desc = 'Toggle Twilight' } },
  opts = {
    dimming = {
      alpha = 0.25,
      color = { 'Normal', '#424553' },
      inactive = false,
    },
    context = 15,
    treesitter = true,
    expand = { 'function', 'method', 'table', 'if_statement' },
  },
}
