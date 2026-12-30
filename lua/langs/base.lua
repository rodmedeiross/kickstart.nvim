-- Always on: formats that only need highlighting, plus the CLI that builds every parser
return {
  tools = { 'tree-sitter-cli' },
  treesitter = {
    'bash',
    'diff',
    'dockerfile',
    'gitcommit',
    'json',
    'markdown',
    'markdown_inline',
    'ocaml',
    'query',
    'regex',
    'ruby',
    'sql',
    'toml',
    'vim',
    'vimdoc',
    'yaml',
  },
}
