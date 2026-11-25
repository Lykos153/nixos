#!/usr/bin/env bash
# ~/.config/mango/swap-monitors.sh  –  usage: swap-monitors.sh left|right|up|down
# Swaps the visible windows of the current monitor with those of the monitor
# in direction <dir>.
# Set REVERSE=1 to reverse the order in which windows are moved.
set -euo pipefail
dir="${1:?usage: swap-monitors.sh left|right|up|down}"
REVERSE="${REVERSE:-0}"

case "$dir" in
  left)  opp=right ;;
  right) opp=left ;;
  up)    opp=down ;;
  down)  opp=up ;;
  *) echo "invalid direction: $dir" >&2; exit 1 ;;
esac

focused=$(mmsg get focusing-client)
cur=$(jq -r '.monitor' <<<"$focused")
focus_id=$(jq -r '.id' <<<"$focused")

# Print the IDs of all visible, non-scratchpad windows on monitor $1
collect() {
  mmsg get all-clients |
  jq -r --arg m "$1" '
    .clients[]
    | select(.monitor == $m and .is_visible and (.is_scratchpad | not))
    | .id'
}

rev() {
  if [ "$REVERSE" = 1 ]; then tac; else cat; fi
}

# Collect the current monitor's windows BEFORE changing anything
mapfile -t ids_cur < <(collect "$cur" | rev)

# Switch to the neighbouring monitor and find its name via the window focused there
mmsg dispatch "focusmon,${dir}"
other=$(mmsg get focusing-client 2>/dev/null | jq -r '.monitor // empty' || true)

ids_other=()
if [ -n "$other" ] && [ "$other" != "$cur" ]; then
  mapfile -t ids_other < <(collect "$other" | rev)
fi

# Phase 1: neighbour monitor -> current monitor (neighbour is the selected monitor now)
for id in "${ids_other[@]}"; do
  mmsg dispatch "tagmon,${opp},1" "client,${id}"
  mmsg dispatch "focusmon,${dir}"      # back to the neighbour monitor
done

# Phase 2: current monitor -> neighbour monitor
mmsg dispatch "focusmon,${opp}"        # back to the original monitor
for id in "${ids_cur[@]}"; do
  mmsg dispatch "tagmon,${dir},1" "client,${id}"
  mmsg dispatch "focusmon,${opp}"
done

# Re-focus the originally focused window (now on the neighbour monitor)
mmsg dispatch "focusid" "client,${focus_id}"

# Cursor warp
if [ $(( ${#ids_cur[@]} + ${#ids_other[@]} )) -gt 1 ]; then
  mmsg dispatch "focusstack,next"
  mmsg dispatch "focusstack,prev"
fi
