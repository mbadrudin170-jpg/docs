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

## Prosedur Wajib Saat Menemukan Diagnostic

1. Baca pesan diagnostic lengkap, nama tool, rule ID, file, nomor baris, severity, serta konteks kode terkait.
2. Periksa konfigurasi tool, versi linter/analyzer, versi dependency, dan cakupan rule yang menghasilkan diagnostic.
3. Telusuri implementasi di sekitar lokasi masalah, termasuk tipe data, pemanggil, alur kontrol, state, lifecycle, serta kontrak API bila relevan.
4. Periksa dokumentasi resmi rule/tool jika penyebab atau perbaikannya bergantung pada perilaku teknis tertentu.
5. Identifikasi akar masalah. Bedakan bug implementasi, tipe yang tidak akurat, validasi yang kurang, konfigurasi yang keliru, keterbatasan tool, dan kemungkinan false positive.
6. Perbaiki kode pada sumber masalah dengan perubahan paling kecil yang tetap benar, aman, dan sesuai arsitektur.
7. Pertahankan perilaku aplikasi, kontrak API, keselamatan tipe, dan validasi runtime. Jangan mengubah standar linter untuk menyesuaikan kode yang salah.
8. Jalankan kembali pemeriksaan yang relevan jika diizinkan dan aman. Bandingkan diagnostic awal dengan hasil terbaru.
9. Jika penyebab belum ditemukan atau pemeriksaan tidak dapat dijalankan, jangan menyembunyikan diagnostic. Laporkan kondisi sebenarnya dan pekerjaan yang masih diperlukan.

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

Sebelum menyatakan pekerjaan kode selesai:

1. Periksa seluruh diff, bukan hanya file yang menghasilkan diagnostic awal.
2. Identifikasi setiap baris suppression/disable/ignore baru atau yang diperluas. Periksa konteksnya agar string literal, dokumentasi, dan test fixture tidak keliru dianggap sebagai directive aktif.
3. Jika ditemukan directive aktif baru, pastikan ada persetujuan eksplisit pengguna yang mendahului perubahan dan mencakup rule serta lokasi tersebut. Tanpa bukti persetujuan, batalkan perubahan suppression dan perbaiki kode pada sumber masalah.
4. Periksa diff konfigurasi untuk memastikan tidak ada rule, severity, plugin, file coverage, ignore/exclude, atau perintah pemeriksaan yang dilemahkan.
5. Pastikan tidak ada penggunaan tipe tidak aman, cast paksa, atau penghapusan validasi yang hanya bertujuan menghilangkan diagnostic.
6. Jalankan linter, analyzer, dan type checker yang relevan sesuai aturan repository. Jangan menjalankan build jika dilarang oleh aturan proyek.
7. Jika tool tidak tersedia, permission ditolak, atau pemeriksaan gagal karena lingkungan, laporkan hambatan. Jangan mengklaim pemeriksaan lolos.

## Penanganan Suppression yang Sudah Ada

- Jangan menambah, memperluas, atau menyalin suppression yang sudah ada hanya karena ditemukan pada kode lama.
- Saat menyentuh kode yang memiliki suppression, baca alasan, rule ID, cakupan, dan bukti persetujuan yang tersedia.
- Jangan menghapus suppression lama secara membabi buta jika perubahan itu dapat mengubah perilaku pemeriksaan atau menimbulkan dampak luas. Laporkan suppression yang tidak memiliki alasan/persetujuan yang dapat diverifikasi dan usulkan penghapusannya melalui perbaikan kode.
- Jika pengguna meminta pembersihan suppression, telusuri akar masalah dan hapus setelah kode diperbaiki serta hasil pemeriksaan diverifikasi.

## Format Laporan

Untuk setiap diagnostic, laporkan:

- Tool dan rule ID.
- Pesan diagnostic dan lokasi file/baris.
- Akar masalah yang ditemukan.
- Perbaikan pada kode.
- Hasil pemeriksaan ulang.
- Hasil audit diff: suppression baru, perubahan konfigurasi, atau pelemahan cakupan pemeriksaan.
- Diagnostic yang masih tersisa beserta alasannya.

## Prinsip Utama

**Lebih baik melaporkan diagnostic yang belum terselesaikan daripada menyembunyikannya. Tugas agent adalah membuat kode memenuhi standar pemeriksaan, bukan membuat standar pemeriksaan mengalah pada kode.**
