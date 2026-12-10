---
name: pencari-apk-referensi
description: Gunakan saat perlu mencari, membandingkan, dan menilai APK atau aplikasi Android sejenis sebagai referensi dari GitHub, F-Droid, dan APKPure, termasuk memeriksa source code, lisensi, status maintenance, dan kesesuaian fitur dengan proyek.
---

# Pencari APK Referensi

## Tujuan

Menstandarkan cara mencari aplikasi Android atau APK sejenis sebagai referensi fitur, perilaku, UI/UX, dan implementasi dari GitHub, F-Droid, dan APKPure, sebelum memutuskan mempelajari, mengadaptasi, atau membangun fitur sendiri. Skill ini berbeda dari `pencari-paket` yang berfokus pada paket npm/dependensi.

## Sumber

- GitHub: `site:github.com <topik> android` atau pencarian repository GitHub. Periksa README, source code, file lisensi, release, dan GitHub Issues pada https://github.com/<owner>/<repo>/issues.
- F-Droid: cari lewat pencarian web `site:f-droid.org <topik>` dan halaman paket https://f-droid.org/packages/<packageId>/ (periksa lisensi, anti-features, tautan source code, versi, dan status reproducible build pada halaman paket).
- APKPure: cari lewat pencarian web `site:apkpure.com <nama-aplikasi atau packageId>`. APKPure adalah mirror APK pihak ketiga, sehingga halamannya hanya dipakai sebagai petunjuk metadata, deskripsi fitur, dan tangkapan layar — bukan sumber kebenaran untuk keamanan atau lisensi.

## Format yang dipakai

Laporan hasil pencarian disusun per kandidat dengan kolom: nama aplikasi, `packageId`, sumber dan tautan, lisensi, pembaruan terakhir, fitur yang relevan, kelebihan, risiko/batasan, dan kesimpulan (dapat diterapkan, dapat diadaptasi, inspirasi, atau tidak relevan).

## Langkah

1. Tentukan kebutuhan referensi: fitur yang dicari, kategori aplikasi, framework/bahasa yang dapat diterima, lisensi yang boleh dipakai, dan apakah yang dibutuhkan source code, perilaku aplikasi, atau inspirasi UI/UX.
2. Turunkan kata kunci dalam bahasa Indonesia dan Inggris, sinonim fitur, serta nama `packageId` bila sudah diketahui.
3. Cari kandidat di ketiga sumber: GitHub untuk source code dan release resmi, F-Droid untuk aplikasi sumber terbuka yang terverifikasi kurasinya, dan APKPure untuk metadata aplikasi yang belum tentu ada di kedua sumber tersebut.
4. Gabungkan kandidat yang sama dari beberapa sumber menjadi satu entri berdasarkan `packageId`, nama developer, dan tautan source code yang sama.
5. Untuk tiap kandidat, periksa:
   - GitHub: README, lisensi, commit/release terakhir, jumlah dan isi open issues, instruksi build, dan ada tidaknya APK release resmi.
   - F-Droid: lisensi, anti-features, tautan source code cocok dengan repo GitHub, versi aplikasi, SDK minimum/target, dan pembaruan terakhir.
   - APKPure: nama developer dan `packageId` cocok dengan F-Droid/GitHub, versi dan tanggal pembaruan, serta tanda bahwa APK berasal dari pengembang resmi.
6. Lakukan pemeriksaan silang antar-sumber. Tandai kandidat yang `packageId`, developer, atau versinya tidak konsisten sebagai berisiko dan jangan rekomendasikan sebagai referensi utama.
7. Wajib cek GitHub Issues tiap kandidat: jumlah open issues, bug kritis yang belum terselesaikan (crash, memory leak, data loss, SIGABRT), dan issue terbaru. Kandidat dengan bug kritis terbuka masih boleh dicatat sebagai inspirasi, tetapi tidak direkomendasikan untuk diadopsi.
8. Klasifikasikan tiap kandidat menjadi dapat diterapkan, dapat diadaptasi, inspirasi, atau tidak relevan, lalu pilih satu rekomendasi utama dan alternatif bila ada.
9. Sajikan laporan sesuai format di atas. Sertakan tautan sumber untuk setiap kandidat dan nyatakan kandidat atau bagian yang belum sempat diperiksa beserta alasannya.
10. Jangan mengunduh, mengkloning, memasang, atau menjalankan APK/repository kandidat tanpa persetujuan eksplisit pengguna. Bila kandidat diadopsi, catat keputusannya di `MEMORI.md` melalui skill `memori` dengan menyertakan tautan sumbernya.

## Pemicu penggunaan

- Pengguna meminta pencarian APK atau aplikasi Android sejenis sebagai referensi.
- Pengguna ingin membandingkan aplikasi yang sudah ada di GitHub, F-Droid, atau APKPure.
- Pengguna membutuhkan inspirasi fitur, perilaku, arsitektur, atau UI/UX dari aplikasi Android lain.
- Pengguna ingin memeriksa apakah aplikasi yang ingin dibuat sudah memiliki pendahulu sumber terbuka.

## Yang tidak dilakukan

- Jangan hanya mengandalkan popularitas, jumlah unduhan, atau peringkat bintang sebagai bukti kualitas atau keamanan.
- Jangan menyalin source code, aset, atau data dari kandidat tanpa memeriksa lisensi dan syarat adaptasinya.
- Jangan menggunakan APKPure sebagai acuan lisensi, keamanan, atau keaslian APK.
- Jangan merekomendasikan APK hasil modifikasi, APK berbayar yang dibajak, atau APK yang melanggar lisensi/ketentuan pengembang aslinya.
- Jangan memakai `curl` untuk mengambil halaman sumber; gunakan `websearch` dan `webfetch`.
- Jangan menyatakan pencarian selesai atau kandidat aman bila source code, lisensi, atau issues-nya belum diperiksa.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam laporan.
2. Prioritas kepercayaan sumber: source code GitHub resmi dan F-Droid lebih tinggi daripada APKPure. APKPure hanya untuk penemuan metadata dan inspirasi.
3. Setiap kandidat wajib disertai tautan sumbernya, dan tautan GitHub Issues bila kandidat memiliki repository GitHub.
4. Lisensi wajib diperiksa sebelum kandidat direkomendasikan untuk adaptasi kode. Kandidat tanpa lisensi yang jelas atau dengan lisensi proprietary hanya boleh menjadi inspirasi perilaku/UI/UX.
5. `packageId` dan nama developer wajib dicocokkan antar-sumber; ketidakcocokan wajib dilaporkan sebagai risiko.
6. Perlakukan semua APK sebagai input tidak tepercaya. Jangan menjalankan atau memasang APK kandidat di perangkat utama; analisis harus dilakukan secara terisolasi bila memang diminta pengguna.
7. Jangan mengunduh, mengkloning, atau memasang kandidat tanpa persetujuan eksplisit pengguna.
8. Bedakan kandidat yang ditemukan dari hasil pembacaan nyata dengan kandidat yang belum terverifikasi, dan laporkan batasan pemeriksaannya.
