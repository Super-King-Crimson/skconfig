-- using lazy.nvim because its good
-- guard clause so this file isn't run recursively
if LAZY_INITIALIZED then return {} end
LAZY_INITIALIZED = true

-- set these before everything else so lazy keymaps, fonts, and plugins work
_G.IGNORE_FILES = {
  "cs.meta",
  "cs.uid",
  "asset.meta",
}

vim.g.have_nerd_font = true

vim.g.mapleader = " "
vim.g.maplocalleader = "s"
vim.keymap.set("", "s", "<Nop>", { silent = true, noremap = true })

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out,                            "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  install = {
    missing = false,
    colorscheme = { "moonfly" },
  },
  change_detection = {
    enabled = false,
    notify = false,
  },
  spec = { import = "skc.plugins", },
})
