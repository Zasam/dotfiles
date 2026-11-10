#!/usr/bin/env bash
# Godot "external editor" hook: opens a file in the nvim serving Godot, or starts one.
# Godot args: {project} {file} {line} {col}
set -euo pipefail

SOCKET="${XDG_RUNTIME_DIR:-/tmp}/godot-nvim.sock" # must match M.socket in lua/config/godot.lua
project="$1"
file="$2"
line="${3:-1}"
col="${4:-1}"
# Godot sends 0 when it has no position (e.g. opening a script from the FileSystem dock).
((line < 1)) && line=1
((col < 1)) && col=1

if nvim --server "$SOCKET" --remote-expr 1 >/dev/null 2>&1; then
    nvim --server "$SOCKET" --remote "$file"
    nvim --server "$SOCKET" --remote-expr "execute('call cursor($line, $col)')" >/dev/null
else
    cd "$project"
    exec uwsm-app -- xdg-terminal-exec nvim "+call cursor($line, $col)" "$file"
fi
