#!/usr/bin/env bash
# ============================================================
# SCRIPT: bersihkan_konfigurasi_expo.sh
# TANGGUNG JAWAB: Membuang konfigurasi/cache React Native & Expo
#                 yang ada di HOME (bukan di repo), agar lingkungan
#                 bersih saat beralih ke Dart/Flutter.
# ============================================================

set -euo pipefail

# ---------- opsi ----------
DRY_RUN=false
FORCE=false
WITH_NPM_CACHE=false
WITH_GLOBAL_PKGS=false
LIST_ONLY=false
for arg in "$@"; do
  case "$arg" in
    --dry-run|-n) DRY_RUN=true ;;
    --yes|-y) FORCE=true ;;
    --with-npm-cache) WITH_NPM_CACHE=true ;;
    --with-global-pkgs) WITH_GLOBAL_PKGS=true ;;
    --list|-l) LIST_ONLY=true ;;
    --help|-h)
      cat <<USAGE
Penggunaan: $0 [opsi]
  -n, --dry-run          Tampilkan target tanpa menghapus
  -y, --yes              Lewati konfirmasi
  --with-npm-cache       Juga bersihkan cache npm (npm cache clean --force)
  --with-global-pkgs     Juga uninstall paket global expo/eas-cli
  -l, --list             Tampilkan target yang ditemukan lalu keluar
  -h, --help             Tampilkan bantuan ini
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

# ---------- target di HOME (RN/Expo) ----------
TARGET_DIRS=(
  "$HOME_DIR/.expo"
  "$HOME_DIR/.npm"
  "$HOME_DIR/.npx"
  "$HOME_DIR/.cache/expo"
  "$HOME_DIR/.cache/metro"
  "$HOME_DIR/.cache/react-native"
  "$HOME_DIR/.cache/react-native-community"
  "$HOME_DIR/.cache/npm"
  "$HOME_DIR/.watchman"
  "$HOME_DIR/.android/avd"
  "/home/mbadrudin170/.cache/dotslash/f3"
)

TARGET_FILES=()

# ---------- kumpulkan ----------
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

# Deduplikasi
if [ "${#FOUND_PATHS[@]}" -gt 0 ]; then
  mapfile -t FOUND_PATHS < <(printf '%s\n' "${FOUND_PATHS[@]}" | sort -u)
fi

# (lanjut; pembersihan npm tetap dijalankan walau tidak ada folder target)

# ---------- hitung ukuran ----------
total_bytes=0
echo "Target pembuangan (RN/Expo) di HOME ($HOME_DIR):"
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
echo "  (cache npm akan dibersihkan via 'npm cache clean --force')"
echo "  (paket global expo/eas-cli akan di-uninstall)"
echo "----------------------------------------"
echo "Total: $(numfmt --to=iec "$total_bytes" 2>/dev/null || echo "$total_bytes") (${#FOUND_PATHS[@]} item)"

if [ "$LIST_ONLY" = true ] || [ "$DRY_RUN" = true ]; then
  echo "Mode preview: tidak ada yang dihapus."
  exit 0
fi

# ---------- konfirmasi ----------
if [ "$FORCE" = false ]; then
  read -r -p "Lanjut buang konfigurasi/cache RN/Expo di HOME? [y/N] " ans
  case "$ans" in
    y|Y|ya|YA) ;;
    *) echo "Dibatalkan."; exit 0 ;;
  esac
fi

# ---------- hapus ----------
for p in "${FOUND_PATHS[@]}"; do
  rm -rf -- "$p" && echo "Dibuang: $p"
done

# Bersihkan cache npm (default)
if command -v npm >/dev/null 2>&1; then
  npm cache clean --force && echo "Cache npm dibersihkan."
else
  echo "npm tidak ditemukan, lewati." >&2
fi

# Uninstall paket global expo/eas-cli (default)
if command -v npm >/dev/null 2>&1; then
  npm uninstall -g expo-cli expo eas-cli 2>/dev/null || true
  echo "Paket global expo/eas-cli di-uninstall (jika ada)."
else
  echo "npm tidak ditemukan, lewati." >&2
fi

echo "Selesai. Lingkungan HOME siap untuk Dart/Flutter."
