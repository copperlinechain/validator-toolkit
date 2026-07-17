#!/bin/sh
# Remove snapshot files older than N days, always keeping the newest.
set -eu
DIR="${1:?usage: $0 /snapshot/dir [days]}"
DAYS="${2:-7}"

ls -1t "$DIR"/*.tar* 2>/dev/null | tail -n +2 | while read -r f; do
  if [ -n "$(find "$f" -mtime "+$DAYS" 2>/dev/null)" ]; then
    echo "removing $f"
    rm -f "$f"
  fi
done
