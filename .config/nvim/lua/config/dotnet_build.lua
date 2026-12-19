-- `dotnet build` before a debug launch. Shared by the C# and Godot DAP configurations.
local M = {}

-- A folder holding both a .sln and a .csproj makes `dotnet build <dir>` fail with
-- MSB1011, so build the solution explicitly when there is one.
---@param dir string
---@return string
local function build_target(dir)
    for _, pattern in ipairs({ "/*.sln", "/*.slnx" }) do
        local solution = vim.fn.glob(dir .. pattern, false, true)[1]
        if solution then
            return solution
        end
    end
    return dir
end

---@param cmd string[]
---@return vim.SystemCompleted
local function run(cmd)
    local co, is_main = coroutine.running()
    if not co or is_main then
        return vim.system(cmd, { text = true }):wait()
    end
    -- nvim-dap evaluates config functions inside a coroutine: yield so the editor
    -- stays responsive during the build instead of freezing until it finishes.
    local result
    vim.system(cmd, { text = true }, function(completed)
        result = completed
        vim.schedule(function()
            coroutine.resume(co)
        end)
    end)
    coroutine.yield()
    return result
end

--- Builds the solution (or project) in `dir`; reports progress and errors via notify.
---@param dir string
---@return boolean ok
function M.build(dir)
    local target = build_target(dir)
    vim.notify("Building " .. vim.fs.basename(target) .. "...", vim.log.levels.INFO)
    local result = run({ "dotnet", "build", target })
    if result.code ~= 0 then
        -- MSBuild prints compiler errors on stdout.
        vim.notify("Build failed:\n" .. result.stdout .. result.stderr, vim.log.levels.ERROR)
        return false
    end
    vim.notify("Build succeeded", vim.log.levels.INFO)
    return true
end

return M
