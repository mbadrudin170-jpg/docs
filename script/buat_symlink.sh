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
BACKUP=false
POSITIONAL=()
for arg in "$@"; do
  case "$arg" in
    --force|-f) FORCE=true ;;
    --backup|-b) BACKUP=true ;;
    --dry-run|-n) DRY_RUN=true ;;
    --help|-h)
      cat <<USAGE
Penggunaan: $0 [opsi] [target linkname ...]
  -f, --force     Timpa symlink/file yang sudah ada
  -b, --backup    Pindahkan file/folder yang ada ke .bak lalu buat symlink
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
    "docs/react_expo/eslint.config.js" "eslint.config.js"
    "docs/flutter/analysis_options.yaml" "analysis_options.yaml"
    "docs/skills/global" "docs/.agents/skills/global"
    "docs/skills/flutter" "docs/.agents/skills/flutter"
    "docs/skills/react_expo" "docs/.agents/skills/react_expo"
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

  # pastikan folder induk ada
  mkdir -p "$(dirname "$linkpath")"

  # jadikan target absolut bila relatif
  if [[ "$target" != /* ]]; then
    target="$PROJECT_DIR/$target"
  fi

  if [ "$DRY_RUN" = true ]; then
    if [ "$linkname" = ".bash_aliases" ] && { [ -e "$linkpath" ] || [ -L "$linkpath" ]; }; then
      echo "[dry-run] rm -f $linkpath"
    fi
    echo "[dry-run] ln -s $target $linkpath"
    continue
  fi

  # .bash_aliases di home selalu diganti agar mengarah ke konfigurasi proyek.
  if [ "$linkname" = ".bash_aliases" ] && { [ -e "$linkpath" ] || [ -L "$linkpath" ]; }; then
    rm -f -- "$linkpath" || { echo "Gagal hapus: $linkpath" >&2; continue; }
    echo "Dihapus: $linkpath"
  fi

  if [ -e "$linkpath" ] || [ -L "$linkpath" ]; then
    if [ -L "$linkpath" ]; then
      if [ "$FORCE" = true ] || [ "$BACKUP" = true ]; then
        rm -f -- "$linkpath" || { echo "Gagal hapus: $linkpath" >&2; continue; }
      else
        echo "Lewati (symlink sudah ada): $linkpath" >&2
        continue
      fi
    else
      if [ "$BACKUP" = true ]; then
        mv -- "$linkpath" "$linkpath.bak" && echo "Backup: $linkpath -> $linkpath.bak" || { echo "Gagal backup: $linkpath" >&2; continue; }
      elif [ "$FORCE" = true ]; then
        rm -rf -- "$linkpath" || { echo "Gagal hapus: $linkpath" >&2; continue; }
      else
        echo "Lewati (file/folder asli ada, gunakan --force atau --backup): $linkpath" >&2
        continue
      fi
    fi
  fi

  if ln -s "$target" "$linkpath"; then
    echo "Symlink dibuat: $linkpath -> $target"
  else
    echo "Gagal buat symlink: $linkpath" >&2
  fi
done
