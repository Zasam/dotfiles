return {
    {
        "mrcjkb/rustaceanvim",
        version = "^9",
        lazy = false, -- rustaceanvim lazy-loads itself on Rust files
        -- rustaceanvim reads vim.g.rustaceanvim when a Rust buffer opens, so it is
        -- set in `init`. rust-analyzer reports its own progress (indexing, cargo
        -- check), which Noice shows bottom right.
        init = function()
            vim.g.rustaceanvim = {
                server = {
                    on_attach = function(_, bufnr)
                        vim.keymap.set("n", "<leader>ca", function()
                            vim.cmd.RustLsp("codeAction")
                        end, { desc = "Code Action (grouped)", buffer = bufnr })
                        vim.keymap.set("n", "K", function()
                            vim.cmd.RustLsp({ "hover", "actions" })
                        end, { desc = "Hover Actions", buffer = bufnr })
                    end,
                    default_settings = {
                        ["rust-analyzer"] = {
                            check = { command = "clippy" },
                        },
                    },
                },
            }
        end,
    },
}
