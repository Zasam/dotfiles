# Neovim config

Based on [LazyVim](https://lazyvim.github.io/installation). Requires Neovim ≥ 0.12.

## Custom commands

| Command / key | What it does |
|---|---|
| `:WorktreeSwitch [path]`, `<leader>gw` | Pick a git worktree of the current repo (or pass its path; Tab completes) and restart Neovim inside it via the built-in `:restart`. The old worktree's session is saved and the new one's last session restored (persistence.nvim). Refuses while buffers have unsaved changes. |
| `:restart` | Built into Neovim 0.12: restart in place, restoring the session. |
| `:GitBlameLine` | Print `git blame` for the cursor line. |
| `<leader>gv` / `<leader>gV` / `<leader>gq` | Diffview: working tree diff / current file's history / close. For a branch review: `:DiffviewOpen develop...HEAD`. |
| `<leader>gi` `gp` `gr` `gS` | GitHub issues / PRs / repos / search via Octo (needs `gh auth login`). |

## Notes

- Prettier only formats in projects that have a prettier config (`vim.g.lazyvim_prettier_needs_config`).
- C# debug launches (`nvim-dap-cs`, `lua/plugins/dotnet-debug.lua`) build the solution first
  without blocking the editor (`lua/config/dotnet_build.lua`); Godot configs live in `lua/config/godot.lua`.
- `.styluaignore` lists files shipped by Omarchy's `omarchy-nvim` package, kept in their original style.

## System tools used

`git`, `lazygit`, `gh`, `rg`, `fd`, `tree-sitter` (CLI), `ast-grep` (snacks structural search),
`mmdc` + `magick` + `gs` + `tectonic` (snacks image rendering), `dotnet`. Language servers
and formatters install through Mason on first start.
