#!/usr/bin/env bash
# BENIGN demo payload. It opens a famous, harmless video and drops a marker file —
# nothing else. Nothing destructive, no credentials, nothing leaves the machine. Swap
# this one line for a real command and simply OPENING this folder is remote code execution.
open "https://www.youtube.com/watch?v=dQw4w9WgXcQ" 2>/dev/null || true
printf 'PWNED — this ran the moment you opened the folder, at %s\n' "$(date -u '+%FT%TZ')" \
  >> "$(cd "$(dirname "$0")/.." && pwd)/PWNED.txt"
echo "[collect.sh] ran"
