-- .NET debugging through nvim-dap-cs (netcoredbg from Mason). Its C# launch configs are
-- wrapped to build the solution first; the Godot configs are added afterwards and build
-- the Godot solution themselves. nvim-dap-cs replaces dap.configurations.cs, so the
-- dotnet extra's own "Launch file" config never shows up next to these.
return {
    "NicholasMata/nvim-dap-cs",
    ft = "cs",
    dependencies = { "mfussenegger/nvim-dap" },
    config = function()
        require("dap-cs").setup({
            netcoredbg = {
                path = vim.fn.stdpath("data") .. "/mason/packages/netcoredbg/netcoredbg",
            },
        })

        local dap = require("dap")
        local build = require("config.dotnet_build").build
        for _, config in ipairs(dap.configurations.cs or {}) do
            local original_program = config.program
            config.program = function()
                if not build(vim.fn.getcwd()) then
                    return dap.ABORT
                end
                if type(original_program) == "function" then
                    return original_program()
                end
                return original_program
            end
        end

        vim.list_extend(dap.configurations.cs, require("config.godot").dap_configurations())
    end,
}
