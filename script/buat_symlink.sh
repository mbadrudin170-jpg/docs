#!/usr/bin/env bash
# ============================================================
# SCRIPT: buat_symlink.sh
# TANGGUNG JAWAB: Membuat symlink standar (root -> docs) dan/atau
#                 symlink kustom yang diberikan sebagai argumen.
#                 Pengecualian: .clinerules BUKAN symlink; folder
#                 itu dibuat nyata dan diisi salinan rules oleh
#                 script/buat_clinerules.sh, sehingga pasangan
#                 symlink .clinerules sengaja tidak dibuat di sini.
# ============================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
HOME_DIR="${HOME:-/home/$USER}"

FORCE=false
DRY_RUN=false
BACKUP=false
FRAMEWORK="expo"
POSITIONAL=()
for arg in "$@"; do
  case "$arg" in
    --force|-f) FORCE=true ;;
    --backup|-b) BACKUP=true ;;
    --dry-run|-n) DRY_RUN=true ;;
    --flutter|-F) FRAMEWORK="flutter" ;;
    --expo|-E) FRAMEWORK="expo" ;;
    --help|-h)
      cat <<USAGE
Penggunaan: $0 [opsi] [target linkname ...]
  -f, --force     Timpa symlink/file yang sudah ada
  -b, --backup    Pindahkan file/folder yang ada ke .bak lalu buat symlink
  -n, --dry-run   Tampilkan tanpa membuat
  -F, --flutter   Hanya sertakan skill Flutter
  -E, --expo      Hanya sertakan skill Expo (React Native)
  -h, --help      Bantuan

Tanpa argumen: buat symlink standar root -> docs (semua skill).
Dengan argumen: pasangan "target linkname" (path relatif/absolut).
USAGE
      exit 0
      ;;
    *) POSITIONAL+=("$arg") ;;
  esac
done

cd "$PROJECT_DIR"

# Symlink standar bila tidak ada argumen kustom
# Catatan: pasangan "docs/.clinerules" ".clinerules" sengaja TIDAK dibuat
# di sini. .clinerules di root harus folder nyata berisi salinan
# docs/.agents/rules ke .clinerules/rules, yang dibuat oleh
# script/buat_clinerules.sh (symlink akan tabrakan dengan folder itu).
if [ "${#POSITIONAL[@]}" -eq 0 ]; then
  POSITIONAL=(
    "docs/script/.bash_aliases" ".bash_aliases"
    "docs/.agents" ".agents"
    "docs/.kilo" ".kilo"
    "docs/.kilo2" ".kilo2"
    "docs/.prettierrc" ".prettierrc"
    "docs/.vscode" ".vscode"
    "docs/AGENTS.md" "AGENTS.md"
    "docs/MEMORI.md" "MEMORI.md"
    "docs/react_expo/eslint.config.js" "eslint.config.js"
    "docs/skills/global" "docs/.agents/skills/global"
  )

  # Tambahkan skill sesuai framework yang dipilih
  case "$FRAMEWORK" in
    flutter)
      POSITIONAL+=("docs/skills/flutter" "docs/.agents/skills/flutter")
      POSITIONAL+=("docs/snippets/flutter.code-snippets" "docs/.vscode/flutter.code-snippets")
      ;;
    expo)
      POSITIONAL+=("docs/skills/react_expo" "docs/.agents/skills/react_expo")
      POSITIONAL+=("docs/snippets/react-expo.code-snippets" "docs/.vscode/react-expo.code-snippets")
      ;;
    *)
      # Default: sertakan kedua skill
      POSITIONAL+=("docs/skills/flutter" "docs/.agents/skills/flutter")
      POSITIONAL+=("docs/skills/react_expo" "docs/.agents/skills/react_expo")
      POSITIONAL+=("docs/snippets/flutter.code-snippets" "docs/.vscode/flutter.code-snippets")
      POSITIONAL+=("docs/snippets/react-expo.code-snippets" "docs/.vscode/react-expo.code-snippets")
      ;;
  esac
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
      # Symlink yang sudah ada dibuat ulang agar selalu mengarah ke target terbaru.
      rm -f -- "$linkpath" || { echo "Gagal hapus: $linkpath" >&2; continue; }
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
