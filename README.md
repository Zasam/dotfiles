# dotfiles

Bare repo at `~/.dotfiles` with `$HOME` as its work tree — use the `dot` alias instead of
`git` (`dot status`, `dot add <file>`, `dot commit`). Desktop: Omarchy (Hyprland) on Arch.
Private notes (`~/.claude/TODO.md`, `NETWORK.md`) sync via Nextcloud and are never tracked.

This file is the cheat-sheet for everything custom in here: one line per script, alias,
binding and bar module. Add a line in the same commit that adds the thing.

## Scripts (`~/.local/bin`)

| Command | What it does |
|---|---|
| `laptop-desktop [output…]` | Opens omarchy-predator's running session in VNC viewers, one window per monitor, over an SSH tunnel (LAN only). Also in the app launcher as "Laptop Desktop" (failures → notification + `journalctl -t laptop-desktop`). Use Super+Shift+Esc to pass keys through. |
| `dot-pull` | Fast-forwards the dotfiles to `origin/main` (fetch + `merge --ff-only`, never overwrites); notifies when it can't. Run hourly by `dot-pull.timer` (user), enabled on the laptop only: `systemctl --user enable --now dot-pull.timer`. |
| `pkg-sync` | Keeps the packages both machines should have in step, from `.config/packages/shared.txt` (opt-in; machine-specific packages stay off). Plain `pkg-sync` shows what's missing here (and what was dropped from the list since the last run) and asks before installing/uninstalling; `--check` only reports; `add`/`remove <pkg…>` edit the list. Commit and push the list afterwards. |
| `huion-pad-keys` | Maps the Huion WH1409's 12 express keys to LibreSprite shortcuts via a virtual keyboard. Runs as `huion-pad-keys.service` (user), needs `.config/huion-pad-keys/70-huion-pad.rules` in `/etc/udev/rules.d/`. |

## Shell (`.bashrc`)

| Alias / function | What it does |
|---|---|
| `dev` | `cd ~/dev/projects` |
| `dot` · `dotlg` | git · lazygit for this repo |
| `fcd` | fuzzy-pick a directory (fd + fzf) and `cd` into it |
| `claude` | wrapper: refuses to start in `~/dev` or `~/dev/releases` |
| `atlas-deploy`, `agent-deploy` | run ATLAS's `atlas/deploy.sh` / `agent/deploy.sh` |
| `sshadd` | `ssh-add ~/.ssh/id_ed25519` |
| `lg` · `vim` · `tmux` | lazygit · nvim · zellij (`command tmux` for the real one) |
| `dr` `dw` `db` `bp-linux64` · `cr` | dotnet run/watch/build/publish -r · cargo run |
| `files` · `data` · `q` | open cwd in the file manager · `~/Data` · exit |

Machine-only overrides go in `~/.bashrc.local` (untracked); secrets in `~/.bash_secrets`.

## Keybindings (`.config/hypr/bindings.lua`)

Super+K lists every binding with its description, custom ones included.

| Keys | What it does |
|---|---|
| Super+Alt+V / Super+Shift+V | start / stop the voice pipeline (`voice-assistant/scripts/lva-control.py`) |
| Super+Shift+Esc | toggle key pass-through: no desktop binding fires, keys go to the focused window (e.g. laptop-desktop's VNC) |

## Bar modules (`.config/omarchy/shell.json`, scripts in `.config/omarchy/bar/scripts/`)

| Module | What it shows |
|---|---|
| `habits` | Atlas habits done/due today (` 3/5`, highlighted once all are done); tooltip lists each with ✓/○; click opens Atlas › Planning |

Atlas's address lives only in `atlas-env.sh` (sourced by every script that talks to Atlas);
click handlers open Atlas pages with `atlas-open.sh <route>`.
| `servers` | reachability of the home services (listed in `servers-list.sh`); click opens a picker |
| `project` | the last shell's project dir + git branch; click opens a terminal there |
| `pomodoro` | 25/5/15 Pomodoro timer; click toggles, `pomodoro-reset.sh` resets |
| `resources` | CPU + RAM |
| `kdeconnect` | paired phone's reachability + battery |
| `screentime` | today's active screen time from Atlas; tooltip: right now, vs. 7-day average, categories, top apps/sites; click opens Atlas › Screen time |

## Omarchy hooks (`.config/omarchy/hooks/`)

| Hook | What it does |
|---|---|
| `post-update.d/50-patch-resync` | After `omarchy update`: reruns `lock-patch/resync` / `login-patch/resync` only when the update changed the stock files the patched screens were built from (lock: hash recorded by its resync via `lock-patch/stock-hash`; login: `/usr/local/share/nicklas-splash/stock.sha256`). A patch that no longer applies leaves the stock screen and a notification. Also notifies when `pkg-sync --check` has something pending. |
| `theme-set.d/20-cursor`, `30-zellij` | follow the theme's cursor and zellij colors |

## Launcher entries (`.local/share/applications/`)

`laptop-desktop.desktop` — see Scripts.
