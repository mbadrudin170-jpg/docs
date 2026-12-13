#!/usr/bin/env bash
# ============================================================
# SCRIPT: buat_clinerules.sh
# TANGGUNG JAWAB: Membuat folder .clinerules dan .cline nyata
#                 di root proyek, lalu menyelaraskan tiga
#                 subfolder persis dengan sumbernya
#                 (sinkronisasi penuh: file yang hanya ada di
#                 tujuan ikut dihapus):
#                   docs/.agents/rules   -> .clinerules/rules
#                   docs/.kilo2/commands -> .clinerules/workflows
#                   docs/.agents/skills  -> .cline/skills
#                 Script tidak menjalankan git add/commit/push
#                 dan tidak memperbarui submodule otomatis.
# ============================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
SUMBER_RULES_DIR="$PROJECT_DIR/docs/.agents/rules"
SUMBER_COMMANDS_DIR="$PROJECT_DIR/docs/.kilo2/commands"
SUMBER_SKILLS_DIR="$PROJECT_DIR/docs/.agents/skills"
TUJUAN_INDUK="$PROJECT_DIR/.clinerules"
TUJUAN_RULES_DIR="$TUJUAN_INDUK/rules"
TUJUAN_WORKFLOWS_DIR="$TUJUAN_INDUK/workflows"
TUJUAN_CLINE_INDUK="$PROJECT_DIR/.cline"
TUJUAN_SKILLS_DIR="$TUJUAN_CLINE_INDUK/skills"

# Hitung jumlah file (termasuk di subfolder) pada folder $1.
hitung_file() {
  local folder="$1"
  local jumlah=0
  local berkas
  while IFS= read -r -d '' berkas; do
    jumlah=$((jumlah + 1))
  done < <(find "$folder" -type f -print0)
  echo "$jumlah"
}

# Selaraskan $2 persis dengan $1: hapus isi lama tujuan, lalu salin isi
# sumber. Hanya isi di dalam folder tujuan yang disentuh; folder
# sumber tidak pernah diubah.
selaraskan_folder() {
  local sumber="$1"
  local tujuan="$2"
  mkdir -p -- "$tujuan"
  find "$tujuan" -mindepth 1 -maxdepth 1 -exec rm -rf -- {} +
  cp -a -- "$sumber"/. "$tujuan"/
}

DRY_RUN=false
GANTI_SYMLINK=false

tampilkan_bantuan() {
  cat <<USAGE
Penggunaan: $0 [opsi]

Membuat folder .clinerules dan .cline nyata di root proyek, lalu
menyelaraskan tiga subfolder persis dengan sumbernya:
  docs/.agents/rules   -> .clinerules/rules (termasuk skill_index/)
  docs/.kilo2/commands -> .clinerules/workflows
  docs/.agents/skills  -> .cline/skills (termasuk global/)
Setiap run menjalankan sinkronisasi penuh: file yang hanya ada di
tujuan ikut dihapus. Isi lain di dalam .cline tidak disentuh.

Opsi:
  -n, --dry-run       Tampilkan rencana tanpa menyalin apa pun
      --ganti-symlink Ganti symlink .clinerules yang sudah ada menjadi
                      folder nyata (hanya tautannya yang dihapus;
                      target lama tidak disentuh)
  -h, --help          Tampilkan bantuan ini

Perilaku bila folder tujuan sudah ada:
  - belum ada              dibuat sebagai folder nyata
  - folder nyata            isi rules/, workflows/, dan skills/
                           diselaraskan persis dengan sumbernya;
                           file yang hanya ada di tujuan ikut dihapus
  - symlink                  berhenti, kecuali --ganti-symlink diberikan
  - file biasa               berhenti tanpa menghapusnya

Script tidak menjalankan git add/commit/push dan tidak memperbarui
submodule secara otomatis. Bila sumber belum ada, inisialisasi submodule
terlebih dahulu, misalnya: git submodule update --init docs
USAGE
}

for arg in "$@"; do
  case "$arg" in
    --dry-run|-n) DRY_RUN=true ;;
    --ganti-symlink) GANTI_SYMLINK=true ;;
    --help|-h)
      tampilkan_bantuan
      exit 0
      ;;
    *)
      echo "Opsi tidak dikenal: $arg" >&2
      echo "SUMBER_RULES_DIR=$SUMBER_RULES_DIR"
      echo "SUMBER_COMMANDS_DIR=$SUMBER_COMMANDS_DIR"
      echo "SUMBER_SKILLS_DIR=$SUMBER_SKILLS_DIR"
      echo "TUJUAN_RULES_DIR=$TUJUAN_RULES_DIR"
      echo "TUJUAN_WORKFLOWS_DIR=$TUJUAN_WORKFLOWS_DIR"
      echo "TUJUAN_SKILLS_DIR=$TUJUAN_SKILLS_DIR"
      exit 2
      ;;
  esac
done

# ---------- validasi ----------

if [ -z "$PROJECT_DIR" ] || [ "$PROJECT_DIR" = "/" ]; then
  echo "Direktori proyek tidak valid: PROJECT_DIR=${PROJECT_DIR:-kosong}" >&2
  exit 1
fi

if [ ! -d "$SUMBER_RULES_DIR" ]; then
  echo "Folder sumber tidak ditemukan: SUMBER_RULES_DIR=$SUMBER_RULES_DIR" >&2
  echo "Inisialisasi submodule terlebih dahulu, misalnya: git submodule update --init docs" >&2
  exit 1
fi

if [ ! -d "$SUMBER_COMMANDS_DIR" ]; then
  echo "Folder sumber tidak ditemukan: SUMBER_COMMANDS_DIR=$SUMBER_COMMANDS_DIR" >&2
  echo "Inisialisasi submodule terlebih dahulu, misalnya: git submodule update --init docs" >&2
  exit 1
fi

if [ ! -d "$SUMBER_SKILLS_DIR" ]; then
  echo "Folder sumber tidak ditemukan: SUMBER_SKILLS_DIR=$SUMBER_SKILLS_DIR" >&2
  echo "Inisialisasi submodule terlebih dahulu, misalnya: git submodule update --init docs" >&2
  exit 1
fi

# Symlink diperiksa lebih dahulu agar tidak pernah menulis menembus
# symlink ke folder lain secara tidak sengaja. Pemeriksaan berlaku
# untuk kedua folder induk tujuan (.clinerules dan .cline) beserta
# folder tujuan skills di dalamnya.
for folder_tujuan in "$TUJUAN_INDUK" "$TUJUAN_CLINE_INDUK" "$TUJUAN_SKILLS_DIR"; do
  if [ -L "$folder_tujuan" ] && [ "$GANTI_SYMLINK" = false ]; then
    target_symlink="$(readlink "$folder_tujuan")"
    echo "Folder tujuan masih berupa symlink: folder_tujuan=$folder_tujuan target=$target_symlink" >&2
    echo "Script berhenti agar tidak menulis menembus symlink." >&2
    echo "Jalankan dengan --ganti-symlink bila symlink itu boleh diganti folder nyata." >&2
    exit 1
  fi

  if [ -e "$folder_tujuan" ] && [ ! -d "$folder_tujuan" ] && [ ! -L "$folder_tujuan" ]; then
    echo "Folder tujuan berupa file biasa, bukan folder: folder_tujuan=$folder_tujuan" >&2
    echo "Script berhenti tanpa menghapusnya." >&2
    exit 1
  fi
done

cd "$PROJECT_DIR"

# ---------- hitung file sumber ----------

jumlah_sumber_rules="$(hitung_file "$SUMBER_RULES_DIR")"
jumlah_sumber_commands="$(hitung_file "$SUMBER_COMMANDS_DIR")"
jumlah_sumber_skills="$(hitung_file "$SUMBER_SKILLS_DIR")"

echo "SUMBER_RULES_DIR=$SUMBER_RULES_DIR"
echo "SUMBER_COMMANDS_DIR=$SUMBER_COMMANDS_DIR"
echo "SUMBER_SKILLS_DIR=$SUMBER_SKILLS_DIR"
echo "TUJUAN_RULES_DIR=$TUJUAN_RULES_DIR"
echo "TUJUAN_WORKFLOWS_DIR=$TUJUAN_WORKFLOWS_DIR"
echo "TUJUAN_SKILLS_DIR=$TUJUAN_SKILLS_DIR"
echo "jumlah_sumber_rules=$jumlah_sumber_rules"
echo "jumlah_sumber_commands=$jumlah_sumber_commands"
echo "jumlah_sumber_skills=$jumlah_sumber_skills"

if [ "$DRY_RUN" = true ]; then
  for folder_tujuan in "$TUJUAN_INDUK" "$TUJUAN_CLINE_INDUK" "$TUJUAN_SKILLS_DIR"; do
    if [ -L "$folder_tujuan" ]; then
      echo "[dry-run] hapus symlink $folder_tujuan lalu buat folder nyata"
    fi
  done
  echo "[dry-run] mkdir -p $TUJUAN_RULES_DIR $TUJUAN_WORKFLOWS_DIR $TUJUAN_SKILLS_DIR"
  echo "[dry-run] selaraskan $TUJUAN_RULES_DIR persis dengan $SUMBER_RULES_DIR"
  echo "[dry-run] selaraskan $TUJUAN_WORKFLOWS_DIR persis dengan $SUMBER_COMMANDS_DIR"
  echo "[dry-run] selaraskan $TUJUAN_SKILLS_DIR persis dengan $SUMBER_SKILLS_DIR"
  echo "[dry-run] file yang hanya ada di tujuan ikut dihapus; isi sumber disalin (jumlah_sumber_rules=$jumlah_sumber_rules, jumlah_sumber_commands=$jumlah_sumber_commands, jumlah_sumber_skills=$jumlah_sumber_skills)"
  echo "[dry-run] isi lain di dalam $TUJUAN_CLINE_INDUK tidak disentuh"
  echo "Mode preview: tidak ada yang diubah."
  exit 0
fi

# ---------- selaraskan (sinkronisasi penuh) ----------

for folder_tujuan in "$TUJUAN_INDUK" "$TUJUAN_CLINE_INDUK" "$TUJUAN_SKILLS_DIR"; do
  if [ -L "$folder_tujuan" ]; then
    # Hanya tautannya yang dihapus; target lama tidak disentuh.
    rm -- "$folder_tujuan"
    echo "Symlink diganti folder nyata: folder_tujuan=$folder_tujuan"
  fi
done

selaraskan_folder "$SUMBER_RULES_DIR" "$TUJUAN_RULES_DIR"
selaraskan_folder "$SUMBER_COMMANDS_DIR" "$TUJUAN_WORKFLOWS_DIR"
selaraskan_folder "$SUMBER_SKILLS_DIR" "$TUJUAN_SKILLS_DIR"

jumlah_tujuan_rules="$(hitung_file "$TUJUAN_RULES_DIR")"
jumlah_tujuan_workflows="$(hitung_file "$TUJUAN_WORKFLOWS_DIR")"
jumlah_tujuan_skills="$(hitung_file "$TUJUAN_SKILLS_DIR")"

echo "Selesai menyelaraskan."
echo "SUMBER_RULES_DIR=$SUMBER_RULES_DIR"
echo "SUMBER_COMMANDS_DIR=$SUMBER_COMMANDS_DIR"
echo "SUMBER_SKILLS_DIR=$SUMBER_SKILLS_DIR"
echo "TUJUAN_RULES_DIR=$TUJUAN_RULES_DIR"
echo "TUJUAN_WORKFLOWS_DIR=$TUJUAN_WORKFLOWS_DIR"
echo "TUJUAN_SKILLS_DIR=$TUJUAN_SKILLS_DIR"
echo "jumlah_sumber_rules=$jumlah_sumber_rules"
echo "jumlah_tujuan_rules=$jumlah_tujuan_rules"
echo "jumlah_sumber_commands=$jumlah_sumber_commands"
echo "jumlah_tujuan_workflows=$jumlah_tujuan_workflows"
echo "jumlah_sumber_skills=$jumlah_sumber_skills"
echo "jumlah_tujuan_skills=$jumlah_tujuan_skills"