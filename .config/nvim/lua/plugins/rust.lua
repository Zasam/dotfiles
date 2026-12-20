-- Overrides on top of LazyVim's lang.rust extra (rustaceanvim, crates.nvim for Cargo.toml,
-- codelldb debugging via <leader>dr, neotest adapter). rust-analyzer comes from rustup so it
-- matches the toolchain; it reports its own progress (indexing, cargo check), which Noice shows.
local function rust_lsp(cmd)
    return function()
        vim.cmd.RustLsp(cmd)
    end
end

return {
    {
        "mrcjkb/rustaceanvim",
        version = "^9",
        opts = function(_, opts)
            opts.server.default_settings["rust-analyzer"].check = { command = "clippy" }
        end,
    },
    {
        -- LazyVim's LSP keymaps are set on LspAttach after rustaceanvim's on_attach, so
        -- buffer maps made there get overwritten. Per-server `keys` are applied after the
        -- generic ones instead. `enabled = false`: rustaceanvim starts rust-analyzer itself.
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                ["rust-analyzer"] = {
                    enabled = false,
                    keys = {
                        { "<leader>ca", rust_lsp("codeAction"), desc = "Code Action (grouped)" },
                        { "K", rust_lsp({ "hover", "actions" }), desc = "Hover Actions" },
                        { "<leader>ce", rust_lsp("explainError"), desc = "Explain Error (rustc --explain)" },
                        { "<leader>cE", rust_lsp("renderDiagnostic"), desc = "Render Diagnostic (as cargo prints it)" },
                        { "<leader>co", rust_lsp("openCargo"), desc = "Open Cargo.toml" },
                    },
                },
            },
        },
    },
}
