-- Options, keymaps and autocmds live in lua/config/ — LazyVim loads its defaults
-- first and then those files, so settings made here would be overwritten.
vim.g.mapleader = " "

vim.filetype.add({
    extension = {
        razor = "razor",
        cshtml = "razor",
    },
})

require("config.lazy")
