---
name: git-submodule
description: Gunakan saat perlu membuat, memeriksa, memperbarui, sinkronisasi, atau menghapus git submodule (gitmodul) di proyek ini, termasuk submodule `docs`, pointer commit, status working tree, dan folder salinan materialisasi di dalam submodule yang diakses dari root lewat symlink (folder nyata di submodule, symlink di root, script penyalin diarahkan ke folder nyata tujuan).
---

# Git Submodule (Gitmodul)

## Tujuan

Menstandarkan pengelolaan git submodule agar pointer commit, konfigurasi `.gitmodules`, dan working tree tetap konsisten serta mudah diaudit.

## Lokasi file

- `.gitmodules` di root proyek (konfigurasi submodule).
- Direktori submodule (contoh: `docs/`).
- Metadata git internal: `.git/modules/<nama>/`.

## Submodule proyek ini

- `docs` → `https://github.com/mbadrudin170-jpg/docs.git`
  - Path: `docs/`
  - Branch yang dilacak: `main`
  - Berisi memori, skill, dan konfigurasi pendukung proyek.

## Perintah dasar

Status:
- `git submodule status`
- `git status --short`

Inisialisasi/clone:
- `git submodule update --init --recursive`

Sinkronisasi konfigurasi (setelah edit `.gitmodules`):
- `git submodule sync --recursive`

Pelacakan branch:
- Set branch yang dilacak: `git submodule set-branch --branch main docs` atau tambahkan `branch = main` di `.gitmodules` lalu `git submodule sync`.
- Perbarui ke commit terbaru branch yang dilacak: `git submodule update --remote --merge` (atau `--rebase`).

Perbarui pointer ke commit tertentu:
- `cd <path> && git checkout <commit> && cd .. && git add <path>`

## Aturan penanganan perubahan

- Submodule yang berada di commit berbeda dari yang tercatat di parent akan tampil sebagai modified (` M <path>`).
- Untuk merekam commit submodule baru di parent: `git add <path>` (jangan commit otomatis kecuali diminta).
- Untuk mengembalikan submodule ke commit tercatat: `git submodule update --init <path>` (tidak menghapus commit lokal).
- Jangan hapus direktori submodule secara manual; gunakan `git submodule deinit -f <path>` lalu `git rm -f <path>` bila benar-benar perlu.

## Pola folder salinan materialisasi di dalam submodule

Bila proyek menyimpan salinan hasil generate (mis. salinan datar skills dan rules) yang sumber kanoniknya berada di submodule `docs`, simpan isi nyata salinan tersebut di dalam submodule, bukan sebagai folder nyata di root. Folder nyata tujuan pada `docs/.cline/skills` ditetapkan oleh `TUJUAN_CLINE_INDUK` pada `docs/script/buat_clinerules.sh:32` dan folder nyata rules ditetapkan oleh `TUJUAN_INDUK` pada `docs/script/buat_clinerules.sh:29`. Di root repository utama, nama yang sama cukup berupa symlink absolut ke folder nyata tersebut, dibuat oleh pasangan pada `docs/script/buat_symlink.sh:57` sampai `docs/script/buat_symlink.sh:60`. Dengan begitu alat yang membaca `.cline/skills` atau `.clinerules/rules` dari root tetap menemukan isinya, sedangkan isi salinan terlacak di repository submodule tempat sumber kanoniknya berada.

Penjaga symlink dalam script penyalin wajib tetap dipertahankan, tetapi pemeriksaannya ditujukan ke folder nyata tujuan di dalam submodule, bukan ke symlink root. Penjaga berhenti bila folder tujuan masih berupa symlink agar script tidak pernah menulis menembus symlink: lihat `docs/script/buat_clinerules.sh:219`. Symlink root tidak termasuk daftar yang diperiksa, karena script menulis ke path nyata di dalam submodule dan root hanya menjadi jalan masuk.

Akibat Git yang wajib dipahami saat memindahkan pola ini:

- Di index repository utama, symlink root tercatat dengan mode `120000` dan pointer submodule tercatat dengan mode `160000`; periksa dengan `git ls-files -s`. Isi salinan tidak lagi terlacak sebagai berkas biasa di root.
- `git add` pada berkas di dalam symlink (mis. `.cline/skills/nama-skill/SKILL.md`) gagal dengan pesan `beyond a symbolic link` dan membatalkan seluruh perintah bila pathspec tersebut dicantumkan bersama berkas lain. Tambahkan symlink-nya sendiri (`git add -A -- .cline .clinerules docs`); penghapusan berkas lama di bawah nama folder itu terjadi otomatis lewat `-A` pada nama foldernya.
- `git add` pada nama yang sudah hilang dari disk dan penghapusannya sudah ter-stage (mis. `.kilo` yang symlink-nya sudah dihapus) gagal dengan pesan `did not match any files` dan juga membatalkan seluruh perintah. Ulangi tanpa nama tersebut.
- Status sesudah pemindahan yang normal adalah berkas lama di root tampil `D` dan symlink baru tampil `??` sebelum di-add; sesudah di-add menjadi `A` untuk symlink dan status pointer submodule berubah menjadi `M` ter-stage. `git submodule status` tanpa tanda `+` berarti commit yang di-checkout sama persis dengan pointer tercatat.
- Perhitungan jumlah berkas menyusuri symlink induk harus memakai `find -L`; glob tanpa `-L` tidak mengikuti symlink induk untuk pola berkas dan dapat menghasilkan jumlah yang lebih kecil dari isi disk yang sebenarnya. Bukti kesamaan isi tetap `diff -rq` antara sumber kanonik dan tujuan nyata di dalam submodule, bukan hitungan glob semata.

## Pemicu penggunaan

Gunakan skill ini saat:
- Pengguna meminta menambah/mengubah/menghapus git submodule.
- Status menunjukkan submodule modified (` M docs`).
- Perlu sinkronisasi atau inisialisasi submodule baru.
- Perlu memperbarui pointer commit submodule di parent.
- Perlu memindahkan, membuat, atau memeriksa folder salinan materialisasi yang isi nyatanya disimpan di dalam submodule dan diakses dari root lewat symlink (mis. `.cline` dan `.clinerules` ke `docs/.cline` dan `docs/.clinerules`).

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi.
2. Cek status dengan `git submodule status` dan `git status` sebelum bertindak.
3. Jangan commit otomatis; hanya stage bila diminta atau bila diperlukan untuk konsistensi.
4. Jangan menyalin isi submodule ke parent repo; pertahankan sebagai submodule.
5. Pastikan perubahan pointer submodule konsisten dengan commit yang di-checkout.
6. Folder salinan materialisasi disimpan sebagai folder nyata di dalam submodule dan diakses dari root lewat symlink; script penyalin wajib menulis ke folder nyata tujuan di dalam submodule dengan penjaga symlink yang ditujukan ke folder nyata tersebut, bukan ke symlink root. Jangan mendaftarkan berkas di dalam symlink satu per satu pada `git add`; tambahkan symlink-nya sendiri agar tidak gagal dengan `beyond a symbolic link` (lihat bagian Pola folder salinan materialisasi di dalam submodule).
