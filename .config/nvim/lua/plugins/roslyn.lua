-- C# / Razor through the Roslyn language server (Mason package "roslyn" from the
-- Crashdummyy registry, see disable-omnisharp.lua). roslyn.nvim ships the server
-- definition itself (lsp/roslyn.lua); overrides go through vim.lsp.config, plugin
-- options through `opts`. Keymaps come from LazyVim's LSP defaults.

-- Roslyn reports no progress while it loads a solution, so the time between
-- attaching and `workspace/projectInitializationComplete` is reported as one
-- progress item. Noice shows it bottom right, like rust-analyzer's indexing.
local PROGRESS_TOKEN = "roslyn-project-load"
-- In daemon mode a reused server may skip the completion message; don't spin forever.
local PROGRESS_TIMEOUT_MS = 10 * 60 * 1000

---@type table<integer, boolean> client id -> still loading
local loading = {}

local function report(client_id, value)
    vim.lsp.handlers["$/progress"](nil, { token = PROGRESS_TOKEN, value = value }, {
        client_id = client_id,
        method = "$/progress",
    })
end

local function finish_loading(client_id)
    if not loading[client_id] then
        return
    end
    loading[client_id] = false
    if vim.lsp.get_client_by_id(client_id) then
        report(client_id, { kind = "end", message = "ready" })
    end
end

local function start_loading(client)
    if loading[client.id] ~= nil then
        return
    end
    loading[client.id] = true
    local target = require("roslyn.store").get(client.id) or client.config.root_dir or "project"
    report(client.id, { kind = "begin", title = "Loading " .. vim.fs.basename(target) })
    vim.defer_fn(function()
        finish_loading(client.id)
    end, PROGRESS_TIMEOUT_MS)
end

return {
    "seblyng/roslyn.nvim",
    ft = { "cs", "razor" },
    -- `init`, not `config`: loading the plugin enables and starts the server right
    -- away, so these overrides must already be registered by then.
    init = function()
        vim.lsp.config("roslyn", {
            handlers = {
                ["workspace/projectInitializationComplete"] = function(err, result, ctx)
                    finish_loading(ctx.client_id)
                    return require("roslyn.lsp.handlers")["workspace/projectInitializationComplete"](err, result, ctx)
                end,
            },
        })

        vim.api.nvim_create_autocmd("LspAttach", {
            group = vim.api.nvim_create_augroup("roslyn_load_progress", { clear = true }),
            callback = function(args)
                local client = vim.lsp.get_client_by_id(args.data.client_id)
                if client and client.name == "roslyn" then
                    start_loading(client)
                end
            end,
        })
    end,
    opts = {},
}
