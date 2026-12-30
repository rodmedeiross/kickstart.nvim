-- HTML, CSS, Tailwind and the prose/config formats Prettier handles
local prettier = { 'prettier' }

return {
  requires = { 'npm' },
  treesitter = { 'css', 'html', 'scss' },
  tools = { 'html-lsp', 'tailwindcss-language-server', 'prettier' },
  lsp = {
    html = { filetypes = { 'html', 'twig', 'hbs' } },
    tailwindcss = {},
  },
  format = {
    html = prettier,
    css = prettier,
    scss = prettier,
    markdown = prettier,
    yaml = prettier,
  },
}
