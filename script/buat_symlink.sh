#!/usr/bin/env bash
# ============================================================
# SCRIPT: buat_symlink.sh
# TANGGUNG JAWAB: Membuat symlink standar (root -> docs) dan/atau
#                 symlink kustom yang diberikan sebagai argumen.
# ============================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
HOME_DIR="${HOME:-/home/$USER}"

FORCE=false
DRY_RUN=false
POSITIONAL=()
for arg in "$@"; do
  case "$arg" in
    --force|-f) FORCE=true ;;
    --dry-run|-n) DRY_RUN=true ;;
    --help|-h)
      cat <<USAGE
Penggunaan: $0 [opsi] [target linkname ...]
  -f, --force     Timpa symlink/file yang sudah ada
  -n, --dry-run   Tampilkan tanpa membuat
  -h, --help      Bantuan

Tanpa argumen: buat symlink standar root -> docs.
Dengan argumen: pasangan "target linkname" (path relatif/absolut).
USAGE
      exit 0
      ;;
    *) POSITIONAL+=("$arg") ;;
  esac
done

cd "$PROJECT_DIR"

# Symlink standar bila tidak ada argumen kustom
if [ "${#POSITIONAL[@]}" -eq 0 ]; then
  POSITIONAL=(
    "docs/script/.bash_aliases" ".bash_aliases"
    "docs/.agents" ".agents"
    "docs/.kilo" ".kilo"
    "docs/.prettierrc" ".prettierrc"
    "docs/.vscode" ".vscode"
    "docs/AGENTS.md" "AGENTS.md"
    "docs/MEMORI.md" "MEMORI.md"
    "docs/eslint.config.js" "eslint.config.js"
  )
fi

# Proses berpasangan
i=0
while [ $i -lt "${#POSITIONAL[@]}" ]; do
  target="${POSITIONAL[$i]}"
  linkname="${POSITIONAL[$((i+1))]}"
  i=$((i+2))

  # Target/home khusus untuk .bash_aliases
  if [ "$linkname" = ".bash_aliases" ]; then
    linkpath="$HOME_DIR/$linkname"
    target="$PROJECT_DIR/$target"
  else
    linkpath="$PROJECT_DIR/$linkname"
  fi

  if [ "$DRY_RUN" = true ]; then
    echo "[dry-run] ln -s $target $linkpath"
    continue
  fi

  if [ -e "$linkpath" ] || [ -L "$linkpath" ]; then
    if [ "$FORCE" = true ]; then
      rm -rf -- "$linkpath"
    else
      echo "Lewati (sudah ada): $linkpath" >&2
      continue
    fi
  fi

  ln -s "$target" "$linkpath" && echo "Symlink dibuat: $linkpath -> $target"
done
