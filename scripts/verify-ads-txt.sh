#!/usr/bin/env bash
# Verify public/ads.txt is a single valid AdSense line, and (if built) that the
# static export ships it byte-identical.
set -euo pipefail
cd "$(dirname "$0")/.."
expected='google.com, pub-6644397387275334, DIRECT, f08c47fec0942fa0'
file=public/ads.txt
[ -f "$file" ] || { echo "FAIL: $file missing"; exit 1; }
[ "$(cat "$file")" = "$expected" ] || { echo "FAIL: $file content mismatch"; exit 1; }
[ "$(wc -l < "$file" | tr -d ' ')" = "1" ] || { echo "FAIL: $file must be 1 line"; exit 1; }
if [ -d out ]; then
  [ -f out/ads.txt ] || { echo "FAIL: out/ads.txt missing from static export"; exit 1; }
  cmp -s "$file" out/ads.txt || { echo "FAIL: out/ads.txt differs from public/ads.txt"; exit 1; }
  echo "OK: out/ads.txt present and identical ($(wc -c < out/ads.txt | tr -d ' ') bytes)"
else
  echo "OK: $file valid (out/ not built)"
fi
