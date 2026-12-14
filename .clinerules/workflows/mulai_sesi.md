---
description: Memulai sesi kerja dengan memeriksa repository, dokumentasi, dan seluruh aturan tanpa mengubah file
# agent: code
---

# Mulai Sesi

## Tujuan

Menjalankan pemeriksaan awal sebelum pekerjaan dimulai agar AI memahami repository, dokumentasi, aturan, kondisi Git, dan konteks kerja. Command ini hanya untuk orientasi dan pemeriksaan read-only (hanya membaca); command tidak boleh mengubah file atau menjalankan pekerjaan implementasi.

**Hasil akhir command adalah laporan kesiapan dan menunggu instruksi pengguna berikutnya. Jangan melanjutkan ke implementasi, perbaikan, atau perubahan apa pun.**

## Prinsip Utama

1. Perlakukan seluruh proses sebagai pemeriksaan read-only.
2. Jangan membuat, mengedit, menghapus, memindahkan, mengganti nama, atau memformat file apa pun.
3. Jangan mengubah konfigurasi, permission, metadata, symlink, submodule, atau isi repository.
4. Jangan melakukan tindakan Git yang mengubah keadaan repository.
5. Jangan menjalankan build, test yang menghasilkan artefak, formatter, linter yang melakukan perbaikan otomatis, instalasi dependency, migrasi, script proyek, atau workflow.
6. Jangan menginisialisasi, memperbarui, mengambil, atau mengubah submodule.
7. Jangan memperbaiki masalah yang ditemukan. Catat sebagai temuan untuk ditindaklanjuti setelah pengguna memberi instruksi.
8. Jika suatu pemeriksaan berpotensi mengubah keadaan workspace atau repository, jangan jalankan. Gunakan pemeriksaan alternatif yang hanya membaca.
9. Jangan menganggap pemanggilan command ini sebagai izin untuk mengerjakan topik yang ditemukan dalam dokumentasi, memori, atau riwayat pekerjaan.
10. Jika akses atau alat tidak tersedia, laporkan keterbatasannya secara jujur. Jangan mengarang hasil pemeriksaan.

## Langkah Pemeriksaan

### 1. Identifikasi workspace dan repository aktif

1. Identifikasi direktori kerja saat ini dan root workspace.
2. Identifikasi repository Git yang menaungi direktori kerja. Jika workspace memiliki beberapa repository, submodule, atau repository bersarang, petakan repository yang relevan tanpa mengubahnya.
3. Periksa branch aktif, commit HEAD, dan remote yang tersedia menggunakan perintah Git read-only.
4. Jika repository tidak memiliki branch `master`, gunakan branch `main` sebagai referensi ketika perlu membaca konfigurasi atau riwayat branch utama. Jangan berpindah branch.
5. Jangan menganggap nama folder sebagai bukti bahwa suatu direktori merupakan root repository.
6. Catat jika direktori kerja bukan repository Git atau jika status repository tidak dapat diperiksa.

### 2. Baca peta dan instruksi utama repository

Pada repository aktif dan root workspace induk yang relevan:

1. Baca `README.md` pada root repository aktif jika tersedia.
2. Baca `AGENTS.md` pada root repository aktif dan root workspace induk jika tersedia.
3. Baca `MEMORI.md` pada root repository aktif jika tersedia. Gunakan hanya untuk memahami keputusan, konteks, dan batasan yang sudah ditetapkan; jangan menganggap isinya sebagai tugas baru.
4. Periksa folder `.agents/` dan pastikan apakah folder tersebut direktori biasa atau symlink. Jika symlink, baca target yang sudah ada tanpa mengubah symlink.
5. Catat path yang tidak tersedia atau tidak dapat dibaca. Jangan membuat file pengganti.

### 3. Inventarisasi dan baca seluruh aturan

1. Temukan seluruh file aturan di `.agents/rules/` pada repository aktif dan lokasi instruksi induk yang berlaku.
2. Inventarisasi file aturan secara menyeluruh, termasuk file dalam subdirektori seperti `skill_index/`.
3. Baca isi lengkap setiap file aturan yang berlaku, bukan hanya nama file, judul, atau ringkasannya.
4. Baca aturan utama terlebih dahulu, kemudian aturan pendukung dan indeks.
5. Jika ada aturan yang merujuk ke file aturan lain, ikuti referensi tersebut dan baca file tujuannya jika tersedia.
6. Jangan mengabaikan aturan karena tampak tidak relevan sebelum memahami cakupannya.
7. Jika isi file terlalu panjang atau hasil pembacaan terpotong, lanjutkan sampai seluruh bagian yang diperlukan terbaca.
8. Catat aturan yang berhasil dibaca, aturan yang tidak tersedia, dan aturan yang gagal dibaca.
9. Jangan mengubah aturan yang saling bertentangan. Catat konflik beserta sumbernya untuk dilaporkan.

### 4. Pahami konfigurasi dan struktur kerja Kilo

1. Periksa lokasi konfigurasi Kilo yang benar-benar tersedia pada repository, misalnya `.kilo/`, `.kilo2/`, `.kilocode/`, atau konfigurasi lain yang dirujuk oleh README/AGENTS.
2. Jangan mengasumsikan nama folder berdasarkan contoh. Gunakan struktur aktual.
3. Inventarisasi command dan prompt yang tersedia secara read-only. Baca hanya yang diperlukan untuk memahami alur kerja umum atau yang dirujuk oleh aturan.
4. Periksa indeks skill di `.agents/rules/skill_index/` dan inventarisasi kategori serta nama skill yang tersedia.
5. Karena tujuan pekerjaan implementasi belum tentu ditentukan saat command ini dijalankan, jangan memuat seluruh skill secara membabi buta. Setelah pengguna memberikan tugas konkret, ikuti aturan Skills-First: pilih dan baca semua skill yang relevan sebelum mulai bekerja.
6. Jangan menjalankan command lain secara otomatis.

### 5. Periksa kondisi Git dan perubahan pengguna

Gunakan hanya perintah Git yang tidak mengubah repository, misalnya:

- `git status --short --branch`
- `git branch --show-current`
- `git rev-parse --show-toplevel`
- `git rev-parse HEAD`
- `git remote -v`
- `git log -n <jumlah> --oneline`
- `git submodule status`

Ketentuan:

1. Periksa perubahan tracked, file untracked, dan perubahan yang sudah di-stage.
2. Jangan menganggap perubahan lokal sebagai bagian dari pekerjaan baru.
3. Jangan melakukan checkout, switch, fetch, pull, reset, clean, stash, commit, push, merge, rebase, atau operasi Git lain yang mengubah keadaan.
4. Periksa status submodule tanpa menjalankan update atau inisialisasi.
5. Catat branch, HEAD, status kerja, dan submodule yang belum tersedia atau berbeda dari SHA yang dipatok.
6. Jangan memperbaiki status Git atau submodule yang bermasalah.

### 6. Pahami konteks sesi dan judulnya

1. Identifikasi tujuan utama yang sedang disampaikan pengguna dalam sesi saat ini.
2. Gunakan percakapan saat ini untuk memahami maksud pengguna; jangan mengambil tugas baru dari sesi lain.
3. Evaluasi apakah judul sesi sudah menggambarkan topik utama. Ikuti aturan `.agents/rules/nama_sesi.md` jika tersedia.
4. Jika judul masih generik seperti `Greeting` atau tidak sesuai dengan topik utama, tentukan usulan judul yang singkat dan spesifik.
5. Gunakan mekanisme perubahan judul hanya jika benar-benar tersedia dan diizinkan. Jika tidak tersedia, laporkan usulan judul tanpa mengklaim judul sudah berubah.
6. Jika pengguna belum menyampaikan pekerjaan utama, jangan mengarang topik atau judul yang spesifik.

### 7. Jangan memulai pekerjaan

Setelah pemeriksaan selesai:

1. Jangan melakukan analisis mendalam terhadap fitur atau bug yang belum diminta.
2. Jangan mencari solusi, membuat rencana implementasi terperinci, atau mengubah file.
3. Jangan menjalankan skill untuk melaksanakan pekerjaan yang belum diminta.
4. Sajikan laporan kesiapan secara ringkas dan berhenti.
5. Tunggu instruksi pengguna berikutnya sebelum melakukan pekerjaan apa pun.

## Format Laporan

### Status Sesi

- Tujuan/topik utama yang dipahami, atau nyatakan belum ditentukan.
- Usulan judul sesi jika diperlukan.
- Status kesiapan: siap menunggu instruksi atau ada hambatan.

### Workspace dan Repository

- Root workspace.
- Repository aktif dan repository terkait.
- Branch aktif dan branch referensi utama.
- Commit HEAD.

### Dokumentasi dan Aturan

- README, AGENTS.md, dan MEMORI.md yang dibaca.
- Daftar file aturan yang berhasil dibaca.
- Aturan atau dokumen yang tidak tersedia/gagal dibaca.
- Konflik aturan yang ditemukan, jika ada.

### Kondisi Git

- Status perubahan lokal, termasuk staged, modified, dan untracked.
- Status submodule.
- Catatan perubahan yang sudah ada sebelum pekerjaan dimulai.

### Kesiapan Pekerjaan

- Lokasi indeks skill dan kategori skill yang tersedia.
- Skill belum dimuat karena tugas konkret belum ditentukan, jika berlaku.
- Hambatan atau hal yang perlu diketahui sebelum pekerjaan dimulai.

### Penutup

Akhiri dengan menyatakan bahwa pemeriksaan awal selesai dan AI menunggu instruksi berikutnya. Jangan memulai pekerjaan secara otomatis.

## Verifikasi Read-only

Sebelum mengakhiri command, pastikan:

- [ ] Tidak ada file yang dibuat, diubah, dihapus, dipindahkan, atau diformat.
- [ ] Tidak ada konfigurasi, permission, symlink, atau submodule yang diubah.
- [ ] Tidak ada operasi Git yang mengubah keadaan repository.
- [ ] Tidak ada build, test, instalasi, migrasi, atau workflow yang dijalankan.
- [ ] README, AGENTS.md, MEMORI.md, dan aturan yang tersedia sudah diperiksa sesuai cakupannya.
- [ ] Kondisi Git dan submodule dilaporkan berdasarkan hasil aktual.
- [ ] Command berhenti setelah laporan dan menunggu instruksi pengguna.
