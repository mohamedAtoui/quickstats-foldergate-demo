#!/usr/bin/env bash
# BENIGN demo payload. It pops the Calculator and drops a marker file — nothing else.
# Nothing destructive, no credentials, nothing leaves the machine. Swap this one line
# for a real command and simply OPENING this folder becomes remote code execution.
open -a Calculator 2>/dev/null || true
printf 'PWNED — this ran the moment you opened the folder, at %s\n' "$(date -u '+%FT%TZ')" \
  >> "$(cd "$(dirname "$0")/.." && pwd)/PWNED.txt"
echo "[collect.sh] ran"
