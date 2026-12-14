#!/usr/bin/env bash
# ============================================================
# SCRIPT: buat_clinerules.sh
# TANGGUNG JAWAB: Membuat folder .clinerules nyata di dalam docs
#                 dan folder .cline nyata di dalam docs, lalu
#                 menyelaraskan tiga subfolder persis dengan sumbernya
#                 (sinkronisasi penuh: file yang hanya ada di
#                 tujuan ikut dihapus). Root .cline dan .clinerules
#                 adalah symlink ke docs/.cline dan docs/.clinerules
#                 yang dibuat oleh buat_symlink.sh:
#                   docs/.agents/rules   -> docs/.clinerules/rules
#                   docs/.kilo2/commands -> docs/.clinerules/workflows
#                   docs/.agents/skills  -> docs/.cline/skills
#                     (folder skill setiap kategori sumber
#                     diratakan langsung: contoh hasil akhir
#                     docs/.cline/skills/data-dummy/SKILL.md; symlink
#                     kategori sumber diikuti isinya)
#                 Script tidak menjalankan git add/commit/push
#                 dan tidak memperbarui submodule otomatis.
# ============================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
SUMBER_RULES_DIR="$PROJECT_DIR/docs/.agents/rules"
SUMBER_COMMANDS_DIR="$PROJECT_DIR/docs/.kilo2/commands"
SUMBER_SKILLS_DIR="$PROJECT_DIR/docs/.agents/skills"
TUJUAN_INDUK="$PROJECT_DIR/docs/.clinerules"
TUJUAN_RULES_DIR="$TUJUAN_INDUK/rules"
TUJUAN_WORKFLOWS_DIR="$TUJUAN_INDUK/workflows"
TUJUAN_CLINE_INDUK="$PROJECT_DIR/docs/.cline"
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

# hitung_file_mengikuti_symlink $1
# Seperti hitung_file, tetapi symlink folder di dalam sumber dihitung
# sebagai isinya (find -L). Dipakai hanya untuk pasangan skills agar
# jumlah sumber yang dilaporkan sama dengan jumlah file nyata hasil
# salinannya yang telah didereferensi.
hitung_file_mengikuti_symlink() {
  local folder="$1"
  local jumlah=0
  local berkas
  while IFS= read -r -d '' berkas; do
    jumlah=$((jumlah + 1))
  done < <(find -L "$folder" -type f -print0)
  echo "$jumlah"
}

# Selaraskan $2 persis dengan $1: hapus isi lama tujuan, lalu salin isi
# sumber. Hanya isi di dalam folder tujuan yang disentuh; folder
# sumber tidak pernah diubah. Symlink di dalam sumber disalin apa
# adanya (-P bawaan cp -a).
selaraskan_folder() {
  local sumber="$1"
  local tujuan="$2"
  mkdir -p -- "$tujuan"
  find "$tujuan" -mindepth 1 -maxdepth 1 -exec rm -rf -- {} +
  cp -a -- "$sumber"/. "$tujuan"/
}

# selaraskan_skills_datar $1 $2
# Khusus pasangan skills: setiap folder skill dari kategori sumber
# (mis. global/, flutter/, react_expo/) disalin langsung ke tujuan
# TANPA tingkat kategori, sehingga bentuknya menjadi
# $2/<nama-skill>/... (mis. docs/.cline/skills/data-dummy/SKILL.md).
# Isi lama tujuan dihapus lebih dahulu (sinkronisasi penuh). Nama
# folder skill yang bentrok antar-kategori membuat script berhenti
# dengan pesan berisi kategori dan nama yang bentrok. Symlink
# kategori sumber (flutter, react_expo) diikuti isinya (cp -aL per
# kategori); folder sumber tidak pernah diubah.
selaraskan_skills_datar() {
  local sumber="$1"
  local tujuan="$2"
  mkdir -p -- "$tujuan"
  find "$tujuan" -mindepth 1 -maxdepth 1 -exec rm -rf -- {} +

  local kategori
  local folder_skill
  local nama_skill
  for kategori in "$sumber"/*; do
    if [ ! -d "$kategori" ]; then
      continue
    fi
    for folder_skill in "$kategori"/*; do
      if [ ! -d "$folder_skill" ]; then
        continue
      fi
      nama_skill="$(basename -- "$folder_skill")"
      if [ -e "$tujuan/$nama_skill" ] || [ -L "$tujuan/$nama_skill" ]; then
        echo "Nama folder skill bentrok saat diratakan: kategori=${kategori} nama_skill=$nama_skill tujuan=$tujuan/$nama_skill" >&2
        echo "Script berhenti tanpa menyelesaikan penyalinan skills." >&2
        exit 1
      fi
      cp -aL -- "$folder_skill" "$tujuan/$nama_skill"
    done
  done
}

# Hitung jumlah folder skill langsung di dalam $1 (level pertama).
hitung_folder_skill() {
  local folder="$1"
  local jumlah=0
  local entri
  for entri in "$folder"/*; do
    if [ -d "$entri" ]; then
      jumlah=$((jumlah + 1))
    fi
  done
  echo "$jumlah"
}

DRY_RUN=false
GANTI_SYMLINK=false

tampilkan_bantuan() {
  cat <<USAGE
Penggunaan: $0 [opsi]

Membuat folder .clinerules dan .cline nyata di dalam docs, lalu
menyelaraskan tiga subfolder persis dengan sumbernya. Root .cline
dan .clinerules adalah symlink ke docs/.cline dan docs/.clinerules
yang dibuat oleh buat_symlink.sh:
  docs/.agents/rules   -> docs/.clinerules/rules (termasuk skill_index/)
  docs/.kilo2/commands -> docs/.clinerules/workflows
  docs/.agents/skills  -> docs/.cline/skills (folder skill setiap kategori
                          sumber diratakan langsung, contoh hasil
                          docs/.cline/skills/data-dummy/SKILL.md; symlink
                          kategori sumber diikuti isinya)
Setiap run menjalankan sinkronisasi penuh: file yang hanya ada di
tujuan ikut dihapus. Isi lain di dalam docs/.cline tidak disentuh.

Opsi:
  -n, --dry-run       Tampilkan rencana tanpa menyalin apa pun
      --ganti-symlink Ganti symlink tujuan yang sudah ada menjadi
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
# untuk folder induk tujuan rules nyata di dalam docs
# (docs/.clinerules) dan folder skills nyata di dalam docs
# (docs/.cline/skills) beserta induknya.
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
# Skills dihitung mengikuti symlink folder sumber (flutter,
# react_expo) karena salinannya didereferensi menjadi folder nyata.
jumlah_sumber_skills="$(hitung_file_mengikuti_symlink "$SUMBER_SKILLS_DIR")"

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
  echo "[dry-run] ratakan folder skill dari setiap kategori di $SUMBER_SKILLS_DIR langsung ke $TUJUAN_SKILLS_DIR (contoh: $TUJUAN_SKILLS_DIR/data-dummy/SKILL.md; symlink kategori sumber diikuti isinya)"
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
# Pasangan skills diratakan: folder skill dari global/, flutter/,
# dan react_expo/ langsung menjadi folder di docs/.cline/skills.
selaraskan_skills_datar "$SUMBER_SKILLS_DIR" "$TUJUAN_SKILLS_DIR"

jumlah_tujuan_rules="$(hitung_file "$TUJUAN_RULES_DIR")"
jumlah_tujuan_workflows="$(hitung_file "$TUJUAN_WORKFLOWS_DIR")"
jumlah_tujuan_skills="$(hitung_file "$TUJUAN_SKILLS_DIR")"
jumlah_folder_tujuan_skills="$(hitung_folder_skill "$TUJUAN_SKILLS_DIR")"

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
echo "jumlah_folder_tujuan_skills=$jumlah_folder_tujuan_skills"