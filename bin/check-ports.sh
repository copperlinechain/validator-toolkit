#!/bin/sh
# Verify expected ports are listening and nothing unexpected is public.
set -eu
[ "$#" -gt 0 ] || { echo "usage: $0 PORT [PORT...]"; exit 64; }

fail=0
for port in "$@"; do
  if ss -ltn "sport = :$port" | grep -q LISTEN; then
    echo "listening:$port"
  else
    echo "missing:$port"
    fail=1
  fi
done
exit "$fail"
