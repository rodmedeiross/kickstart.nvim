-- Leader keys must be set before lazy.nvim loads any plugin
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

local o = vim.o

o.number = true
o.relativenumber = true
o.signcolumn = 'yes'
o.mouse = 'a'
o.termguicolors = true

o.clipboard = 'unnamedplus'
o.breakindent = true
o.undofile = true

o.hlsearch = false
o.ignorecase = true
o.smartcase = true

o.updatetime = 250
o.timeoutlen = 300
o.completeopt = 'menuone,noselect'

o.sessionoptions = 'blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions'

-- Folds are provided by nvim-ufo (plugins/editor/ufo.lua)
o.foldcolumn = '1'
o.foldlevel = 99
o.foldlevelstart = 99
o.foldenable = true
