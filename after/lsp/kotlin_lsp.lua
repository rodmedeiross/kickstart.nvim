-- JetBrains Kotlin LSP. Mason has shipped the binary as `kotlin-lsp` and, more recently,
-- as `intellij-server`; use whichever is installed.
local bin = vim.fn.exepath 'intellij-server'
if bin == '' then
  bin = vim.fn.exepath 'kotlin-lsp'
end

return {
  cmd = { bin, '--stdio' },
}
