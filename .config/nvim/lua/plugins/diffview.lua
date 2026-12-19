-- Whole-branch / worktree review: `:DiffviewOpen develop...HEAD` shows everything a branch
-- changed since it forked; file history follows a file across commits.
return {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory" },
    keys = {
        { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Diffview (working tree)" },
        { "<leader>gV", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview File History" },
        { "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Close Diffview" },
    },
    opts = {},
}
