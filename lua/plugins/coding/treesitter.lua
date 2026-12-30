-- Syntax-aware highlighting, indentation, text objects and context.
-- Parsers come from lua/langs and are built with the tree-sitter CLI and a C compiler.
return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      local function install_parsers()
        if vim.fn.executable 'tree-sitter' == 1 then
          require('nvim-treesitter').install(require('langs').treesitter())
        end
      end

      -- On a fresh machine the CLI only exists after Mason finishes its first run
      install_parsers()
      vim.api.nvim_create_autocmd('User', { pattern = 'MasonToolsUpdateCompleted', callback = install_parsers })

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
        callback = function(args)
          if not pcall(vim.treesitter.start, args.buf) then
            return
          end
          -- Parsers without indentation rules keep the indent of the filetype plugin
          local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
          if lang and vim.treesitter.query.get(lang, 'indents') then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    branch = 'main',
    event = 'VeryLazy',
    config = function()
      require('nvim-treesitter-textobjects').setup {
        select = { lookahead = true },
        move = { set_jumps = true },
      }

      local select = require 'nvim-treesitter-textobjects.select'
      local move = require 'nvim-treesitter-textobjects.move'
      local swap = require 'nvim-treesitter-textobjects.swap'
      local map = vim.keymap.set

      local selections = {
        aa = '@parameter.outer',
        ia = '@parameter.inner',
        af = '@function.outer',
        ['if'] = '@function.inner',
        ac = '@class.outer',
        ic = '@class.inner',
      }
      for keys, query in pairs(selections) do
        map({ 'x', 'o' }, keys, function()
          select.select_textobject(query, 'textobjects')
        end, { desc = 'Select ' .. query })
      end

      local jumps = {
        goto_next_start = { [']m'] = '@function.outer', [']]'] = '@class.outer' },
        goto_next_end = { [']M'] = '@function.outer', [']['] = '@class.outer' },
        goto_previous_start = { ['[m'] = '@function.outer', ['[['] = '@class.outer' },
        goto_previous_end = { ['[M'] = '@function.outer', ['[]'] = '@class.outer' },
      }
      for jump, keymaps in pairs(jumps) do
        for keys, query in pairs(keymaps) do
          map({ 'n', 'x', 'o' }, keys, function()
            move[jump](query, 'textobjects')
          end, { desc = jump .. ' ' .. query })
        end
      end

      map('n', '<leader>a', function()
        swap.swap_next '@parameter.inner'
      end, { desc = 'Swap with next parameter' })
      map('n', '<leader>A', function()
        swap.swap_previous '@parameter.inner'
      end, { desc = 'Swap with previous parameter' })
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
