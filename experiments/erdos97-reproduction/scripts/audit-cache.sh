#!/usr/bin/env bash
set -euo pipefail
f="${1:?usage: audit-cache.sh CACHE_LOG}"
[[ -f "$f" ]] || { echo 'FAIL: cache log missing'; exit 2; }

# Mathlib's cache CLI exits successfully when linked files are missing (404s are
# normal misses); it reports that condition in this warning. Do not mistake a
# successful process exit or a few downloaded files for a complete cache.
if grep -Eiq \
  'some files were not found in the cache|[0-9]+ download\(s\) failed|[0-9]+ decompression\(s\) failed|decompression.*failed' \
  "$f"; then
  echo 'FAIL: Mathlib cache reports missing files or failed transfers/decompression'
  exit 1
fi
echo 'PASS: cache command reported no missing files or transfer/decompression failures'
