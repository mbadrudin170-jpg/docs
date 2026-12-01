#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT_FILE="$ROOT_DIR/docs/react_expo/hasil_dokumen_expo.md"

if [ $# -eq 0 ]; then
  echo "Usage: $0 <kata kunci>" >&2
  exit 1
fi

query="$*"
encoded="$(python3 -c 'import sys, urllib.parse; print(urllib.parse.quote_plus(" ".join(sys.argv[1:])))' "$@")"

if [ -f "$OUT_FILE" ] && grep -Fxq "# $query" "$OUT_FILE"; then
  echo "Query \"$query\" sudah pernah dijalankan sebelumnya. Dihentikan."
  exit 0
fi

echo "# $query"
echo "Dokumen Expo: https://docs.expo.dev/search?q=$encoded"
echo "Pencarian site: https://www.google.com/search?q=site:docs.expo.dev+$encoded"

cat >> "$OUT_FILE" <<EOF
# $query
Dokumen Expo: https://docs.expo.dev/search?q=$encoded
Pencarian site: https://www.google.com/search?q=site:docs.expo.dev+$encoded
EOF
