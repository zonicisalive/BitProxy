#!/usr/bin/env bash
# Prints the sing-box-for-android commit released as app version $3 on branch $2 of the clone $1:
# its "Bump version" commit, the one the sing-box release tag pins. Commits after it can already
# need an unreleased sing-box.
# Exits 1 if the app never had that version (it sometimes skips a sing-box pre-release).
set -euo pipefail
R=$1 B=$2 V=$3
for c in $(git -C "$R" log "origin/$B" --format=%H -G'^VERSION_NAME=' -- version.properties); do
  if [ "$(git -C "$R" show "$c:version.properties" | sed -n 's/^VERSION_NAME=//p')" = "$V" ]; then
    echo "$c"
    exit 0
  fi
done
exit 1
