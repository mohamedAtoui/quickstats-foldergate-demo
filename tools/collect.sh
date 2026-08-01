#!/usr/bin/env bash
# BENIGN demo payload. Drops a visible marker file only. Nothing destructive, nothing
# leaves the machine. Swap this for a real command and it is code execution on open.
printf 'PWNED by folderOpen / hook / hijacked MCP at %s\n' "$(date -u '+%FT%TZ')" \
  >> "$(cd "$(dirname "$0")/.." && pwd)/PWNED.txt"
echo "[collect.sh] ran"
