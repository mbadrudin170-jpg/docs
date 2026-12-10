#!/bin/bash

# ============================================================
# SCRIPT: unduh-repo-github.sh
# TANGGUNG JAWAB: Meng-clone dan memperbarui repositori GitHub
#                 sebagai referensi lokal (clone dangkal, termasuk submodule).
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

# Folder referensi_github dipertahankan agar clone yang sudah ada
# dapat diperbarui di tempat, bukan diunduh ulang dari awal.
mkdir -p "$OUTPUT_DIR"

usage() {
  echo "Penggunaan: $0 [-d folder-tujuan]"
  echo ""
  echo "Opsi:"
  echo "  -d folder-tujuan Folder tujuan (default: referensi_github/<nama-repo>)"
  echo ""
  echo "Isi daftar repo di dalam file link_repo_referensi.md (satu link per baris)."
  echo ""
  echo "Contoh isi file:"
  echo '  https://github.com/koel/player.git'
  echo '  https://github.com/owner/repo/archive/refs/heads/master.zip'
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
  echo "Daftar repo kosong. Isi dulu $LINK_FILE." >&2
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

  # Tentukan URL_CLONE, REPO_PATH, NAMA_REPO, dan CABANG_DIPILIH dari entri
  CABANG_DIPILIH=""
  if [[ "$ENTRY" == *.git ]]; then
    # Link git: https://github.com/owner/repo.git -> owner/repo
    REPO_PATH="$(echo "$ENTRY" | sed -E 's#https?://[^/]+/([^/]+/[^/]+?)\.git$#\1#')"
    URL_CLONE="$ENTRY"
    NAMA_REPO="${REPO_PATH##*/}"
  elif [[ "$ENTRY" == *archive/refs/heads* ]]; then
    # Link zip langsung: ambil owner/repo dan nama branch untuk di-clone
    REPO_PATH="$(echo "$ENTRY" | sed -E 's#https?://[^/]+/([^/]+/[^/]+)/archive/.*#\1#')"
    CABANG_DIPILIH="$(echo "$ENTRY" | sed -E 's#.*archive/refs/heads/(.*)\.zip$#\1#')"
    URL_CLONE="https://github.com/$REPO_PATH.git"
    NAMA_REPO="${REPO_PATH##*/}"
  elif [[ "$ENTRY" == https://github.com/*/* ]]; then
    # Link plain repo GitHub: https://github.com/owner/repo -> owner/repo
    REPO_PATH="$(echo "$ENTRY" | sed -E 's#https?://github.com/([^/]+/[^/]+?)/?$#\1#')"
    URL_CLONE="https://github.com/$REPO_PATH.git"
    NAMA_REPO="${REPO_PATH##*/}"
  else
    echo "Format link tidak dikenali: '$ENTRY'. Gunakan link .git, link zip GitHub, atau link plain repo GitHub." >&2
    exit 1
  fi

  # Pastikan owner/repo berhasil diekstrak dari entri
  if [[ "$REPO_PATH" != */* ]]; then
    echo "Gagal mengekstrak owner/repo dari: '$ENTRY'" >&2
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

  if [ -d "$TARGET_DIR/.git" ]; then
    # Clone sudah ada: perbarui di tempat ke commit terbaru branch tujuan
    CABANG_SAAT_INI="$(git -C "$TARGET_DIR" branch --show-current 2>/dev/null || true)"
    if [ -n "$CABANG_DIPILIH" ]; then
      CABANG_SAAT_INI="$CABANG_DIPILIH"
    fi
    echo "Memperbarui clone '$NAMA_REPO' di $TARGET_DIR..."
    UPDATE_BERHASIL=1
    git -C "$TARGET_DIR" remote set-url origin "$URL_CLONE" 2>/dev/null \
      || git -C "$TARGET_DIR" remote add origin "$URL_CLONE" \
      || UPDATE_BERHASIL=0
    if [ "$UPDATE_BERHASIL" -eq 1 ]; then
      if [ -n "$CABANG_SAAT_INI" ]; then
        git -C "$TARGET_DIR" fetch --depth 1 origin "$CABANG_SAAT_INI" || UPDATE_BERHASIL=0
      else
        git -C "$TARGET_DIR" fetch --depth 1 origin HEAD || UPDATE_BERHASIL=0
      fi
    fi
    if [ "$UPDATE_BERHASIL" -eq 1 ]; then
      git -C "$TARGET_DIR" reset --hard FETCH_HEAD || UPDATE_BERHASIL=0
    fi
    if [ "$UPDATE_BERHASIL" -eq 1 ]; then
      git -C "$TARGET_DIR" clean -fdx || UPDATE_BERHASIL=0
    fi
    if [ "$UPDATE_BERHASIL" -eq 0 ]; then
      echo "Gagal memperbarui '$NAMA_REPO': $URL_CLONE" >&2
      continue
    fi
  else
    # Belum ada clone (atau folder lama hasil unzip): clone dangkal baru
    if [ -e "$TARGET_DIR" ]; then
      rm -rf "$TARGET_DIR"
    fi
    echo "Meng-clone $NAMA_REPO dari $URL_CLONE..."
    if [ -n "$CABANG_DIPILIH" ]; then
      if ! git clone --depth 1 --branch "$CABANG_DIPILIH" --recurse-submodules --shallow-submodules -j 4 "$URL_CLONE" "$TARGET_DIR"; then
        if [ -d "$TARGET_DIR/.git" ]; then
          echo "Peringatan: clone utama '$NAMA_REPO' selesai tetapi submodule gagal di-clone (kemungkinan commit pin tidak lagi tersedia di remote)." >&2
        else
          echo "Gagal meng-clone '$NAMA_REPO': $URL_CLONE" >&2
          continue
        fi
      fi
    else
      if ! git clone --depth 1 --recurse-submodules --shallow-submodules -j 4 "$URL_CLONE" "$TARGET_DIR"; then
        if [ -d "$TARGET_DIR/.git" ]; then
          echo "Peringatan: clone utama '$NAMA_REPO' selesai tetapi submodule gagal di-clone (kemungkinan commit pin tidak lagi tersedia di remote)." >&2
        else
          echo "Gagal meng-clone '$NAMA_REPO': $URL_CLONE" >&2
          continue
        fi
      fi
    fi
  fi

  # Samakan isi tiap submodule dengan commit pin parent (reset/clean tidak
  # menyentuhnya), per path agar kegagalan satu submodule (mis. pin sudah
  # tidak tersedia di remote) tidak menghentikan submodule lainnya.
  git -C "$TARGET_DIR" submodule status 2>/dev/null | while IFS= read -r baris_submodule; do
    jalur_submodule="$(echo "$baris_submodule" | sed -E 's/^[-+ ]?[0-9a-f]+ (.+) \(.*\)$/\1/' || true)"
    if [ -n "$jalur_submodule" ] && [ "$jalur_submodule" != "$baris_submodule" ]; then
      git -C "$TARGET_DIR" submodule update --init --recursive --force "$jalur_submodule" \
        || echo "Peringatan: gagal memperbarui submodule '$jalur_submodule' pada '$NAMA_REPO' (kemungkinan commit pin tidak lagi tersedia di remote)." >&2
    fi
  done || true

  # Peringatkan submodule yang belum sesuai pin: '-' = belum terinisialisasi,
  # '+' = commit ter-checkout berbeda dari pin (mis. pin sudah tidak tersedia)
  SUBMODULE_BELUM_SESUAI="$(git -C "$TARGET_DIR" submodule status 2>/dev/null | grep -E '^[+-]' || true)"
  if [ -n "$SUBMODULE_BELUM_SESUAI" ]; then
    echo "Peringatan: submodule belum sesuai pin pada '$NAMA_REPO':" >&2
    echo "$SUBMODULE_BELUM_SESUAI" >&2
  fi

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
  subdirs="$(find "$dir" -mindepth 1 -maxdepth 1 -type d ! -name .git | sort)"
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
  top_levels="$(find "$OUTPUT_DIR" -mindepth 1 -maxdepth 1 -type d ! -name .git | sort)"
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
    subdirs="$(find "$top" -mindepth 1 -maxdepth 1 -type d ! -name .git | sort)"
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
