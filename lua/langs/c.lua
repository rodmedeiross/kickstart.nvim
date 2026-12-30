-- C and C++. Mason has no clangd build for Linux on ARM; there it comes from the system packages.
local platform = require 'core.platform'

return {
  enabled = function()
    return platform.first_executable { 'cc', 'gcc', 'clang', 'cl' } ~= nil or platform.has_msvc(), 'a C compiler'
  end,
  treesitter = { 'c', 'cpp', 'make' },
  tools = platform.is_linux_arm and {} or { 'clangd' },
  lsp = {
    clangd = {},
  },
}
