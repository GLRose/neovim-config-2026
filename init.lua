-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({{ "Failed to clone lazy.nvim", "ErrorMsg" }}, true, {})
    return
  end
end
vim.opt.rtp:prepend(lazypath)
vim.opt.clipboard = "unnamedplus"
require("vim-options")
require("lazy").setup(
  {
    import = "plugins"
  }
)


