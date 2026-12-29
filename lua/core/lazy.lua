-- Bootstrap lazy.nvim (https://github.com/folke/lazy.nvim)
local lazypath = vim.fs.joinpath(vim.fn.stdpath 'data', 'lazy', 'lazy.nvim')
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system { 'git', 'clone', '--filter=blob:none', 'https://github.com/folke/lazy.nvim.git', '--branch=stable', lazypath }
end
vim.opt.rtp:prepend(lazypath)

-- Every file inside these folders is a plugin spec. Languages add their own plugins.
require('lazy').setup {
  spec = {
    { import = 'plugins.ui' },
    { import = 'plugins.editor' },
    { import = 'plugins.coding' },
    { import = 'plugins.lsp' },
    { import = 'plugins.dap' },
    require('langs').plugins(),
  },
  install = { colorscheme = { 'rose-pine' } },
  change_detection = { notify = false },
  rocks = { enabled = false },
}
