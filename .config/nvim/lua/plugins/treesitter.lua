-- LazyVim sets up nvim-treesitter (main branch); this list is appended to its own.
return {
    "nvim-treesitter/nvim-treesitter",
    opts = {
        ensure_installed = {
            "rust",
            "toml",
            "ron",
            "c_sharp",
            "razor",
            "godot_resource",
            "gdshader",
            "html",
            "lua",
            "vim",
            "vimdoc",
        },
    },
}
