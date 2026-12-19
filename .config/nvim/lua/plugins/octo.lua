-- The util.octo extra falls back to telescope when it doesn't detect the snacks_picker
-- extra; snacks is this config's picker (LazyVim default), and telescope isn't installed.
return {
    "pwntester/octo.nvim",
    opts = { picker = "snacks" },
}
