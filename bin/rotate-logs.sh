#!/bin/sh
# Copy-truncate rotation that keeps the last N bytes of the active log.
set -eu
LOG="${1:?usage: $0 /path/to/log}"
KEEP="${2:-1048576}"
DIR=$(dirname "$LOG")

tail -c "$KEEP" "$LOG" > "$DIR/.rotate.tmp"
: > "$LOG"
cat "$DIR/.rotate.tmp" >> "$LOG"
rm -f "$DIR/.rotate.tmp"
echo "rotated $LOG keeping ${KEEP}B"
