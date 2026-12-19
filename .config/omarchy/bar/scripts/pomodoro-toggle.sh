#!/usr/bin/env bash
# Click on the pomodoro module: the one obvious next step for Atlas's focus session.
# No session → start one for today's pomodoro habit (the first due today, else the first
# active one); running → pause; paused → resume; waiting after a break → start the next phase.
# shellcheck source=pomodoro-lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/pomodoro-lib.sh"

pomo_fetch || { notify-send -u normal "Focus session" "Atlas unreachable"; exit 1; }
STATUS=$(jq -r '.state.session.status // "none"' "$POMO_CACHE")

case "$STATUS" in
  running) pomo_post pause ;;
  paused) pomo_post resume ;;
  awaiting) pomo_post next ;;
  none)
    HABIT=$(atlas_curl "$ATLAS_URL/api/planning/habits" | jq -r --arg today "$(date +%F)" '
      [.[] | select(.habit_type == "pomodoro" and .paused == false)]
      | (map(select(.current_period == $today)) + .) | first | .id // empty')
    if [ -z "$HABIT" ]; then
      notify-send -u normal "Focus session" "No active pomodoro habit in Atlas"
      exit 1
    fi
    pomo_post start "{\"habit_id\": $HABIT}"
    ;;
esac
