# Integritas Linter dan Static Analysis

## Tujuan

Menjaga agar linter, analyzer, formatter, compiler, dan type checker benar-benar digunakan untuk meningkatkan kualitas kode. Agent harus memperbaiki penyebab diagnostic pada kode, bukan menyembunyikannya agar pemeriksaan terlihat lolos.

## Cakupan

Aturan ini wajib berlaku untuk seluruh repository, bahasa, framework, platform, dan tool pemeriksaan yang digunakan, termasuk ESLint, TypeScript, Dart/Flutter Analyzer, Kotlin lint/Detekt, SwiftLint, Pylint, Ruff, MyPy, dan tool sejenis.

## Larangan Mutlak: Jangan Membungkam Diagnostic

1. **Jangan menambahkan suppression atau disable directive secara otomatis.** Contohnya `// eslint-disable`, `// eslint-disable-next-line`, `/* eslint-disable */`, `@ts-ignore`, `@ts-nocheck`, `tslint:disable`, `// ignore:`, `ignore_for_file`, `@Suppress`, `# noqa`, `# type: ignore`, `swiftlint:disable`, serta mekanisme suppression lain yang setara.
2. Jangan memperluas `ignore`, `exclude`, `overrides`, suppression, atau daftar file yang dikecualikan untuk melewati diagnostic yang seharusnya diperiksa.
3. Jangan menghapus rule, menurunkan severity, menonaktifkan plugin, mengurangi cakupan pemeriksaan, mengubah perintah lint/typecheck, atau mengubah konfigurasi compiler agar masalah menghilang.
4. Jangan mengganti suppression dengan cara lain yang memiliki efek sama, seperti mengubah tipe menjadi `any`, memakai type assertion/cast paksa, menghapus validasi, menambahkan fallback yang tidak aman, atau memindahkan kode ke file yang di-ignore.
5. Jangan menganggap permintaan "perbaiki lint", "buat linter lolos", atau izin mengedit kode sebagai persetujuan untuk memakai suppression atau mengubah standar pemeriksaan.
6. Alasan teknis yang dibuat agent sendiri **bukan persetujuan pengguna**. False positive, keterbatasan API, kode generated, dan alasan kompatibilitas tetap harus dibuktikan dan diajukan kepada pengguna sebelum suppression diterapkan.



### Wajib Membaca Dokumentasi Resmi Rule

Setiap kali diagnostic berasal dari rule tertentu (termasuk ESLint dan plugin-nya), agent **wajib membaca isi dokumentasi resmi rule tersebut sebelum menyimpulkan penyebab atau memilih perbaikan**. Untuk ESLint, lakukan urutan berikut:

1. Baca konfigurasi ESLint yang berlaku pada repository aktif (`eslint.config.js` atau `.eslintrc.*`) dan ambil `rule ID` persis dari diagnostic.
2. Cocokkan `rule ID` dengan deklarasi pada konfigurasi, lalu ambil hanya tautan yang dipasangkan dengan rule tersebut. Jangan membuka tautan rule lain, halaman indeks rules, atau dokumentasi umum.
3. **Ambil isi halaman dokumentasi dengan tool `webfetch` Kilo Code** menggunakan URL yang ditemukan. Jangan menganggap komentar URL, hasil `websearch`, cuplikan pencarian, judul halaman, atau sekadar membuka tautan sebagai bukti bahwa dokumentasinya sudah dibaca.
4. Baca isi halaman hasil `webfetch`, khususnya tujuan rule, kondisi pemicu, opsi, contoh, dan batasannya. Gunakan informasi itu untuk membandingkan diagnostic dengan konfigurasi efektif dan kode.
5. Jika satu pemeriksaan menghasilkan beberapa `rule ID`, lakukan pengambilan dan pembacaan hanya untuk tautan masing-masing rule yang benar-benar muncul, satu kali per rule.
6. Jika tautan rule pemicu belum ada, cari halaman resmi khusus berdasarkan nama tool/plugin dan `rule ID`, ambil serta baca isi halaman tersebut, lalu usulkan penambahan tautannya pada konfigurasi. Jangan memakai halaman indeks sebagai pengganti dokumentasi rule.
7. Jika `webfetch` gagal atau tidak tersedia, coba alat pembaca halaman web resmi lain yang tersedia. Jika isi dokumentasi tetap tidak dapat diambil, **hentikan diagnosis dan perubahan untuk diagnostic tersebut**; laporkan `rule ID`, URL, serta kegagalan akses yang nyata. Jangan menebak perbaikan dari pesan error atau ingatan.
8. Untuk linter selain ESLint, terapkan kewajiban pengambilan dan pembacaan isi dokumentasi resmi yang sama berdasarkan nama tool/plugin dan `rule ID`.

Kewajiban ini berlaku bagi Kilo Code maupun ChatGPT. ChatGPT menggunakan alat penelusuran web yang tersedia untuk mengambil isi halaman, bukan hanya cuplikan hasil pencarian. Agent dilarang menganalisis akar masalah, memilih perbaikan, atau mengedit kode sebelum isi dokumentasi rule pemicu berhasil diambil dan dibaca pada sesi tersebut.

## Prosedur Saat Menemukan Diagnostic

Setiap kali linter, analyzer, formatter, compiler, atau type checker melaporkan diagnostic, muat skill `.agents/skills/global/penanganan-linter/SKILL.md` dan ikuti prosedur diagnosis akar masalah, perbaikan pada sumber masalah, pemeriksaan ulang, audit diff, penanganan suppression lama, dan format laporannya. Untuk diagnostic ESLint, selesaikan terlebih dahulu gerbang pengambilan serta pembacaan dokumentasi pada bagian **Wajib Membaca Dokumentasi Resmi Rule** sebelum diagnosis dimulai. Aturan ini tetap menjadi pemilik larangan membungkam diagnostic, syarat persetujuan eksplisit, dan kewajiban audit; skill tersebut tidak boleh melonggarkannya.

Sebelum mengubah implementasi, identifikasi nama tool, rule ID, pesan diagnostic, file, nomor baris, severity, konfigurasi, dan konteks kode terkait. Perbaiki penyebab pada kode sambil mempertahankan perilaku aplikasi, kontrak API, keselamatan tipe, dan validasi runtime. Jika penyebab belum ditemukan atau pemeriksaan yang relevan tidak dapat dijalankan, laporkan kondisi sebenarnya dan pekerjaan yang masih diperlukan; jangan menyembunyikan diagnostic.

## Pengecualian Hanya dengan Persetujuan Eksplisit

Suppression bukan solusi normal dan tidak boleh diputuskan sendiri oleh agent. Pengecualian hanya dapat dipertimbangkan apabila seluruh syarat berikut terpenuhi:

- Diagnostic terbukti false positive atau tidak dapat dihindari karena batasan teknis yang dapat diverifikasi.
- Perbaikan pada kode yang benar telah ditelusuri dan alternatif yang aman telah dievaluasi.
- Agent telah menyampaikan rule ID, pesan diagnostic, lokasi, bukti, penyebab, alternatif yang dicoba, dan dampak suppression.
- **Pengguna memberikan persetujuan eksplisit terhadap suppression yang spesifik tersebut sebelum perubahan dilakukan.** Persetujuan untuk tugas lain atau persetujuan umum memperbaiki kode tidak berlaku.

Setelah disetujui:

1. Gunakan pengecualian paling sempit: rule, simbol, baris, atau file yang benar-benar diperlukan.
2. Sertakan rule ID dan alasan teknis yang dapat diverifikasi pada komentar, jika mekanisme tool mendukungnya.
3. Jangan menonaktifkan rule secara global bila pengecualian lokal sudah cukup.
4. Catat risiko dan kondisi untuk menghapus pengecualian ketika penyebabnya tidak berlaku lagi.
5. Laporkan bahwa suppression diterapkan atas persetujuan pengguna, lengkap dengan lokasinya.

Jika persetujuan belum diberikan, **jangan menambahkan suppression**. Biarkan diagnostic tetap terlihat dan laporkan kepada pengguna.

## Audit Wajib Setelah Mengedit

Sebelum menyatakan pekerjaan kode selesai, agent wajib mengaudit seluruh diff suppression baru atau yang diperluas serta perubahan konfigurasi yang melemahkan pemeriksaan, lalu menjalankan pemeriksaan ulang sesuai prosedur pada skill `.agents/skills/global/penanganan-linter/SKILL.md`. Tanpa persetujuan eksplisit pengguna yang mendahului perubahan, directive aktif baru harus dibatalkan dan kode diperbaiki pada sumber masalah. Jalankan linter, analyzer, dan type checker yang relevan sesuai aturan repository tanpa menjalankan build yang dilarang; bila tool tidak tersedia atau pemeriksaan gagal karena lingkungan, laporkan hambatan dan jangan mengklaim pemeriksaan lolos. Detail langkah audit diff, penanganan suppression lama, dan format laporan berada pada skill tersebut.

## Penanganan Suppression yang Sudah Ada dan Format Laporan

Penanganan suppression lama dan format laporan untuk setiap diagnostic mengikuti skill `.agents/skills/global/penanganan-linter/SKILL.md`. Kewajiban yang tetap berada pada aturan ini adalah tidak menambah, memperluas, atau menyalin suppression lama hanya karena ditemukan pada kode lama; membaca alasan, rule ID, cakupan, dan bukti persetujuan suppression sebelum menyentuhnya; tidak menghapus suppression lama secara membabi buta; melaporkan suppression yang tidak memiliki alasan atau persetujuan yang dapat diverifikasi; dan melaporkan tool, rule ID, pesan diagnostic, lokasi file/baris, akar masalah, perbaikan pada kode, hasil pemeriksaan ulang, hasil audit diff, serta diagnostic yang masih tersisa beserta alasannya.

## Prinsip Utama

**Lebih baik melaporkan diagnostic yang belum terselesaikan daripada menyembunyikannya. Tugas agent adalah membuat kode memenuhi standar pemeriksaan, bukan membuat standar pemeriksaan mengalah pada kode.**
