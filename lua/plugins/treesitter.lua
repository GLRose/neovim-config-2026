return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {
          "lua",
          "vim",
          "vimdoc",
          "query",
          "bash",
          "json",
          "html",
          "css",
          "javascript",
          "typescript",
          "python",
          "c",
          "cpp",
        },
        highlight = { enable = true },
      })
    end,
  },
}
