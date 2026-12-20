-- C# runs on Roslyn (roslyn.lua), not the dotnet extra's OmniSharp.
return {
    -- The dotnet extra's go-to-definition helper for OmniSharp; unused without it.
    { "Hoffs/omnisharp-extended-lsp.nvim", enabled = false },
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                omnisharp = false,
            },
        },
    },
    {
        "mason-org/mason.nvim",
        opts = {
            registries = {
                "github:mason-org/mason-registry",
                "github:Crashdummyy/mason-registry",
            },
        },
    },
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {
            ensure_installed = {},
            automatic_installation = false,
        },
    },
}
