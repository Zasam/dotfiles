#!/usr/bin/env bash
# Bar module: Atlas's focus session — countdown while it runs, the next step when it waits.
# Click: start / pause / resume / start the next phase (pomodoro-toggle.sh); right-click: stop.
# shellcheck source=pomodoro-lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/pomodoro-lib.sh"

NOW=$(date +%s)
PREV=$(cat "$POMO_CACHE" 2>/dev/null)
FETCHED=$(jq -r '.fetched // 0' <<<"${PREV:-null}" 2>/dev/null || echo 0)
LEFT=$(jq -r --argjson now "$NOW" '
  .state.session as $s
  | if $s != null and $s.status == "running" then $s.remaining_secs - ($now - .fetched) else 1 end
' <<<"${PREV:-null}" 2>/dev/null || echo 1)

if [ $((NOW - FETCHED)) -ge "$POLL_SECS" ] || [ "${LEFT:-1}" -le 0 ]; then
  if pomo_fetch; then
    # A phase that ended on its own (Atlas's timer, not a click here) gets a desktop note.
    jq -r --argjson prev "${PREV:-null}" '
      ($prev.state.session // null) as $a | .state.session as $b
      | if $a == null or $b == null then empty
        elif $a.phase != $b.phase or ($a.status != "awaiting" and $b.status == "awaiting") then
          if $b.status == "awaiting" then "Break over — ready for the next focus phase"
          elif $b.phase == "work" then "Break over — focusing on \($b.habit_name)"
          else "Focus phase done — time for a \(if $b.phase == "long_break" then "long " else "" end)break" end
        else empty end
    ' "$POMO_CACHE" 2>/dev/null | while IFS= read -r msg; do notify-send -u normal "Focus session" "$msg"; done
  elif [ $((NOW - FETCHED)) -ge 60 ]; then
    printf '{"text":"%s —","tooltip":"Atlas unreachable","class":"none"}\n' $'\U000F051B'
    exit
  fi
fi

jq -c --argjson now "$NOW" \
  --arg timer $'\U000F051B' --arg coffee $'\U000F0176' --arg pause $'\U000F03E4' '
  def mmss: if . < 0 then 0 else . end | "\(. / 60 | floor | tostring | if length < 2 then "0" + . else . end):\(. % 60 | tostring | if length < 2 then "0" + . else . end)";
  .state.session as $s
  | if $s == null then
      {text: $timer, tooltip: "No focus session\nClick to start one", class: "idle"}
    else
      (if $s.status == "running" then $s.remaining_secs - ($now - .fetched) else $s.remaining_secs end) as $left
      | ("\($s.habit_name) — \($s.completed)/\($s.target) today") as $head
      | if $s.status == "awaiting" then
          {text: "\($timer) Start", tooltip: "\($head)\nBreak over — click to start the next focus phase\nRight-click to stop", class: "active"}
        elif $s.status == "paused" then
          {text: "\($pause) \($left | mmss)", tooltip: "\($head)\nPaused — click to resume\nRight-click to stop", class: "paused"}
        elif $s.phase == "work" then
          {text: "\($timer) \($left | mmss)", tooltip: "\($head)\nFocus — click to pause\nRight-click to stop", class: "active"}
        else
          {text: "\($coffee) \($left | mmss)", tooltip: "\($head)\n\(if $s.phase == "long_break" then "Long break" else "Break" end) — click to pause\nRight-click to stop", class: "break"}
        end
    end
' "$POMO_CACHE"
