-- JetBrains Kotlin LSP. It brings its own Java runtime, but it is a large download, so it only
-- turns on where a JDK exists. Mason has shipped its launcher under two names; use whichever exists.
return {
  enabled = function()
    return require('core.platform').has_java(), 'a JDK'
  end,
  treesitter = { 'kotlin' },
  tools = { 'kotlin-lsp' },
  lsp = function()
    local launcher = require('core.platform').first_executable { 'intellij-server', 'kotlin-lsp' }
    if not launcher then
      return { kotlin_lsp = {} }
    end
    return { kotlin_lsp = { cmd = { vim.fn.exepath(launcher), '--stdio' } } }
  end,
}
