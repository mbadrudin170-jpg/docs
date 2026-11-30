#!/bin/bash

# ============================================================
# SCRIPT: unduh-repo-github.sh
# TANGGUNG JAWAB: Mengunduh dan mengekstrak repositori GitHub
#                 sebagai file zip.
# ============================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
OUTPUT_DIR="$PROJECT_DIR/referensi_github"

TUJUAN=""

# ===== ISI DAFTAR REPO DI SINI (hanya link saja) =====
# Bisa berupa link git (.git) atau link zip langsung
REPO=(
  # "https://github.com/koel/player.git",
  # "https://github.com/pemilik/repo/archive/refs/heads/dev.zip",
)
# =====================================================

usage() {
  echo "Penggunaan: $0 [-d folder-tujuan]"
  echo ""
  echo "Opsi:"
  echo "  -d folder-tujuan Folder tujuan (default: referensi_github/<nama-repo>)"
  echo ""
  echo "Isi daftar repo di dalam variabel REPO pada baris awal script ini (hanya link)."
  echo ""
  echo "Contoh isi REPO:"
  echo '  REPO=("https://github.com/koel/player.git" "https://github.com/a/b/archive/refs/heads/main.zip")'
  exit 1
}

while getopts "d:" opt; do
  case "$opt" in
    d) TUJUAN="$OPTARG" ;;
    *) usage ;;
  esac
done
shift $((OPTIND - 1))

if [ "${#REPO[@]}" -eq 0 ]; then
  echo "Variabel REPO kosong. Isi dulu daftar repo di dalam script." >&2
  usage
fi

# Pelacakan folder tujuan agar tidak ada yang sama (hindari timpa)
declare -A TARGET_SEEN

for ENTRY in "${REPO[@]}"; do
  # Validasi harus berupa link
  if [[ ! "$ENTRY" =~ ^https?:// ]]; then
    echo "Format tidak valid: '$ENTRY'. Harus berupa link (http/https)." >&2
    exit 1
  fi

  # Tentukan ZIP_URL dan NAMA_REPO dari entri
  if [[ "$ENTRY" == *.git ]]; then
    # Link git: https://github.com/owner/repo.git -> owner/repo
    REPO_PATH="$(echo "$ENTRY" | sed -E 's#https?://[^/]+/([^/]+/[^/]+?)\.git$#\1#')"
    ZIP_URL="https://github.com/$REPO_PATH/archive/refs/heads/main.zip"
    NAMA_REPO="${REPO_PATH##*/}"
  elif [[ "$ENTRY" == *archive/refs/heads* ]]; then
    # Link zip langsung
    ZIP_URL="$ENTRY"
    NAMA_REPO="$(echo "$ENTRY" | sed -E 's#https?://[^/]+/([^/]+)/[^/]+.*#\1#')"
  else
    echo "Format link tidak dikenali: '$ENTRY'. Gunakan link .git atau link zip GitHub." >&2
    exit 1
  fi

  # Tentukan folder tujuan
  if [ -n "$TUJUAN" ]; then
    TARGET_DIR="$PROJECT_DIR/$TUJUAN"
  else
    TARGET_DIR="$OUTPUT_DIR/$NAMA_REPO"
  fi

  # Deteksi nama folder yang sama, tambahkan _1, _2, ... agar tidak timpa
  SUFFIX=0
  ORIG_TARGET="$TARGET_DIR"
  while [ -n "${TARGET_SEEN[$TARGET_DIR]:-}" ]; do
    SUFFIX=$((SUFFIX + 1))
    TARGET_DIR="${ORIG_TARGET}_${SUFFIX}"
  done
  TARGET_SEEN[$TARGET_DIR]=1

  ZIP_FILE="/tmp/${NAMA_REPO//\//_}-main.zip"

  echo "Mengunduh $NAMA_REPO dari $ZIP_URL..."
  curl -fL --progress-bar -o "$ZIP_FILE" "$ZIP_URL"

  if [ ! -s "$ZIP_FILE" ]; then
    echo "Gagal mengunduh '$NAMA_REPO'. Periksa link atau nama repo dan cabang." >&2
    rm -f "$ZIP_FILE"
    continue
  fi

  echo "Mengekstrak '$NAMA_REPO' ke $TARGET_DIR..."
  rm -rf "$TARGET_DIR"
  mkdir -p "$TARGET_DIR"
  unzip -q "$ZIP_FILE" -d "$TARGET_DIR"

  # Zipball dari GitHub menghasilkan satu folder root (nama-repo-cabang), pindahkan isinya ke tujuan
  EXTRACTED_DIR="$(find "$TARGET_DIR" -mindepth 1 -maxdepth 1 -type d | head -n1)"
  if [ -n "$EXTRACTED_DIR" ]; then
    mv "$EXTRACTED_DIR"/* "$TARGET_DIR"/
    rmdir "$EXTRACTED_DIR" 2>/dev/null || true
  fi

  rm -f "$ZIP_FILE"

  echo "Selesai '$NAMA_REPO'. Tersimpan di $TARGET_DIR/"
  echo ""
done

echo "Semua selesai."
