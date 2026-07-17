# validator-toolkit

Small, boring shell utilities we actually use during node operations.
Nothing here needs a daemon, a database or an internet connection.

| Script | Purpose |
|---|---|
| `bin/node-status.sh` | local health snapshot: disk, sync, peers, block age |
| `bin/peer-count.sh` | parse a config for inbound/outbound peer limits |
| `bin/rotate-logs.sh` | size-capped log rotation without losing tail |
| `bin/check-ports.sh` | verify expected listeners and firewall state |
| `bin/snapshot-prune.sh` | delete snapshots older than N days, keep last |

## Usage

```bash
./bin/node-status.sh
./bin/check-ports.sh 26656 26657 8545
```

Every script exits non-zero on a failed check so it composes with cron and
systemd timers.

## Notes

- Read config paths from `NODE_HOME` (default `/var/lib/node`).
- No `jq` dependency, no Python, just `sh`, `awk`, `ss`, `df`.
