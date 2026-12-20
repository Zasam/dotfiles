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
| `<leader>ac` / `af` / `ar` / `aC` | Claude Code (claudecode.nvim, `ai.claudecode` extra): toggle / focus / resume / continue. Runs `claude` in a split and connects as its IDE, so Claude sees the open file and selection and shows edits as diffs. |
| `<leader>ab`, `<leader>as` (visual) | Add the current buffer / send the selection to Claude. |
| `<leader>aa` / `<leader>ad` | Accept / deny the diff Claude proposed. |

### Rust (rustaceanvim, `lua/plugins/rust.lua`)

| Key | What it does |
|---|---|
| `K` | Hover with actions (run, debug, go to impl). |
| `<leader>ca` | Grouped code actions. |
| `<leader>ce` / `<leader>cE` | Explain the error under the cursor (`rustc --explain`) / show the diagnostic as cargo prints it. |
| `<leader>co` | Open the crate's `Cargo.toml`; in it, crates.nvim shows versions and completes crate names. |
| `<leader>dr` | Pick a debuggable target (tests, binaries) and debug it with codelldb. |

## Notes

- Prettier only formats in projects that have a prettier config (`vim.g.lazyvim_prettier_needs_config`).
- C# debug launches (`nvim-dap-cs`, `lua/plugins/dotnet-debug.lua`) build the solution first
  without blocking the editor (`lua/config/dotnet_build.lua`); Godot configs live in `lua/config/godot.lua`.
- C# uses Roslyn (`roslyn.nvim`, Crashdummyy Mason registry); the dotnet extra's OmniSharp
  and its helper plugin are switched off in `lua/plugins/disable-omnisharp.lua`.
- Rust: rust-analyzer comes from rustup (matches the toolchain), with clippy as the check
  command. Python: pyright + ruff, venv picker on `<leader>cv`.
- `.styluaignore` lists files shipped by Omarchy's `omarchy-nvim` package, kept in their original style.

## System tools used

`git`, `lazygit`, `gh`, `rg`, `fd`, `tree-sitter` (CLI), `ast-grep` (snacks structural search),
`mmdc` + `magick` + `gs` + `tectonic` (snacks image rendering), `dotnet`, `rustup`
(`rust-analyzer` component), `claude` (Claude Code CLI). Language servers
and formatters install through Mason on first start.
