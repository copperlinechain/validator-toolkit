#!/bin/sh
# Report configured peer limits for a running node.
set -eu
CONF="${1:-${NODE_HOME:-/root/.node}/config/config.toml}"
[ -r "$CONF" ] || { echo "unreadable: $CONF"; exit 66; }

awk -F' = ' '
  /^max_num_inbound_peers/  {inb=$2}
  /^max_num_outbound_peers/ {out=$2}
  END {printf "inbound=%s outbound=%s\n", inb, out}
' "$CONF"
