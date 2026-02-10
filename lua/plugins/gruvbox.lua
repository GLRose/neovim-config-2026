return  {
  "morhetz/gruvbox",
  lazy = false,
  priority = 1000,
  config = function()
    vim.g.gruvbox_contrast_dark = "hard" -- options: soft, medium, hard
    vim.o.background = "dark"            -- or "light"
    vim.cmd.colorscheme("gruvbox")
  end
} 
