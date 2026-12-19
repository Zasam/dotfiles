#!/usr/bin/env bash
# Right-click on the pomodoro module: stop Atlas's focus session (an unfinished focus phase
# isn't logged).
# shellcheck source=pomodoro-lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/pomodoro-lib.sh"
pomo_post stop
