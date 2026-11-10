-- Godot (C#) integration: an nvim server for Godot's "external editor" and DAP configs
-- that run the game through the Godot executable under netcoredbg.
local M = {}

-- Fixed path so the single, editor-wide Godot setting can always reach nvim.
-- Must match SOCKET in ~/.config/nvim/scripts/godot-open.sh.
M.socket = (vim.env.XDG_RUNTIME_DIR or vim.fn.stdpath("run")) .. "/godot-nvim.sock"

local function project_root()
    return vim.fs.root(vim.fn.getcwd(), "project.godot")
end

local function godot_executable()
    return vim.fn.exepath(vim.env.GODOT or "godot-mono")
end

local function socket_in_use()
    local ok, chan = pcall(vim.fn.sockconnect, "pipe", M.socket)
    if ok and chan > 0 then
        vim.fn.chanclose(chan)
        return true
    end
    return false
end

local function start_server()
    if not project_root() then
        return
    end
    if vim.uv.fs_stat(M.socket) then
        if socket_in_use() then
            return -- another nvim already serves Godot
        end
        os.remove(M.socket) -- stale socket left by a crashed nvim
    end
    vim.fn.serverstart(M.socket)
end

-- The project dir holds both a .sln and a .csproj, so `dotnet build <dir>` would
-- fail with MSB1011; build the solution explicitly.
local function build(root)
    local target = vim.fn.glob(root .. "/*.sln", false, true)[1] or root
    vim.notify("Building " .. vim.fs.basename(target) .. "...", vim.log.levels.INFO)
    local result = vim.fn.system({ "dotnet", "build", target })
    if vim.v.shell_error ~= 0 then
        vim.notify("Build failed:\n" .. result, vim.log.levels.ERROR)
        return false
    end
    vim.notify("Build succeeded", vim.log.levels.INFO)
    return true
end

function M.dap_configurations()
    local dap = require("dap")
    return {
        {
            type = "coreclr",
            name = "Godot: launch game",
            request = "launch",
            program = function()
                local root = project_root()
                if not root then
                    vim.notify("No project.godot above " .. vim.fn.getcwd(), vim.log.levels.ERROR)
                    return dap.ABORT
                end
                if not build(root) then
                    return dap.ABORT
                end
                return godot_executable()
            end,
            args = function()
                return { "--path", project_root() }
            end,
            cwd = function()
                return project_root()
            end,
        },
        {
            type = "coreclr",
            name = "Godot: attach to running game",
            request = "attach",
            processId = function()
                return require("dap.utils").pick_process({ filter = "godot" })
            end,
        },
    }
end

function M.setup()
    start_server()
end

return M
