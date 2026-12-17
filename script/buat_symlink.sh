#!/usr/bin/env bash
# ============================================================
# SCRIPT: buat_symlink.sh
# TANGGUNG JAWAB: Membuat symlink standar (root -> docs) dan/atau
#                 symlink kustom yang diberikan sebagai argumen.
#                 File/folder yang sudah ada pada path symlink selalu
#                 diganti symlink (tidak pernah dilewati), kecuali
#                 --backup memindahkannya ke .bak terlebih dahulu.
#                 Catatan: .clinerules dan .cline di root adalah
#                 symlink ke folder nyata di dalam docs yang diisi
#                 salinan oleh script/buat_clinerules.sh.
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
  -f, --force     Tetap diterima untuk kompatibilitas (file yang sudah ada kini ditimpa secara default)
  -b, --backup    Pindahkan file/folder yang ada ke .bak lalu buat symlink
  -n, --dry-run   Tampilkan tanpa membuat
  -F, --flutter   Hanya sertakan skill Flutter
  -E, --expo      Hanya sertakan skill Expo (React Native)
  -h, --help      Bantuan

File/folder yang sudah ada pada path symlink selalu diganti symlink (atau dipindah ke .bak dengan --backup), tidak pernah dilewati.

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
# Catatan: pasangan "docs/.clinerules" ".clinerules" dan
# "docs/.cline" ".cline" dibuat di sini sebagai symlink ke folder
# nyata di dalam docs yang diisi oleh script/buat_clinerules.sh.
if [ "${#POSITIONAL[@]}" -eq 0 ]; then
  POSITIONAL=(
    "docs/script/.bash_aliases" ".bash_aliases"
    "docs/.agents" ".agents"
    "docs/.cline" ".cline"
    "docs/.clinerules" ".clinerules"
    "docs/.kilo" ".kilo"
    "docs/.kilo2" ".kilo2"
    "docs/.prettierrc" ".prettierrc"
    "docs/.vscode" ".vscode"
    "docs/AGENTS.md" "AGENTS.md"
    "docs/MEMORI.md" "MEMORI.md"
    "docs/react_expo/eslint.config.js" "eslint.config.js"
  )

  # Tambahkan skill sesuai framework yang dipilih
  case "$FRAMEWORK" in
    flutter)
      POSITIONAL+=("../../skills/flutter" "docs/.agents/skills/flutter")
      POSITIONAL+=("../snippets/flutter.code-snippets" "docs/.vscode/flutter.code-snippets")
      ;;
    expo)
      POSITIONAL+=("../../skills/react_expo" "docs/.agents/skills/react_expo")
      POSITIONAL+=("../snippets/react-expo.code-snippets" "docs/.vscode/react-expo.code-snippets")
      ;;
    *)
      # Default: sertakan kedua skill
      POSITIONAL+=("../../skills/flutter" "docs/.agents/skills/flutter")
      POSITIONAL+=("../../skills/react_expo" "docs/.agents/skills/react_expo")
      POSITIONAL+=("../snippets/flutter.code-snippets" "docs/.vscode/flutter.code-snippets")
      POSITIONAL+=("../snippets/react-expo.code-snippets" "docs/.vscode/react-expo.code-snippets")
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

  # Biarkan target relatif agar symlink portabel lintas mesin.
  # Target relatif dibaca dari folder tempat tautan berada, bukan dari
  # $PROJECT_DIR; pasangan di atas sudah sesuai lokasi masing-masing tautan.

  if [ "$DRY_RUN" = true ]; then
    if [ "$BACKUP" = true ] && [ -e "$linkpath" ] && [ ! -L "$linkpath" ]; then
      echo "[dry-run] mv $linkpath $linkpath.bak"
    elif [ -e "$linkpath" ] || [ -L "$linkpath" ]; then
      echo "[dry-run] rm -rf $linkpath"
    fi
    echo "[dry-run] ln -s $target $linkpath"
    continue
  fi

  # .bash_aliases di home selalu diganti agar mengarah ke konfigurasi proyek.
  if [ "$linkname" = ".bash_aliases" ] && { [ -e "$linkpath" ] || [ -L "$linkpath" ]; }; then
    rm -f -- "$linkpath" || { echo "Gagal hapus: $linkpath" >&2; continue; }
    echo "Dihapus: $linkpath"
  fi

  if [ -L "$linkpath" ]; then
    # Symlink yang sudah ada dibuat ulang agar selalu mengarah ke target terbaru.
    rm -f -- "$linkpath" || { echo "Gagal hapus: $linkpath" >&2; continue; }
  elif [ -e "$linkpath" ]; then
    # File/folder asli yang sudah ada tidak dilewati: dipindah ke .bak bila
    # --backup dipilih, selain itu dihapus lalu diganti symlink.
    if [ "$BACKUP" = true ]; then
      mv -- "$linkpath" "$linkpath.bak" && echo "Backup: $linkpath -> $linkpath.bak" || { echo "Gagal backup: $linkpath" >&2; continue; }
    else
      rm -rf -- "$linkpath" || { echo "Gagal hapus: $linkpath" >&2; continue; }
      echo "Dihapus: $linkpath"
    fi
  fi

  if ln -s "$target" "$linkpath"; then
    echo "Symlink dibuat: $linkpath -> $target"
  else
    echo "Gagal buat symlink: $linkpath" >&2
  fi
done
