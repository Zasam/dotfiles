#!/usr/bin/env bash
# Single source of truth for Atlas's address and token — sourced by every bar script that talks
# to Atlas (habits, servers-list, screentime, atlas-open). Since 2026-11-07 Atlas is HTTPS-only
# and needs a device token: the one the desktop widgets use (~/.config/atlas/desktop-widgets.env,
# ATLAS_TOKEN). The token never goes on a command line (`ps` would show it): atlas_curl hands it
# to curl as a header file.
ATLAS_URL="https://atlas.home.zasam.de"
ATLAS_TOKEN=$(sed -n 's/^ATLAS_TOKEN=//p' "$HOME/.config/atlas/desktop-widgets.env" 2>/dev/null)

atlas_curl() {
  curl -s --max-time 3 --connect-timeout 2 -H @<(printf 'Authorization: Bearer %s\n' "$ATLAS_TOKEN") "$@"
}
