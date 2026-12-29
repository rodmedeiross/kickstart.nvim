-- Syntax-aware highlighting, indentation, text objects and context.
-- Both plugins are pinned to `master`: upstream froze it in 2025 and the `main` rewrite has a different API.
return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'master',
    lazy = false,
    build = ':TSUpdate',
    dependencies = { { 'nvim-treesitter/nvim-treesitter-textobjects', branch = 'master' } },
    config = function()
      ---@diagnostic disable-next-line: missing-fields
      require('nvim-treesitter.configs').setup {
        ensure_installed = {
          'bash',
          'c',
          'c_sharp',
          'cpp',
          'css',
          'dockerfile',
          'go',
          'gomod',
          'haskell',
          'html',
          'java',
          'javascript',
          'json',
          'kotlin',
          'lua',
          'markdown',
          'markdown_inline',
          'ocaml',
          'python',
          'regex',
          'ruby',
          'rust',
          'sql',
          'toml',
          'tsx',
          'typescript',
          'vim',
          'vimdoc',
          'yaml',
        },
        auto_install = true,
        highlight = { enable = true },
        indent = { enable = true },
        incremental_selection = {
          enable = true,
          keymaps = {
            init_selection = '<c-space>',
            node_incremental = '<c-space>',
            scope_incremental = '<c-s>',
            node_decremental = '<M-space>',
          },
        },
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              ['aa'] = '@parameter.outer',
              ['ia'] = '@parameter.inner',
              ['af'] = '@function.outer',
              ['if'] = '@function.inner',
              ['ac'] = '@class.outer',
              ['ic'] = '@class.inner',
            },
          },
          move = {
            enable = true,
            set_jumps = true,
            goto_next_start = { [']m'] = '@function.outer', [']]'] = '@class.outer' },
            goto_next_end = { [']M'] = '@function.outer', [']['] = '@class.outer' },
            goto_previous_start = { ['[m'] = '@function.outer', ['[['] = '@class.outer' },
            goto_previous_end = { ['[M'] = '@function.outer', ['[]'] = '@class.outer' },
          },
          swap = {
            enable = true,
            swap_next = { ['<leader>a'] = '@parameter.inner' },
            swap_previous = { ['<leader>A'] = '@parameter.inner' },
          },
        },
      }
    end,
  },
  {
    -- Keeps the enclosing function/class visible at the top of the window
    'nvim-treesitter/nvim-treesitter-context',
    event = 'VeryLazy',
    opts = {
      max_lines = 6,
      min_window_height = 4,
      multiline_threshold = 20,
      trim_scope = 'outer',
      mode = 'cursor',
      separator = '_',
    },
  },
}
