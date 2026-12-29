---
description: Audit dan perbarui README pada repository utama serta seluruh repository submodule
agent: code
---

# Perbarui README

## Tujuan

Memeriksa dan memperbarui dokumentasi README berdasarkan kondisi aktual seluruh repository dalam workspace, bukan hanya repository tempat command dijalankan.

Cakupan utama:

- Repository utama/workspace yang sedang dikerjakan.
- Seluruh repository yang terpasang sebagai Git submodule.
- Submodule bertingkat (submodule di dalam submodule), jika tersedia dan dapat diakses.

Setiap repository harus diperlakukan sebagai repository mandiri. README pada repository utama tidak menggantikan README milik submodule, dan sebaliknya.

Command ini khusus untuk memperbarui README. Jangan menggunakannya untuk menambahkan pengetahuan ke skill, mengubah indeks skill, atau memperbarui aturan AI.

## 1. Inventarisasi Repository

Sebelum mengedit:

1. Identifikasi root workspace dan repository utama yang sedang dikerjakan.
2. Periksa status Git dan branch repository utama.
3. Baca instruksi kerja yang berlaku pada repository utama.
4. Periksa konfigurasi Git submodule, termasuk `.gitmodules`, dan jalankan pemeriksaan status/list submodule yang tidak mengubah repository.
5. Inventarisasi seluruh submodule secara rekursif, termasuk:
   - Submodule yang sudah diinisialisasi dan tersedia secara lokal.
   - Submodule yang terdaftar tetapi belum diinisialisasi.
   - Submodule bertingkat.
6. Catat path, nama repository, status ketersediaan, branch/ref, dan lokasi README untuk setiap repository.
7. Jangan menganggap folder biasa sebagai submodule. Pastikan statusnya melalui metadata Git.

Untuk setiap repository yang tersedia:

- Baca instruksi repository yang berlaku, seperti `AGENTS.md`, `MEMORI.md`, dan aturan di `.agents/rules/` jika tersedia.
- Tentukan branch sumber secara eksplisit. Gunakan `master` jika branch tersebut tersedia; jika tidak tersedia, gunakan `main`.
- Jangan berpindah branch untuk melakukan pemeriksaan atau perubahan. Jika branch target tidak tersedia atau repository tidak dapat diakses, catat sebagai kendala.

Jangan melewatkan submodule hanya karena command dijalankan dari repository induk. Jangan menganggap repository `docs` sebagai pengganti repository proyek lain.

## 2. Tentukan README Setiap Repository

Secara default, target pembaruan adalah README utama pada root setiap repository yang masuk cakupan:

- README root repository utama.
- README root setiap submodule.
- README root setiap submodule bertingkat.

Kenali nama file README yang benar-benar ada, termasuk variasi kapitalisasi yang digunakan repository. Jangan membuat README baru jika tidak ada, kecuali pengguna secara eksplisit meminta pembuatan README.

README di dalam direktori modul atau subfolder bukan target default. Perbarui README tambahan tersebut hanya jika:

- Pengguna menyebutkan path-nya; atau
- Perubahan yang sedang didokumentasikan secara langsung berkaitan dengan modul tersebut dan README itu memang dokumentasi utama modul.

Jika sebuah repository memiliki beberapa kandidat README root yang membingungkan, periksa struktur dan instruksi repository sebelum menentukan target. Tanyakan kepada pengguna hanya jika target tetap tidak dapat dipastikan.

## 3. Pahami Kondisi Aktual Masing-Masing Repository

Lakukan audit secara terpisah untuk setiap repository. Jangan mencampur informasi antarrepository.

Baca README target secara keseluruhan, lalu periksa sumber kebenaran yang berkaitan:

- Struktur direktori dan file yang tersedia.
- Source code, entry point, modul, dan arsitektur.
- Manifest, konfigurasi, serta versi dependensi.
- Skrip, command, dan workflow yang tersedia.
- Dokumentasi teknis dan instruksi repository.
- Perubahan Git yang relevan.

Fokuskan pemeriksaan pada bagian yang diperlukan untuk memvalidasi README. Jangan membaca seluruh source code tanpa alasan.

Jangan menyimpulkan fitur hanya dari nama file, nama package, komentar, atau rencana yang belum diimplementasikan.

## 4. Audit dan Verifikasi Isi README

Periksa setiap README untuk menemukan:

- Informasi usang atau tidak sesuai kondisi aktual.
- Path, nama file, command, konfigurasi, versi, dan tautan yang salah.
- Fitur yang diklaim tersedia tetapi belum diimplementasikan.
- Fitur atau perubahan penting yang belum didokumentasikan.
- Petunjuk instalasi, konfigurasi, penggunaan, dan pengembangan yang tidak lagi berlaku.
- Bagian berulang, tidak jelas, atau tidak relevan.
- Contoh yang tidak sesuai dengan implementasi.
- Detail yang terlalu panjang dan lebih tepat berada di dokumentasi khusus.

Sebelum menulis:

1. Cocokkan klaim dengan source code dan konfigurasi repository yang sama.
2. Periksa path, file, command, dan script secara langsung.
3. Verifikasi versi dari manifest atau lockfile yang relevan.
4. Pastikan contoh perintah dapat dijalankan sesuai konfigurasi yang tersedia.
5. Pastikan tautan internal benar.
6. Gunakan dokumentasi resmi untuk informasi eksternal yang tidak dapat dipastikan dari repository.
7. Bedakan fitur yang sudah diterapkan, sedang dikerjakan, direncanakan, dan belum diketahui.

Jangan menyajikan rencana sebagai fitur yang sudah tersedia. Jangan mengarang informasi untuk melengkapi README.

## 5. Perbarui README di Semua Repository

Setelah inventarisasi dan audit selesai, perbarui setiap README target yang memang membutuhkan perubahan.

Panduan penulisan:

- Pertahankan tujuan dan identitas masing-masing repository.
- Gunakan bahasa yang konsisten dengan README atau preferensi pengguna.
- Jelaskan fungsi repository, fitur yang benar-benar tersedia, struktur penting, dan cara penggunaan/pengembangan yang relevan.
- Tulis instruksi konkret dan dapat dijalankan.
- Sertakan contoh hanya jika telah diverifikasi.
- Gunakan heading, daftar, tabel, dan blok kode seperlunya.
- Pertahankan informasi valid yang masih relevan.
- Koreksi atau hapus informasi lama yang terbukti salah.
- Hindari pengulangan, klaim promosi, dan detail implementasi berlebihan.
- Jangan menyalin README repository induk ke submodule.
- Jangan menyalin informasi satu submodule ke README submodule lain.
- Jangan menambahkan badge, statistik, atau status yang tidak dapat diverifikasi.

README setiap repository harus menggambarkan repository itu sendiri. Jika hubungan induk-submodule penting untuk dipahami pembaca, jelaskan hubungan tersebut secara singkat dan berdasarkan konfigurasi aktual.

Lakukan perubahan sekecil mungkin selama README sudah akurat, lengkap untuk tujuannya, dan mudah dipahami.

## 6. Batasan dan Penanganan Kendala

- Cakupan default meliputi repository utama dan seluruh submodule yang dapat diakses, secara rekursif.
- Jangan berhenti setelah memperbarui README repository utama.
- Jangan mengubah source code aplikasi, konfigurasi, manifest, workflow, atau script.
- Jangan mengubah `SKILL.md`, indeks skill, rules, command lain, atau prompt.
- Jangan membuat README baru tanpa permintaan eksplisit.
- Jangan mengubah file selain README target.
- Jangan menimpa perubahan pengguna yang belum disimpan.
- Jangan melakukan commit, push, merge, rebase, atau perpindahan branch.
- Jangan menjalankan build atau workflow otomatis.

Jika submodule belum diinisialisasi, jangan menjalankan update/init yang mengubah workspace tanpa izin. Catat path dan nama submodule tersebut sebagai belum dapat diperiksa.

Jika repository tidak dapat diakses, branch sumber tidak tersedia, README tidak ditemukan, atau perubahan lokal pengguna berisiko tertimpa:

- Jangan menebak isi README.
- Jangan menganggap pemeriksaan atau pembaruan berhasil.
- Lewati hanya repository/README yang terdampak.
- Lanjutkan repository lain yang aman untuk dikerjakan.
- Jelaskan kendala secara spesifik dalam laporan akhir.

Jika pembaruan README membutuhkan perubahan file lain, jelaskan kebutuhan tersebut dan tunggu instruksi pengguna.

## 7. Verifikasi Setelah Perubahan

Lakukan verifikasi untuk setiap repository secara terpisah:

1. Baca ulang README yang diperbarui.
2. Cocokkan path, nama file, command, versi, tautan, dan klaim dengan repository tersebut.
3. Pastikan instruksi tidak bertentangan dengan konfigurasi aktual.
4. Periksa format Markdown dan struktur heading.
5. Periksa diff pada repository tersebut.
6. Pastikan hanya README yang menjadi target mengalami perubahan.
7. Pastikan perubahan pengguna yang sudah ada tetap terjaga.

Setelah itu, lakukan pemeriksaan tingkat workspace:

- Pastikan seluruh submodule yang terdaftar sudah masuk inventarisasi.
- Pastikan submodule bertingkat ikut diperiksa.
- Pastikan tidak ada repository yang diam-diam terlewat.
- Laporkan repository yang berhasil, tidak memerlukan perubahan, atau terlewati kendala.

Jangan menyatakan semua README berhasil diperbarui jika masih ada repository yang belum dapat diperiksa.

## Laporan Akhir

**Cakupan pemeriksaan**

- Repository utama.
- Jumlah submodule dan submodule bertingkat.
- Daftar repository yang diperiksa beserta branch sumbernya.

**Hasil per repository**

Untuk setiap repository, laporkan:

- Nama dan path repository.
- Branch sumber yang digunakan.
- README target.
- Ringkasan masalah dan perubahan.
- Status: diperbarui, sudah sesuai/tidak perlu perubahan, atau terlewati beserta alasannya.

**Verifikasi**

- Hasil pemeriksaan isi, path, command, tautan, dan format.
- Hasil pemeriksaan diff per repository.
- Konfirmasi bahwa tidak ada file non-README yang diubah.

**Kendala**

- Submodule belum diinisialisasi.
- Repository atau branch tidak tersedia.
- README tidak ditemukan.
- Perubahan lokal yang memerlukan penanganan pengguna.

**Status keseluruhan**

- Berhasil: semua repository dalam cakupan dapat diperiksa dan seluruh README yang perlu diperbarui telah diperbarui serta diverifikasi.
- Sebagian: sebagian repository/README terlewati atau belum dapat diverifikasi.
- Tidak ada perubahan: semua README yang dapat diperiksa sudah sesuai dengan kondisi aktual.
