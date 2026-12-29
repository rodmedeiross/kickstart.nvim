-- Floating terminal (<C-t>) plus lazygit and lazydocker shortcuts
local terminals = {}

local function float_terminal(cmd, extra)
  return function()
    if vim.fn.executable(cmd) == 0 then
      vim.notify(cmd .. ' is not installed', vim.log.levels.WARN)
      return
    end
    if not terminals[cmd] then
      local Terminal = require('toggleterm.terminal').Terminal
      local opts = vim.tbl_extend('force', { cmd = cmd, direction = 'float', hidden = true, float_opts = { border = 'double' } }, extra or {})
      terminals[cmd] = Terminal:new(opts)
    end
    terminals[cmd]:toggle()
  end
end

return {
  'akinsho/toggleterm.nvim',
  version = '*',
  event = 'VeryLazy',
  keys = {
    { '<leader>gl', float_terminal('lazygit', { dir = 'git_dir' }), desc = 'Open [L]azygit' },
    { '<leader>ud', float_terminal 'lazydocker', desc = 'Open lazy[D]ocker' },
  },
  opts = {
    open_mapping = [[<C-t>]],
    direction = 'float',
  },
}
