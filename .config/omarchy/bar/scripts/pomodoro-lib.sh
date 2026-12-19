#!/usr/bin/env bash
# Shared by the bar's pomodoro scripts. The focus session lives in Atlas (Planning ›
# Pomodoro, GET/POST /api/planning/pomodoro…), so the bar, Atlas's tabs and the phone show
# and control the same timer. pomodoro.sh polls every second but asks Atlas at most every
# POLL_SECS (and when a phase runs out), counting down from the cached answer in between.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=atlas-env.sh
source "$SCRIPT_DIR/atlas-env.sh"

POMO_CACHE="$HOME/.cache/atlas-pomodoro.json"   # {"fetched": <epoch>, "state": PomodoroState}
POLL_SECS=10

# Stores a PomodoroState answer (stdin) with the time it arrived; fails on an empty answer.
pomo_store() {
  local body
  body=$(cat)
  [ -n "$body" ] || return 1
  jq -c --argjson now "$(date +%s)" '{fetched: $now, state: .}' <<<"$body" >"$POMO_CACHE.tmp" 2>/dev/null \
    && mv "$POMO_CACHE.tmp" "$POMO_CACHE"
}

pomo_fetch() { atlas_curl -f "$ATLAS_URL/api/planning/pomodoro" | pomo_store; }

# POST a control (start/pause/resume/next/stop) and cache Atlas's answer.
pomo_post() {
  local action=$1 body=${2:-'{}'}
  atlas_curl -f -X POST -H 'Content-Type: application/json' -d "$body" \
    "$ATLAS_URL/api/planning/pomodoro/$action" | pomo_store
}
