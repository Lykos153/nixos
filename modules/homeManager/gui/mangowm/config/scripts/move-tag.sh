#!/usr/bin/env bash
# Usage: move-tag.sh left|right|up|down
set -euo pipefail
dir="${1:?left|right|up|down}"
REVERSE="${REVERSE:-0}"

focused=$(mmsg get focusing-client)
mon=$(jq -r '.monitor' <<<"$focused")
focus_id=$(jq -r '.id' <<<"$focused")

mapfile -t ids < <(
  mmsg get all-clients |
  jq -r --arg m "$mon" '
    .clients[]
    | select(.monitor == $m and .is_visible and (.is_scratchpad | not))
    | .id'
)

[ "${#ids[@]}" -gt 0 ] || exit 0

if [ "$REVERSE" = 1 ]; then
  mapfile -t ids < <(printf '%s\n' "${ids[@]}" | tac)
fi

for id in "${ids[@]}"; do
  mmsg dispatch "tagmon,${dir},1" "client,${id}"
  mmsg dispatch "focusmon,${mon}"
done

mmsg dispatch "focusid" "client,${focus_id}"

# Nudge the cursor: cycle away and back (focusstack warps if warpcursor=1)
if [ "${#ids[@]}" -gt 1 ]; then
  mmsg dispatch "focusstack,next"
  mmsg dispatch "focusstack,prev"
fi
