-- LazyVim formats on save through conform itself (toggle: <leader>uf), so only the
-- formatter list goes here; setting `format_on_save` makes LazyVim warn.
return {
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                rust = { "rustfmt" },
            },
        },
    },
}
