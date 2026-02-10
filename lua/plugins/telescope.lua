return  {
  "nvim-telescope/telescope.nvim",
  branch = "master",                     -- updated from the ancient 0.1.9 tag
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {                               -- keymaps are created at the right time
    { "<C-p>",      "<cmd>Telescope find_files<cr>", desc = "Find files" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>",  desc = "Live grep" },
  },
}
