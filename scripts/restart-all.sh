#!/usr/bin/env bash
# Restart every SPT unit on taragarmr that is enabled (starts on boot): the main server (6969)
# and both Fika headless clients, which host its raids. A disabled unit (systemctl --user
# disable) is left alone. The headless units wait for the server's port, so this returns once
# all are up. Starts (never restarts) wg1, the players' WireGuard network, first.
set -euo pipefail

host=${SPT_HOST:-taragarmr}
. "$(dirname "$0")/wg1.sh"
all=(spt-server spt-headless spt-headless-2)

units=()
for u in "${all[@]}"; do
  if [ "$(ssh "$host" systemctl --user is-enabled "$u" 2>/dev/null)" = enabled ]; then units+=("$u"); fi
done
[ "${#units[@]}" -gt 0 ] || { echo "No enabled SPT units on $host" >&2; exit 1; }
wg1 start
ssh "$host" systemctl --user restart "${units[@]}"
ssh "$host" systemctl --user --no-pager --lines=0 status "${units[@]}"
