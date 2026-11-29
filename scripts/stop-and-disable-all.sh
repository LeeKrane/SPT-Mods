#!/usr/bin/env bash
# Stop and disable every SPT unit on taragarmr (server and both Fika headless clients, so boot
# no longer starts them), then stop wg1, the players' WireGuard network. NixOS declares wg1's
# unit without an install section, so wg1 is only stopped, not disabled.
set -euo pipefail

host=${SPT_HOST:-taragarmr}
. "$(dirname "$0")/wg1.sh"
units=(spt-headless spt-headless-2 spt-server)

ssh "$host" systemctl --user disable --now "${units[@]}"
wg1 stop
ssh "$host" systemctl --user --no-pager --lines=0 status "${units[@]}" || true
