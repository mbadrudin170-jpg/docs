---
name: git-submodule
description: Gunakan untuk membuat, memeriksa, memperbarui, menyinkronkan, atau menghapus Git submodule, pointer commit, dan folder materialisasi dalam submodule yang diakses melalui symlink.
---

# Pengelolaan Git Submodule

## Tujuan dan cakupan

Menjaga .gitmodules, metadata, working tree, dan pointer commit parent tetap konsisten. Submodule proyek: docs → https://github.com/mbadrudin170-jpg/docs.git, path docs/, branch main; berisi memori, skill, dan konfigurasi pendukung.

## Perintah utama

- Status: git submodule status dan git status --short.
- Inisialisasi: git submodule update --init --recursive.
- Setelah mengubah .gitmodules: git submodule sync --recursive.
- Atur branch: git submodule set-branch --branch main docs, lalu sync.
- Ambil commit terbaru branch: git submodule update --remote --merge atau --rebase.
- Untuk pointer tertentu, checkout commit di submodule lalu stage path submodule dari parent.

## Aturan perubahan

1. Periksa status parent dan submodule sebelum bertindak.
2. Perubahan commit submodule membuat path parent berstatus modified. Stage path submodule hanya bila diminta atau diperlukan untuk konsistensi; jangan commit otomatis.
3. Untuk kembali ke pointer parent: git submodule update --init <path>. Ini tidak menghapus commit lokal.
4. Jangan menghapus direktori submodule secara manual. Jika benar-benar perlu, gunakan git submodule deinit -f <path> lalu git rm -f <path>.
5. Jangan menyalin isi submodule ke parent; pertahankan relasi submodule dan pastikan pointer menunjuk commit yang benar.

## Folder materialisasi di dalam submodule

Salinan hasil generate seperti .cline/skills dan .clinerules/rules disimpan sebagai folder nyata di dalam submodule docs; root proyek hanya memiliki symlink menuju folder tersebut. Tujuan diatur oleh TUJUAN_CLINE_INDUK dan TUJUAN_INDUK pada docs/script/buat_clinerules.sh; symlink root dibuat oleh docs/script/buat_symlink.sh.

- Script penyalin harus menulis ke folder nyata dalam submodule. Pertahankan penjaga symlink yang memeriksa folder tujuan nyata dan berhenti jika tujuan masih berupa symlink; jangan menulis menembus symlink root.
- Git mencatat symlink dengan mode 120000 dan pointer submodule dengan mode 160000; periksa melalui git ls-files -s.
- Jangan stage file satu per satu melalui symlink: git add pada .cline/skills/... dapat gagal dengan pesan beyond a symbolic link dan membatalkan seluruh perintah. Stage symlink/folder induknya, misalnya git add -A -- .cline .clinerules docs.
- Jangan sertakan path yang sudah hilang dan staged deletion; Git dapat gagal dengan did not match any files.
- Sebelum stage, file lama dapat tampil D dan symlink ??; sesudah stage, symlink A dan pointer submodule M. git submodule status tanpa tanda + berarti checkout sama dengan pointer.
- Hitung file melalui symlink induk dengan find -L. Buktikan kesamaan isi menggunakan diff -rq antara sumber dan folder nyata tujuan, bukan hitungan glob.

## Pemicu

Gunakan saat pengguna meminta perubahan submodule, status menunjukkan submodule modified, perlu inisialisasi/sinkronisasi/pembaruan pointer, atau perlu memindahkan dan memverifikasi folder materialisasi yang disimpan dalam submodule.

## Larangan dan verifikasi

Jangan commit/push tanpa instruksi eksplisit, menyalin isi submodule ke parent, atau menghapus direktori secara manual. Setelah perubahan, periksa .gitmodules, status parent/submodule, pointer commit, mode symlink, serta kesamaan sumber dan salinan bila ada.
