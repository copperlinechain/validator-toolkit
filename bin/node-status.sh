#!/bin/sh
# Local node health snapshot. Exits non-zero if any threshold is breached.
set -eu
HOME_DIR="${NODE_HOME:-/var/lib/node}"
MAX_DISK=85
MAX_BLOCK_AGE=90

fail=0

disk=$(df -P "$HOME_DIR" | awk 'NR==2 {gsub("%","",$5); print $5}')
echo "disk_used_percent=$disk"
[ "$disk" -le "$MAX_DISK" ] || { echo "FAIL: disk above ${MAX_DISK}%"; fail=1; }

if [ -f "$HOME_DIR/data/priv_validator_state.json" ]; then
  age=$(( $(date +%s) - $(stat -c %Y "$HOME_DIR/data/priv_validator_state.json") ))
  echo "last_signed_seconds_ago=$age"
  [ "$age" -le "$MAX_BLOCK_AGE" ] || { echo "FAIL: no signature for ${age}s"; fail=1; }
fi

peers=$(ss -tn state established 2>/dev/null | awk '$4 ~ /:26656$/ {n++} END {print n+0}')
echo "established_peers=$peers"
[ "$peers" -ge 3 ] || { echo "FAIL: fewer than 3 peers"; fail=1; }

exit "$fail"
