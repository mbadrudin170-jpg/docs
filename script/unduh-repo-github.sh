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

LINK_FILE="$PROJECT_DIR/link_repo_referensi.md"
TUJUAN=""

# ===== BACA DAFTAR REPO DARI FILE =====
# File berisi satu link per baris (abaikan baris kosong dan komentar #)
if [ ! -f "$LINK_FILE" ]; then
  echo "File daftar repo tidak ditemukan: $LINK_FILE" >&2
  exit 1
fi

REPO=()
while IFS= read -r line || [ -n "$line" ]; do
  # trim spasi
  line="${line#"${line%%[![:space:]]*}"}"
  line="${line%"${line##*[![:space:]]}"}"
  # abaikan kosong dan komentar
  [ -z "$line" ] && continue
  [[ "$line" =~ ^# ]] && continue
  REPO+=("$line")
done < "$LINK_FILE"
# =====================================================

# Hapus folder referensi_github lama lalu buat baru agar bersih
rm -rf "$OUTPUT_DIR"
mkdir -p "$OUTPUT_DIR"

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
  elif [[ "$ENTRY" == https://github.com/*/* ]]; then
    # Link plain repo GitHub: https://github.com/owner/repo -> owner/repo
    REPO_PATH="$(echo "$ENTRY" | sed -E 's#https?://github.com/([^/]+/[^/]+?)/?$#\1#')"
    ZIP_URL="https://github.com/$REPO_PATH/archive/refs/heads/main.zip"
    NAMA_REPO="${REPO_PATH##*/}"
  else
    echo "Format link tidak dikenali: '$ENTRY'. Gunakan link .git, link zip GitHub, atau link plain repo GitHub." >&2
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
  curl -fL --progress-bar -o "$ZIP_FILE" "$ZIP_URL" || true

  if [ ! -s "$ZIP_FILE" ]; then
    echo "Gagal mengunduh '$NAMA_REPO' (404 atau link salah): $ZIP_URL" >&2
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

# ============================================================
# Buat file struktur folder (mirip struktur_file_referensi.md)
# ============================================================
STRUKTUR_FILE="$OUTPUT_DIR/struktur_file_referensi.md"

generate_tree() {
  local dir="$1"
  local prefix="$2"
  local is_last="$3"
  local entry_name
  entry_name="$(basename "$dir")"

  # Path relatif dari OUTPUT_DIR untuk href
  local rel_path="./${dir#$OUTPUT_DIR/}"

  if [ "$is_last" = "1" ]; then
    echo "${prefix}└── <a href=\"$rel_path\">$entry_name</a>"
    local new_prefix="${prefix}    "
  else
    echo "${prefix}├── <a href=\"$rel_path\">$entry_name</a>"
    local new_prefix="${prefix}│   "
  fi

  # Daftar subfolder di dalam direktori ini, urut secara alfabetis
  local subdirs
  subdirs="$(find "$dir" -mindepth 1 -maxdepth 1 -type d | sort)"
  local count
  count="$(echo "$subdirs" | grep -c . || true)"
  if [ "$count" -eq 0 ]; then
    return 0
  fi
  local i=0
  while IFS= read -r subdir; do
    i=$((i + 1))
    if [ "$i" -eq "$count" ]; then
      generate_tree "$subdir" "$new_prefix" "1"
    else
      generate_tree "$subdir" "$new_prefix" "0"
    fi
  done <<< "$subdirs"
}

{
  # Kumpulkan semua folder level 1 di OUTPUT_DIR, urut alfabetis
  top_levels="$(find "$OUTPUT_DIR" -mindepth 1 -maxdepth 1 -type d | sort)"
  total="$(echo "$top_levels" | grep -c . || true)"
  idx=0
  while IFS= read -r top; do
    idx=$((idx + 1))
    nama_top="$(basename "$top")"

    echo "## Struktur: $nama_top"
    echo ""
    echo "<pre>"
    echo "."

    # Generate tree untuk folder ini (root tidak perlu link, hanya subfolder)
    subdirs="$(find "$top" -mindepth 1 -maxdepth 1 -type d | sort)"
    sub_count="$(echo "$subdirs" | grep -c . || true)"
    s_idx=0
    while IFS= read -r subdir; do
      s_idx=$((s_idx + 1))
      if [ "$s_idx" -eq "$sub_count" ]; then
        generate_tree "$subdir" "" "1"
      else
        generate_tree "$subdir" "" "0"
      fi
    done <<< "$subdirs"

    echo "</pre>"
    echo ""

    if [ "$idx" -lt "$total" ]; then
      echo "---"
      echo ""
    fi
  done <<< "$top_levels"
} > "$STRUKTUR_FILE"

echo "Struktur folder dibuat di $STRUKTUR_FILE"
