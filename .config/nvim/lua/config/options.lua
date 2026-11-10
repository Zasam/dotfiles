-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
require("config.remote_clipboard").setup()
require("config.godot").setup()

vim.opt.relativenumber = false
vim.opt.scrolloff = 10
vim.opt.updatetime = 300
