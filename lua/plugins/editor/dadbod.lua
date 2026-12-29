-- Database client (:DBUI). SQL completion is wired in plugins/coding/completion.lua
return {
  'tpope/vim-dadbod',
  'kristijanhusak/vim-dadbod-completion',
  {
    'kristijanhusak/vim-dadbod-ui',
    cmd = { 'DBUI', 'DBUIToggle', 'DBUIAddConnection', 'DBUIFindBuffer' },
    keys = { { '<leader>ub', '<cmd>DBUIToggle<CR>', desc = 'Toggle data[B]ase UI' } },
  },
}
