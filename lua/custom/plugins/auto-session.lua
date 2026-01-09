return {
  'rmagatti/auto-session',
  lazy = false,
  opts = {
    suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" },
    auto_save = false,
    pre_save_cmds = { "Neotree close" },
    -- ⚠️ This will only work if Telescope.nvim is installed
    session_lens = {
      -- If load_on_setup is set to false, one needs to eventually call `require("auto-session").setup_session_lens()` if they want to use session-lens.
      buftypes_to_ignore = {}, -- list of buffer types what should not be deleted from current session
      load_on_setup = true,
      previewer = false,
    },
  },
  keys = {
    { "<leader>sss", "<cmd>SessionSearch<CR>", desc = "Search [S]ession" },
    { "<leader>ssd", "<cmd>SessionDelete<CR>", desc = "[S]ession [D]elete" },
    { "<leader>ssv", "<cmd>SessionSave<CR>", desc = "[S]ession Sa[V]e" },
  },
}
