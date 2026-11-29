#!/usr/bin/env bash
set -euo pipefail

if [ $# -eq 0 ]; then
  echo "Usage: $0 <kata kunci>" >&2
  exit 1
fi

query="$*"
encoded="$(python3 -c 'import sys, urllib.parse; print(urllib.parse.quote_plus(" ".join(sys.argv[1:])))' "$@")"

echo "# $query"
echo "Dokumen Expo: https://docs.expo.dev/search?q=$encoded"
echo "Pencarian site: https://www.google.com/search?q=site:docs.expo.dev+$encoded"
