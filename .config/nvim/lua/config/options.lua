-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
require("config.remote_clipboard").setup()
require("config.godot").setup()

vim.opt.relativenumber = false
vim.opt.scrolloff = 10
vim.opt.updatetime = 300

-- Prettier (formatting.prettier extra) only where a project has a prettier config, so it
-- doesn't reformat markdown/JSON/YAML everywhere else (e.g. the ~/wisdom vault).
vim.g.lazyvim_prettier_needs_config = true
