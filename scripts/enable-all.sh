#!/usr/bin/env bash
# Start wg1, the players' WireGuard network, then enable and start every SPT unit on taragarmr
# (server and both Fika headless clients, so boot starts them). Counterpart of
# stop-and-disable-all.sh.
set -euo pipefail

host=${SPT_HOST:-taragarmr}
. "$(dirname "$0")/wg1.sh"
units=(spt-server spt-headless spt-headless-2)

wg1 start
ssh "$host" systemctl --user enable --now "${units[@]}"
ssh "$host" systemctl --user --no-pager --lines=0 status "${units[@]}"
