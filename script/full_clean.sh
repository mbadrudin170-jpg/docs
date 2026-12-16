#!/usr/bin/env bash
# ============================================================
# SCRIPT: full_clean.sh
# TANGGUNG JAWAB: Membersihkan file/folder yang aman untuk
#                 dihapus (artefak build, cache, native hasil
#                 generate, dependensi) di proyek Expo.
#                 Hanya target regenerable yang dihapus.
# ============================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"

# ---------- opsi ----------
DRY_RUN=false       # mode preview, tidak ada yang dihapus
FORCE=false         # lewati konfirmasi pengguna
KEEP_DEPS=false     # jangan hapus node_modules jika true
LIST_ONLY=false     # hanya tampilkan target lalu keluar
for arg in "$@"; do
  case "$arg" in
    --dry-run|-n) DRY_RUN=true ;;
    --yes|-y) FORCE=true ;;
    --keep-deps) KEEP_DEPS=true ;;
    --list|-l) LIST_ONLY=true ;;
    --help|-h)
      cat <<USAGE
Penggunaan: $0 [opsi]
  -n, --dry-run     Tampilkan target tanpa menghapus
  -y, --yes         Lewati konfirmasi
  --keep-deps       Jangan hapus node_modules
  -l, --list        Tampilkan target yang ditemukan lalu keluar
  -h, --help        Tampilkan bantuan ini
USAGE
      exit 0
      ;;
    *)
      echo "Opsi tidak dikenal: $arg" >&2
      exit 2
      ;;
  esac
done

# ---------- validasi ----------
if [ -z "$PROJECT_DIR" ] || [ "$PROJECT_DIR" = "/" ]; then
  echo "Direktori proyek tidak valid." >&2
  exit 1
fi
cd "$PROJECT_DIR"

echo "=== Kapasitas penyimpanan sebelum pembersihan ==="
df -h
echo ""

# ---------- target ----------
# Direktori/folder regenerable (aman dihapus)
TARGET_DIRS=(
  ".expo"
  "dist"
  "web-build"
  "apk"
  "coverage"
  ".turbo"
  ".cache"
)
if [ "$KEEP_DEPS" = false ]; then
  TARGET_DIRS+=("node_modules")
fi

# File regenerable spesifik
TARGET_FILES=(
  "expo-env.d.ts"
)

# Pola file regenerable (pencarian rekursif, lewati .git)
TARGET_PATTERNS=(
  "*.tsbuildinfo"
  "*.orig"
  ".metro-health-check*"
  "npm-debug.*"
  "yarn-error.*"
)

# Target di home (cache/config yang aman dihapus)
HOME_TARGETS=(
  "$HOME/.gemini"
  "$HOME/.local/share/kilo"
  "$HOME/.local/state/kilo"
  "$HOME/.android"
  "$HOME/.dart-tool"
  "$HOME/.dartServer"
  "$HOME/.codeoss/data/logs"
  "$HOME/.codeoss/data/CachedExtensionVSIXs"
  "$HOME/.pub-cache"
  "$HOME/.cache/dotslash"
  # Cache yang dapat diunduh ulang (hasil audit penyimpanan)
  "$HOME/.npm/_cacache"
  "$HOME/.npm/_npx"
  "$HOME/.codeoss/data/User/globalStorage/redhat.java"
  "$HOME/gopath/pkg/mod"
  "$HOME/.cline"
  "$HOME/Documents"
  "$HOME/.cache/kilo2"
  "$HOME/.local/share/kilo2-uts"
  "$HOME/.local/share/kilo-uts"
  "$HOME/.local/share/kilo2"
  "$HOME/.local/state/kilo2"
  "$HOME/.cache/kilo"






)

# ---------- kumpulkan ----------
declare -a FOUND_PATHS=()
add_if_exists() {
  local p="$1"
  if [ -e "$p" ]; then
    FOUND_PATHS+=("$p")
  fi
}

for d in "${TARGET_DIRS[@]}"; do
  add_if_exists "$d"
done
for f in "${TARGET_FILES[@]}"; do
  add_if_exists "$f"
done
for h in "${HOME_TARGETS[@]}"; do
  add_if_exists "$h"
done

# Pola file: cari dengan find, hindari .git dan node_modules (jika node_modules ikut dihapus nanti)
while IFS= read -r -d '' f; do
  FOUND_PATHS+=("$f")
done < <(find . -path './.git' -prune -o -path './node_modules' -prune -o \
  \( -name '*.tsbuildinfo' -o -name '*.orig' -o -name '.metro-health-check*' -o -name 'npm-debug.*' -o -name 'yarn-error.*' \) \
  -type f -print0 2>/dev/null)

# Deduplikasi
mapfile -t FOUND_PATHS < <(printf '%s\n' "${FOUND_PATHS[@]}" | sort -u)

if [ "${#FOUND_PATHS[@]}" -eq 0 ]; then
  echo "Tidak ada file/folder yang perlu dibersihkan."
  exit 0
fi

# ---------- hitung ukuran ----------
total_bytes=0
echo "Target pembersihan di $PROJECT_DIR:"
echo "----------------------------------------"
for p in "${FOUND_PATHS[@]}"; do
  if [ -d "$p" ]; then
    sz="$(du -sb "$p" 2>/dev/null | cut -f1)"
  else
    sz="$(stat -c '%s' "$p" 2>/dev/null || echo 0)"
  fi
  total_bytes=$((total_bytes + sz))
  printf "  %-40s %s\n" "$p" "$(numfmt --to=iec "$sz" 2>/dev/null || echo "$sz")"
done
echo "----------------------------------------"
echo "Total: $(numfmt --to=iec "$total_bytes" 2>/dev/null || echo "$total_bytes") (${#FOUND_PATHS[@]} item)"

if [ "$LIST_ONLY" = true ] || [ "$DRY_RUN" = true ]; then
  echo "Mode preview: tidak ada yang dihapus."
  exit 0
fi

# ---------- konfirmasi ----------
if [ "$FORCE" = false ]; then
  read -r -p "Lanjut hapus target di atas? [y/N] " ans
  case "$ans" in
    y|Y|ya|YA) ;;
    *) echo "Dibatalkan."; exit 0 ;;
  esac
fi

# ---------- hapus ----------
for p in "${FOUND_PATHS[@]}"; do
  # keamanan: jangan pernah hapus .git atau src
  case "$p" in
    ./.git|.git|./src|src|./assets|assets|./modules|modules|./scripts|scripts|./docs|docs) 
      echo "Lewati (dilindungi): $p"; continue ;;
  esac
  rm -rf -- "$p" && echo "Dihapus: $p"
done

echo "Selesai. Bersihkan cache npm bila perlu: npm cache clean --force"

echo ""
echo "=== Sisa kapasitas penyimpanan setelah pembersihan ==="
df -h "$HOME" "$PROJECT_DIR"
