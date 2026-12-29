-- Global keymaps. Plugin keymaps live next to each plugin in lua/plugins.
local map = vim.keymap.set

map({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

-- Move by screen line on wrapped text when no count is given
map('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
map('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Move lines
map('n', '<A-k>', '<Cmd>m .-2<CR>==', { silent = true, desc = 'Move line up' })
map('n', '<A-j>', '<Cmd>m .+1<CR>==', { silent = true, desc = 'Move line down' })
map('i', '<A-k>', '<Esc><Cmd>m .-2<CR>==gi', { silent = true, desc = 'Move line up' })
map('i', '<A-j>', '<Esc><Cmd>m .+1<CR>==gi', { silent = true, desc = 'Move line down' })
map('v', '<A-k>', ":m '<-2<CR>gv=gv", { silent = true, desc = 'Move selection up' })
map('v', '<A-j>', ":m '>+1<CR>gv=gv", { silent = true, desc = 'Move selection down' })

-- Keep the cursor centered when scrolling
map('n', '<C-d>', '<C-d>zz')
map('n', '<C-u>', '<C-u>zz')

-- Buffers
map('n', '<Tab>', '<Cmd>bnext<CR>', { silent = true, desc = 'Next buffer' })
map('n', '<S-Tab>', '<Cmd>bprevious<CR>', { silent = true, desc = 'Previous buffer' })
map('n', '<C-e>', '<Cmd>bdelete<CR>', { silent = true, desc = 'Close buffer' })

-- Diagnostics (`[d` / `]d` jump between them, built into Neovim)
map('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Line diagnostics' })

-- Terminal: leave insert mode and move between windows without <C-\><C-n> first
map('t', '<Esc>', [[<C-\><C-n>]])
map('t', '<C-h>', [[<C-\><C-n><C-w>h]])
map('t', '<C-j>', [[<C-\><C-n><C-w>j]])
map('t', '<C-k>', [[<C-\><C-n><C-w>k]])
map('t', '<C-l>', [[<C-\><C-n><C-w>l]])
