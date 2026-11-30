#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT_FILE="$ROOT_DIR/hasil_salin_folder.md"

# Isi beberapa folder/file di sini (satu per baris, tanpa tanda kutip):
mapfile -t FOLDER_PATHS <<'PATHS'
referensi_github/openspot-music-app/openspot-mobile/app

PATHS

# hapus baris kosong
tmp=()
for p in "${FOLDER_PATHS[@]}"; do
  [[ -z "${p// /}" ]] || tmp+=("$p")
done
FOLDER_PATHS=("${tmp[@]}")

if [ $# -gt 0 ]; then
  FOLDER_PATHS=("$@")
fi

lang_for() {
  case "${1##*.}" in
    dart) echo dart ;;
    ts|tsx) echo ts ;;
    js|jsx) echo js ;;
    json) echo json ;;
    yaml|yml) echo yaml ;;
    md) echo markdown ;;
    sh) echo bash ;;
    kt) echo kotlin ;;
    swift) echo swift ;;
    xml) echo xml ;;
    css) echo css ;;
    html) echo html ;;
    py) echo python ;;
    *) echo "" ;;
  esac
}

resolve_path() {
  local p="$1"
  if [[ "$p" != /* ]]; then
    p="$ROOT_DIR/$p"
  fi
  if [ -d "$p" ]; then
    (cd "$p" && pwd)
  elif [ -f "$p" ]; then
    local dir base
    dir="$(cd "$(dirname "$p")" && pwd)"
    base="$(basename "$p")"
    echo "$dir/$base"
  else
    echo "$p"
  fi
}

: > "$OUT_FILE"

for folder in "${FOLDER_PATHS[@]}"; do
  TARGET_PATH="$(resolve_path "$folder")"
  if [ -f "$TARGET_PATH" ]; then
    rel="${TARGET_PATH#$ROOT_DIR/}"
    lang="$(lang_for "$TARGET_PATH")"
    {
      echo ""
      echo "===== $rel ====="
      echo ""
      echo "\`\`\`$lang"
      cat "$TARGET_PATH"
      echo ""
      echo "\`\`\`"
      echo ""
    } >> "$OUT_FILE"
  elif [ -d "$TARGET_PATH" ]; then
    TARGET_DIR="$TARGET_PATH"
    while IFS= read -r -d '' file; do
      rel="${file#$TARGET_DIR/}"
      lang="$(lang_for "$file")"
      {
        echo ""
        echo "===== $folder/$rel ====="
        echo ""
        echo "\`\`\`$lang"
        cat "$file"
        echo ""
        echo "\`\`\`"
        echo ""
      } >> "$OUT_FILE"
    done < <(find "$TARGET_DIR" -type f -print0 | sort -z)
  else
    echo "Path tidak ditemukan: $folder" >&2
    exit 1
  fi
done

echo "Selesai. Output: $OUT_FILE"
