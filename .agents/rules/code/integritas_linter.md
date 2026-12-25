# Integritas Linter dan Static Analysis

## Cakupan

Berlaku untuk semua repository, bahasa, framework, dan tool pemeriksaan (ESLint, TypeScript, Flutter Analyzer, Detekt, SwiftLint, Ruff, MyPy, dan sejenisnya).

## Larangan

1. Jangan menambahkan suppression/disable directive secara otomatis, memperluas ignore/exclude, menghapus rule/plugin, menurunkan severity, mengurangi cakupan pemeriksaan, atau mengubah perintah lint/typecheck/compiler.
2. Jangan menyamarkan diagnostic dengan `any`, cast paksa, menghapus validasi, fallback tidak aman, atau memindahkan kode ke file yang diabaikan.
3. Permintaan memperbaiki kode atau membuat linter lolos bukan persetujuan untuk suppression atau perubahan standar. Alasan teknis agent, false positive, generated code, dan kompatibilitas bukan persetujuan pengguna.

## Wajib membaca dokumentasi rule

Sebelum mendiagnosis atau memperbaiki diagnostic berbasis rule, baca dokumentasi resmi untuk setiap rule ID yang benar-benar muncul. Untuk ESLint: baca konfigurasi aktif, cocokkan ID persis dengan tautan rule yang terpasang, ambil dan baca halaman rule itu dengan `webfetch` atau pembaca halaman resmi lain. Jangan mengganti dokumentasi rule dengan indeks, dokumentasi umum, metadata, atau cuplikan pencarian. Terapkan hal yang sama pada linter lain. Jika halaman resmi tidak dapat dibaca setelah mencoba alat alternatif, hentikan diagnosis/perubahan untuk diagnostic tersebut dan laporkan ID, URL, serta kegagalan nyata.

## Prosedur diagnostic

Muat `.agents/skills/global/penanganan-linter/SKILL.md` dan ikuti prosedur diagnosis, perbaikan akar masalah, pemeriksaan ulang, audit diff, penanganan suppression lama, serta pelaporan. Sebelum mengubah kode, identifikasi tool, rule ID, pesan, lokasi, severity, konfigurasi, dan konteks. Pertahankan perilaku, kontrak API, keamanan tipe, dan validasi runtime. Jangan menebak dari pesan error saja.

## Pengecualian

Suppression hanya boleh dipertimbangkan jika false positive atau keterbatasan teknis terbukti, perbaikan kode dan alternatif aman telah ditelusuri, serta pengguna menyetujui suppression spesifik setelah menerima rule ID, pesan, lokasi, bukti, penyebab, alternatif, dan dampaknya. Setelah disetujui, batasi cakupan sekecil mungkin, beri alasan/rule ID bila didukung, dan catat kondisi penghapusannya. Tanpa persetujuan tersebut, jangan menerapkan suppression; laporkan diagnostic yang tersisa.

## Audit dan pelaporan

Audit seluruh diff suppression dan konfigurasi setelah edit; batalkan directive baru yang tidak disetujui dan perbaiki sumber masalah. Jalankan pemeriksaan relevan tanpa build terlarang. Jika tool tidak tersedia atau pemeriksaan gagal, laporkan dan jangan klaim lolos. Laporkan tool, rule ID, pesan, lokasi, akar masalah, perbaikan, hasil pemeriksaan, audit diff, serta diagnostic tersisa. Untuk suppression lama, periksa alasan, cakupan, dan bukti persetujuan; jangan menyalin atau menghapusnya secara membabi buta. Detail prosedur dan format laporan mengikuti skill di atas.

**Prinsip:** lebih baik melaporkan diagnostic yang belum selesai daripada menyembunyikannya.
