-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
local map = vim.keymap.set

-- Window navigation with Alt+hjkl, also out of terminal buffers. In normal and
-- insert mode Alt+j/k keep LazyVim's "move line"; Ctrl+hjkl navigates there too.
for _, mode in ipairs({ "n", "i", "t" }) do
    map(mode, "<A-h>", "<C-\\><C-n><C-w>h", { desc = "Go to Left Window" })
    map(mode, "<A-l>", "<C-\\><C-n><C-w>l", { desc = "Go to Right Window" })
end
map("t", "<A-j>", "<C-\\><C-n><C-w>j", { desc = "Go to Lower Window" })
map("t", "<A-k>", "<C-\\><C-n><C-w>k", { desc = "Go to Upper Window" })
map("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit Terminal Mode" })

-- Not plain <leader>c: that is LazyVim's code group, and mapping it delays <leader>ca etc.
map("v", "<leader>cH", function()
    vim.cmd([['<-1put ="<!--"]])
    vim.cmd([['>put ="-->"]])
end, { desc = "Wrap Selection in HTML Comment" })

require("config.worktree").setup()

vim.api.nvim_create_user_command("GitBlameLine", function()
    local result = vim.system({
        "git",
        "blame",
        "-L",
        vim.fn.line(".") .. ",+1",
        vim.api.nvim_buf_get_name(0),
    }, { text = true }):wait()
    print(result.code == 0 and result.stdout or result.stderr)
end, { desc = "Print git blame for current line" })
