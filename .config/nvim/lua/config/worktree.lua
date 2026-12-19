-- :WorktreeSwitch [path] — pick a git worktree of the current repo and restart Neovim
-- inside it (Neovim 0.12's built-in :restart). A full restart instead of a plain :cd so
-- LSP servers, neotest and the file explorer all re-root on the new checkout. The old
-- worktree's session is saved by persistence.nvim on exit, and the new worktree's last
-- session (if any) is restored after the restart.
local M = {}

---@class Worktree
---@field path string
---@field branch string? short branch name, nil when detached
---@field head string?
---@field bare boolean

--- Parses `git worktree list --porcelain` output.
---@param lines string[]
---@return Worktree[]
function M.parse(lines)
    local worktrees, current = {}, nil
    for _, line in ipairs(lines) do
        local path = line:match("^worktree (.+)$")
        if path then
            current = { path = path, bare = false }
            table.insert(worktrees, current)
        elseif current then
            local head = line:match("^HEAD (%x+)$")
            local branch = line:match("^branch refs/heads/(.+)$")
            if head then
                current.head = head
            elseif branch then
                current.branch = branch
            elseif line == "bare" then
                current.bare = true
            end
        end
    end
    return vim.tbl_filter(function(wt)
        return not wt.bare
    end, worktrees)
end

---@return Worktree[]?, string? error
local function list_worktrees()
    local result = vim.system({ "git", "worktree", "list", "--porcelain" }, { cwd = vim.fn.getcwd(), text = true })
        :wait()
    if result.code ~= 0 then
        return nil, vim.trim(result.stderr)
    end
    return M.parse(vim.split(result.stdout, "\n", { trimempty = true }))
end

---@param wt Worktree
---@return string
local function label(wt)
    local ref = wt.branch or ("detached @ " .. (wt.head or "?"):sub(1, 8))
    local here = vim.fs.normalize(wt.path) == vim.fs.normalize(vim.fn.getcwd()) and "  (current)" or ""
    return string.format("%-30s %s%s", ref, vim.fn.fnamemodify(wt.path, ":~"), here)
end

---@param path string
function M.switch_to(path)
    path = vim.fs.normalize(vim.fn.fnamemodify(path, ":p"))
    if vim.fn.isdirectory(path) == 0 then
        vim.notify("Not a directory: " .. path, vim.log.levels.ERROR)
        return
    end
    -- :restart stops Neovim with :qall, which refuses on unsaved changes; say so up front.
    local modified = vim.tbl_filter(function(buf)
        return vim.bo[buf].modified and vim.bo[buf].buflisted
    end, vim.api.nvim_list_bufs())
    if #modified > 0 then
        vim.notify(#modified .. " buffer(s) have unsaved changes — :wa first, then switch again", vim.log.levels.WARN)
        return
    end
    -- `!`: skip :restart's own session, which would cd back to the old worktree.
    vim.cmd(
        string.format(
            "restart! lua vim.cmd.cd(vim.fn.fnameescape(%q)); pcall(function() require('persistence').load() end)",
            path
        )
    )
end

---@param path string? jump straight to this worktree instead of picking one
function M.switch(path)
    if path and path ~= "" then
        return M.switch_to(path)
    end
    local worktrees, err = list_worktrees()
    if not worktrees then
        vim.notify("git worktree list failed: " .. (err or ""), vim.log.levels.ERROR)
        return
    end
    if #worktrees < 2 then
        vim.notify("This repo has no other worktrees", vim.log.levels.INFO)
        return
    end
    vim.ui.select(worktrees, { prompt = "Switch to worktree", format_item = label }, function(choice)
        if choice then
            M.switch_to(choice.path)
        end
    end)
end

function M.setup()
    vim.api.nvim_create_user_command("WorktreeSwitch", function(opts)
        M.switch(opts.args)
    end, {
        nargs = "?",
        complete = function()
            local worktrees = list_worktrees() or {}
            return vim.tbl_map(function(wt)
                return wt.path
            end, worktrees)
        end,
        desc = "Restart Neovim inside another git worktree",
    })
    vim.keymap.set("n", "<leader>gw", M.switch, { desc = "Switch Worktree (restart)" })
end

return M
