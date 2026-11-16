#!/usr/bin/env bash
# The services the `servers` bar module checks — one place to add, remove or re-address one.
# Parallel arrays: display name, host label, URL. Sourced by servers.sh.
_SERVERS_LIST_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=atlas-env.sh
source "$_SERVERS_LIST_DIR/atlas-env.sh"

# shellcheck disable=SC2034  # used by the scripts sourcing this file
NAMES=("Home Assistant" "Immich"                 "Nextcloud"              "Pi-hole"              "Atlas")
# shellcheck disable=SC2034
HOSTS=("RPI5"           "RPI5"                   "RPI5"                   "RPI3"                 "RPI5")
# shellcheck disable=SC2034
# The LAN services are HTTPS-only behind pi5's Caddy since 2026-11-07 (NETWORK.md).
URLS=( "https://ha.home.zasam.de"
       "https://photos.home.zasam.de"
       "https://cloud.home.zasam.de"
       "https://pihole.home.zasam.de"
       "$ATLAS_URL" )
