---
name: penanganan-linter
description: Gunakan saat linter, analyzer, formatter, compiler, atau type checker melaporkan diagnostic pada kode, termasuk urutan diagnosis akar masalah, perbaikan pada sumber, audit diff suppression dan konfigurasi, penanganan suppression lama, dan format laporan hasil pemeriksaan ulang.
---

# Penanganan Linter

## Tujuan

Menangani diagnostic dari linter, analyzer, formatter, compiler, dan type checker secara sistematis pada semua repository, bahasa, framework, platform, dan tool pemeriksaan, termasuk ESLint, TypeScript, Dart/Flutter Analyzer, Kotlin lint/Detekt, SwiftLint, Pylint, Ruff, MyPy, dan tool sejenis.

Larangan membungkam diagnostic, syarat persetujuan eksplisit pengguna untuk pengecualian, dan kewajiban audit sebelum pekerjaan dinyatakan selesai berada pada aturan `.agents/rules/integritas_linter.md`; skill ini adalah pemilik prosedur diagnosis, audit, dan pelaporannya. Skill ini tidak melonggarkan aturan tersebut dan tidak menggantikan skill khusus tool tertentu, misalnya `panduan-eslint` untuk konfigurasi ESLint v10 flat config TypeScript/React Native Expo.

## Langkah

### 1. Diagnosis diagnostic

Untuk setiap diagnostic, baca pesan lengkap, nama tool, rule ID, file, nomor baris, severity, dan konteks kode terkait. Periksa konfigurasi tool, versi linter/analyzer, versi dependency, dan cakupan rule yang menghasilkan diagnostic. Telusuri implementasi di sekitar lokasi masalah, termasuk tipe data, pemanggil, alur kontrol, state, lifecycle, dan kontrak API bila relevan.

Periksa dokumentasi resmi rule atau tool bila penyebab maupun perbaikannya bergantung pada perilaku teknis tertentu. Identifikasi akar masalah dan bedakan bug implementasi, tipe yang tidak akurat, validasi yang kurang, konfigurasi yang keliru, keterbatasan tool, dan kemungkinan false positive. Jangan menebak penyebab hanya dari nama rule atau satu baris pesan error.



### Wajib Membaca Hanya Dokumentasi Rule yang Menghasilkan Diagnostic

Untuk setiap diagnostic ESLint, Kilo Code dan ChatGPT wajib melakukan urutan berikut sebelum menganalisis akar masalah atau memilih perbaikan:

1. Baca file konfigurasi ESLint yang berlaku pada repository aktif, utamanya `eslint.config.js` atau `.eslintrc.*`, untuk mengetahui rule yang aktif dan tautan dokumentasi yang dipasangkan dengannya. Jangan mengasumsikan konfigurasi repository lain berlaku.
2. Ambil rule ID persis dari diagnostic. Cocokkan dengan deklarasi rule pada file konfigurasi tersebut.
3. Cocokkan `rule ID` dengan deklarasi rule dan ambil hanya URL yang dipasangkan dengan rule pemicu. Jangan membuka tautan rule lain, halaman indeks rules, atau dokumentasi umum.
4. Untuk Kilo Code, jalankan tool `webfetch` menggunakan URL tersebut dan baca isi halaman yang dikembalikan. Untuk ChatGPT, gunakan alat penelusuran web yang tersedia untuk mengambil isi halaman. Membaca komentar URL, hasil `websearch`, cuplikan pencarian, judul halaman, atau sekadar membuka tautan tanpa membaca isi halaman **tidak memenuhi** langkah ini.
5. Baca bagian dokumentasi yang menjelaskan tujuan rule, kondisi pemicu, opsi, contoh, dan batasannya. Cocokkan dengan diagnostic, konfigurasi efektif, versi plugin, serta kode. Jika satu proses lint menghasilkan beberapa `rule ID`, ambil dan baca hanya halaman untuk rule yang benar-benar muncul, masing-masing satu kali.
6. Jika tautan untuk rule tersebut tidak ada, cari dokumentasi resmi khusus berdasarkan nama tool/plugin dan `rule ID`, lalu ambil dan baca isi halaman itu sebelum diagnosis. Usulkan penambahan tautan pada konfigurasi; jangan menggantinya dengan halaman indeks.
7. Jika `webfetch` gagal atau tidak tersedia, coba alat pembaca halaman web resmi lain yang tersedia. Jika isi halaman tetap tidak dapat diambil, hentikan diagnosis dan perubahan untuk diagnostic tersebut, lalu laporkan `rule ID`, URL, serta error akses yang nyata. Jangan menebak penyebab atau perbaikan dari pesan diagnostic maupun ingatan.
8. Jika halaman dokumentasi khusus tidak tersedia tetapi referensi resmi terdekat dapat diambil, baca referensi tersebut dan nyatakan keterbatasannya.

Jangan menganalisis, memilih perbaikan, atau mengedit kode untuk diagnostic ESLint sebelum isi dokumentasi yang sesuai berhasil diambil dan dibaca pada sesi tersebut. Kewajiban ini hanya berlaku pada rule yang benar-benar menyebabkan diagnostic, bukan semua rule yang dikonfigurasi.

### 2. Perbaikan pada sumber masalah

Perbaiki kode pada sumber masalah dengan perubahan paling kecil yang tetap benar, aman, dan sesuai arsitektur serta standar proyek. Pertahankan perilaku aplikasi, kontrak API, keselamatan tipe, dan validasi runtime. Jangan mengubah standar linter untuk menyesuaikan kode yang salah.

Jalankan kembali pemeriksaan yang relevan bila diizinkan dan aman, lalu bandingkan diagnostic awal dengan hasil terbaru. Jika penyebab belum ditemukan atau pemeriksaan tidak dapat dijalankan, laporkan kondisi sebenarnya dan pekerjaan yang masih diperlukan; jangan menyembunyikan diagnostic.

### 3. Audit diff sebelum pekerjaan dinyatakan selesai

Sebelum menyatakan pekerjaan kode selesai, periksa seluruh diff, bukan hanya file yang menghasilkan diagnostic awal:

1. Identifikasi setiap baris suppression, disable directive, atau perubahan ignore/exclude baru atau yang diperluas; periksa konteksnya agar string literal, dokumentasi, dan test fixture tidak keliru dianggap directive aktif.
2. Jika ditemukan directive aktif baru, pastikan ada persetujuan eksplisit pengguna yang mendahului perubahan dan mencakup rule serta lokasi tersebut. Tanpa bukti persetujuan, batalkan perubahan suppression dan perbaiki kode pada sumber masalah.
3. Periksa diff konfigurasi untuk memastikan tidak ada rule yang dihapus, severity yang diturunkan, plugin yang dinonaktifkan, cakupan file yang dikurangi, perintah pemeriksaan yang diubah, atau konfigurasi compiler yang dilemahkan.
4. Pastikan tidak ada penggunaan tipe tidak aman, cast paksa, penghapusan validasi, fallback tidak aman, atau pemindahan kode ke file yang di-ignore yang hanya bertujuan menghilangkan diagnostic.
5. Jalankan linter, analyzer, dan type checker yang relevan sesuai aturan repository. Jangan menjalankan build bila dilarang oleh aturan proyek.
6. Jika tool tidak tersedia, permission ditolak, atau pemeriksaan gagal karena lingkungan, laporkan hambatan tersebut. Jangan mengklaim pemeriksaan lolos.

### 4. Penanganan suppression yang sudah ada

Jangan menambah, memperluas, atau menyalin suppression yang sudah ada hanya karena ditemukan pada kode lama. Saat menyentuh kode yang memiliki suppression, baca alasan, rule ID, cakupan, dan bukti persetujuan yang tersedia.

Jangan menghapus suppression lama secara membabi buta bila perubahan itu dapat mengubah perilaku pemeriksaan atau menimbulkan dampak luas. Laporkan suppression yang tidak memiliki alasan atau persetujuan yang dapat diverifikasi dan usulkan penghapusannya melalui perbaikan kode. Jika pengguna meminta pembersihan suppression, telusuri akar masalah dan hapus setelah kode diperbaiki serta hasil pemeriksaan diverifikasi.

### 5. Format laporan

Untuk setiap diagnostic, laporkan tool dan rule ID, pesan diagnostic dan lokasi file/baris, akar masalah, perbaikan pada kode, hasil pemeriksaan ulang, hasil audit diff berupa suppression baru, perubahan konfigurasi, atau pelemahan cakupan pemeriksaan, serta diagnostic yang masih tersisa beserta alasannya. Laporkan juga file konfigurasi linter yang diperiksa dan apakah ada perubahan.

## Pemicu penggunaan

- Linter, analyzer, formatter, compiler, atau type checker melaporkan error, warning, atau diagnostic lain.
- Pengguna meminta perbaikan lint, typecheck, atau analisis statis.
- Pekerjaan kode menyentuh berkas yang memiliki suppression lama atau memerlukan audit diff sebelum selesai.
- Diperlukan evaluasi apakah suatu diagnostic adalah bug kode, kesalahan konfigurasi, keterbatasan tool, atau false positive yang terbukti.

## Yang tidak dilakukan

- Jangan menambahkan suppression atau disable directive secara otomatis, dan jangan memperluas ignore, exclude, overrides, atau daftar file yang dikecualikan untuk melewati diagnostic.
- Jangan menghapus rule, menurunkan severity, menonaktifkan plugin, mengurangi cakupan pemeriksaan, mengubah perintah lint/typecheck, atau mengubah konfigurasi compiler agar masalah menghilang.
- Jangan mengganti suppression dengan cara berefek sama, seperti mengubah tipe menjadi `any`, memakai type assertion atau cast paksa, menghapus validasi, menambah fallback tidak aman, atau memindahkan kode ke file yang di-ignore.
- Jangan menganggap permintaan “perbaiki lint”, “buat linter lolos”, atau izin mengedit kode sebagai persetujuan suppression atau perubahan standar pemeriksaan.
- Jangan membuat alasan teknis sendiri sebagai pengganti persetujuan pengguna. False positive, keterbatasan API, kode hasil generate, dan alasan kompatibilitas tetap harus dibuktikan dan diajukan kepada pengguna sebelum suppression diterapkan.
- Jangan mengklaim pemeriksaan berhasil hanya karena jumlah diagnostic berkurang atau tool tidak dapat dijalankan.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia untuk penjelasan dan laporan.
2. Larangan mutlak, syarat pengecualian, dan kewajiban persetujuan eksplisit pengguna mengikuti `.agents/rules/integritas_linter.md`; skill ini tidak boleh melonggarkannya.
3. Identifikasi nama tool, rule ID, pesan diagnostic, lokasi, dan penyebab sebelum mengubah implementasi.
4. Perbaiki sumber masalah pada kode dengan pendekatan yang sesuai bahasa, framework, API, dan arsitektur proyek.
5. Pertahankan perilaku aplikasi, kontrak API, keamanan tipe, dan maksud implementasi saat memperbaiki pelanggaran.
6. Audit seluruh diff dari suppression baru atau yang diperluas serta perubahan konfigurasi yang mengurangi cakupan pemeriksaan; setiap pengecualian wajib memiliki persetujuan eksplisit yang mendahului perubahan dan dibatasi pada rule, simbol, baris, atau file paling sempit yang diperlukan, disertai rule ID dan alasan teknis bila mekanisme tool mendukungnya.
7. Jalankan kembali pemeriksaan yang relevan sesuai aturan repository dan pastikan tidak ada regresi baru; bila pemeriksaan tidak dapat dijalankan, laporkan hambatan dan diagnostic yang belum terselesaikan beserta alasannya.
8. Sertakan referensi path file dan nomor baris sebagai teks biasa sesuai aturan referensi file dan nomor baris di `.agents/rules/lainnya.md`.

## Checklist

- [ ] Pesan diagnostic lengkap, rule ID, konfigurasi, versi tool, dan konteks kode sudah diperiksa.
- [ ] Akar masalah sudah diidentifikasi sebelum perbaikan dipilih.
- [ ] Perbaikan dilakukan pada sumber masalah tanpa melemahkan standar pemeriksaan.
- [ ] Audit diff memastikan tidak ada suppression atau pelemahan konfigurasi tanpa persetujuan eksplisit yang mendahului.
- [ ] Pemeriksaan relevan sudah dijalankan ulang atau hambatannya dilaporkan secara jujur.
- [ ] Laporan mencantumkan diagnostic yang tersisa beserta alasannya.
