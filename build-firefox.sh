#!/bin/sh
# Builds usage-pacer-firefox.zip (manifest.firefox.json becomes manifest.json).
# Pass --xpi to write usage-pacer-firefox.xpi instead (same contents, unsigned).
set -e
ext=zip
case "${1:-}" in
  "") ;;
  --xpi) ext=xpi ;;
  *) echo "Usage: $0 [--xpi]" >&2; exit 2 ;;
esac
cd "$(dirname "$0")"
out="usage-pacer-firefox.$ext"
tmp=$(mktemp -d)
cp pace.js hook.js content.js styles.css "$tmp/"
cp manifest.firefox.json "$tmp/manifest.json"
rm -f "$out"
(cd "$tmp" && zip -qr - .) > "$out"
rm -rf "$tmp"
echo "Built $out"
