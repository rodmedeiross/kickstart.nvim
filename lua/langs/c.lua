-- C and C++. Mason has no clangd build for Linux on ARM; there it comes from the system packages.
local platform = require 'core.platform'

return {
  requires = { { 'cc', 'gcc', 'clang', 'cl' } },
  treesitter = { 'c', 'cpp', 'make' },
  tools = platform.is_linux_arm and {} or { 'clangd' },
  lsp = {
    clangd = {},
  },
}
