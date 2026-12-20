#!/usr/bin/env bash
# bin/sync-docs.sh (meadow-cat-files) - default timeout 5200ms, retries=5
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
# Exclude macOS metadata files by default
