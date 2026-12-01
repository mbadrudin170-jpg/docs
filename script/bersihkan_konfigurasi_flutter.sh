#!/usr/bin/env bash
# ============================================================
# SCRIPT: bersihkan_konfigurasi_flutter.sh
# TANGGUNG JAWAB: Membuang konfigurasi/cache Flutter & Dart
#                 yang ada di HOME, agar lingkungan bersih.
# ============================================================

set -euo pipefail

DRY_RUN=false
FORCE=false
LIST_ONLY=false
for arg in "$@"; do
  case "$arg" in
    --dry-run|-n) DRY_RUN=true ;;
    --yes|-y) FORCE=true ;;
    --list|-l) LIST_ONLY=true ;;
    --help|-h)
      cat <<USAGE
Penggunaan: $0 [opsi]
  -n, --dry-run     Tampilkan target tanpa menghapus
  -y, --yes         Lewati konfirmasi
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

HOME_DIR="${HOME:-/home/$USER}"
if [ -z "$HOME_DIR" ] || [ "$HOME_DIR" = "/" ]; then
  echo "HOME tidak valid." >&2
  exit 1
fi

TARGET_DIRS=(
  "$HOME_DIR/.dart-tool"
  "$HOME_DIR/.dartServer"
  "$HOME_DIR/.flutter"
  "$HOME_DIR/.pub-cache"
  "$HOME_DIR/.cache/flutter"
  "$HOME_DIR/.cache/dart"
  "$HOME_DIR/.config/flutter"
  "$HOME_DIR/.local/share/flutter"
  "$HOME_DIR/.gradle/daemon"
  "$HOME_DIR/.gradle/caches"
  "$HOME_DIR/.android/avd"
)

TARGET_FILES=()

declare -a FOUND_PATHS=()
add_if_exists() {
  local p="$1"
  if [ -e "$p" ] || [ -L "$p" ]; then
    FOUND_PATHS+=("$p")
  fi
}

for d in "${TARGET_DIRS[@]}"; do
  add_if_exists "$d"
done
for f in "${TARGET_FILES[@]}"; do
  add_if_exists "$f"
done

if [ "${#FOUND_PATHS[@]}" -gt 0 ]; then
  mapfile -t FOUND_PATHS < <(printf '%s\n' "${FOUND_PATHS[@]}" | sort -u)
fi

total_bytes=0
echo "Target pembuangan (Flutter/Dart) di HOME ($HOME_DIR):"
echo "----------------------------------------"
for p in "${FOUND_PATHS[@]}"; do
  if [ -d "$p" ] && [ ! -L "$p" ]; then
    sz="$(du -sb "$p" 2>/dev/null | cut -f1)"
  else
    sz="$(stat -c '%s' "$p" 2>/dev/null || echo 0)"
  fi
  total_bytes=$((total_bytes + sz))
  printf "  %-45s %s\n" "$p" "$(numfmt --to=iec "$sz" 2>/dev/null || echo "$sz")"
done
echo "----------------------------------------"
echo "Total: $(numfmt --to=iec "$total_bytes" 2>/dev/null || echo "$total_bytes") (${#FOUND_PATHS[@]} item)"

if [ "$LIST_ONLY" = true ] || [ "$DRY_RUN" = true ]; then
  echo "Mode preview: tidak ada yang dihapus."
  exit 0
fi

if [ "${#FOUND_PATHS[@]}" -eq 0 ]; then
  echo "Tidak ada konfigurasi/cache Flutter/Dart di HOME yang perlu dibuang."
  exit 0
fi

if [ "$FORCE" = false ]; then
  read -r -p "Lanjut buang konfigurasi/cache Flutter/Dart di HOME? [y/N] " ans
  case "$ans" in
    y|Y|ya|YA) ;;
    *) echo "Dibatalkan."; exit 0 ;;
  esac
fi

for p in "${FOUND_PATHS[@]}"; do
  rm -rf -- "$p" && echo "Dibuang: $p"
done

echo "Selesai. Lingkungan HOME bersih dari konfigurasi Flutter/Dart."
