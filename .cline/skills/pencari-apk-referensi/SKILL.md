---
name: pencari-apk-referensi
description: Gunakan saat perlu mencari, membandingkan, dan menilai APK atau aplikasi Android sejenis sebagai referensi dari GitHub, F-Droid, dan APKPure, termasuk memeriksa source code, lisensi, status maintenance, dan kesesuaian fitur dengan proyek.
---

# Pencari APK Referensi

## Tujuan

Menstandarkan cara mencari aplikasi Android atau APK sejenis sebagai referensi fitur, perilaku, UI/UX, dan implementasi dari GitHub, F-Droid, dan APKPure, sebelum memutuskan mempelajari, mengadaptasi, atau membangun fitur sendiri. Skill ini berbeda dari `pencari-paket` yang berfokus pada paket npm/dependensi. Pencarian selalu dimulai dari profil repo aktif, sehingga kandidat yang dicari adalah APK yang mirip dengan proyek yang sedang dikerjakan, bukan APK populer secara generik.

## Profil repo aktif

Sebelum mencari, petakan repo aktif dari file aktualnya (bukan dari asumsi atau ringkasan lama):

- Identitas aplikasi: nama, slug, dan `packageId` Android dari `app.json`/`app.config.*` (Expo), `pubspec.yaml` dan konfigurasi Android (Flutter), atau `build.gradle` (native).
- Teknologi: framework dan versi utama dari `package.json`, `pubspec.yaml`, atau Gradle, termasuk arsitektur navigasi dan manajemen state yang terlihat dari struktur folder.
- Fitur utama: layar, tab, dan alur pengguna dari struktur folder aplikasi (mis. folder route) serta layanan/modul native lokal dan permission penting pada manifest/konfigurasi.
- Dependencies kunci: paket yang menentukan kategori aplikasi (mis. pemutar audio, media library, API streaming, database, jaringan).
- Kategori dan peran aplikasi: hiburan, utilitas, jaringan, produktivitas, dan sejenisnya, beserta pengguna target bila diketahui dari README atau konfigurasi.

Profil repo ini ditulis di awal laporan, lalu dipakai untuk menurunkan kata kunci pencarian dan kriteria penilaian kesamaan tiap kandidat. Jangan memasukkan isi profil satu repo tertentu ke dalam skill global ini; profil selalu dibuat baru dari repo yang sedang aktif.

## Sumber

- GitHub: `site:github.com <topik> android` atau pencarian repository GitHub. Periksa README, source code, file lisensi, release, dan GitHub Issues pada https://github.com/<owner>/<repo>/issues.
- F-Droid: cari lewat pencarian web `site:f-droid.org <topik>` dan halaman paket https://f-droid.org/packages/<packageId>/ (periksa lisensi, anti-features, versi, dan status reproducible build pada halaman paket). Dari halaman paket yang sama, salin tautan source code-nya — bila mengarah ke GitHub, tautan itulah link GitHub kandidat yang wajib ditampilkan dan bisa diklik di laporan.
- APKPure: cari lewat pencarian web `site:apkpure.com <nama-aplikasi atau packageId>`. APKPure adalah mirror APK pihak ketiga, sehingga halamannya hanya dipakai sebagai petunjuk metadata, deskripsi fitur, dan tangkapan layar — bukan sumber kebenaran untuk keamanan atau lisensi. Untuk kandidat dari APKPure, wajib lanjutkan pencarian repository GitHub resminya (mis. `site:github.com <packageId>` dan `site:github.com "<nama aplikasi>" <developer>`) dan tampilkan link GitHub-nya di laporan.

## Format yang dipakai

Laporan hasil pencarian diawali profil repo aktif (identitas aplikasi, teknologi, fitur utama, dependencies kunci, dan kategori), lalu disusun per kandidat dengan kolom: nama aplikasi, `packageId`, sumber dan tautan, **link GitHub (wajib, ditulis sebagai tautan Markdown yang bisa diklik, mis. `[Lihat di GitHub](https://github.com/<owner>/<repo>)`)**, lisensi, pembaruan terakhir, fitur yang relevan dan mirip dengan repo aktif, kelebihan, risiko/batasan, perbedaan dari repo aktif, dan kesimpulan (dapat diterapkan, dapat diadaptasi, inspirasi, atau tidak relevan). Kandidat dari F-Droid dan APKPure selalu mengisi kolom link GitHub bila repo GitHub resminya ditemukan; bila tidak ditemukan, kolom tersebut diisi teks `tidak ditemukan repo GitHub resmi` beserta penjelasan pencarian yang sudah dilakukan.

## Langkah

1. Buat profil repo aktif sesuai bagian Profil repo aktif, lalu tentukan kebutuhan referensi dari profil tersebut: fitur yang dicari, kategori aplikasi, framework/bahasa yang dapat diterima, lisensi yang boleh dipakai, dan apakah yang dibutuhkan source code, perilaku aplikasi, atau inspirasi UI/UX.
2. Turunkan kata kunci pencarian dari profil repo aktif dalam bahasa Indonesia dan Inggris: nama fitur dan sinonimnya, kategori aplikasi, nama teknologi/framework, dependencies kunci, serta kategori `packageId`. Contoh pola query: `site:f-droid.org <fitur>`, `site:github.com <fitur> android <framework>`, dan `site:apkpure.com <nama aplikasi sejenis atau packageId>`. Query generik tanpa kata kunci dari profil repo aktif tidak dipakai.
3. Cari kandidat di ketiga sumber: GitHub untuk source code dan release resmi, F-Droid untuk aplikasi sumber terbuka yang terverifikasi kurasinya, dan APKPure untuk metadata aplikasi yang belum tentu ada di kedua sumber tersebut.
4. Gabungkan kandidat yang sama dari beberapa sumber menjadi satu entri berdasarkan `packageId`, nama developer, dan tautan source code yang sama.
5. Untuk tiap kandidat, periksa:
   - GitHub: README, lisensi, commit/release terakhir, jumlah dan isi open issues, instruksi build, dan ada tidaknya APK release resmi.
   - F-Droid: lisensi, anti-features, versi aplikasi, SDK minimum/target, dan pembaruan terakhir. Salin tautan source code dari halaman paket F-Droid; bila tautan itu mengarah ke GitHub, pakai tautan tersebut sebagai link GitHub kandidat. Bila source code resmi berada di luar GitHub (mis. GitLab/Codeberg), tampilkan tautan source code resminya dan nyatakan bahwa kandidat ini tidak memiliki repo GitHub resmi.
   - APKPure: nama developer dan `packageId` cocok dengan F-Droid/GitHub, versi dan tanggal pembaruan, serta tanda bahwa APK berasal dari pengembang resmi. Wajib lanjutkan pencarian repo GitHub resmi kandidat berdasarkan `packageId` dan nama developer di APKPure, lalu verifikasi kecocokannya sebelum link GitHub ditampilkan.
6. Lakukan pemeriksaan silang antar-sumber, termasuk mencocokkan link GitHub kandidat dari F-Droid/APKPure dengan repo GitHub resminya (cocokkan `packageId` pada konfigurasi build repo, mis. `applicationId`/`package` di `build.gradle` atau `app.json`, dan nama developer/penerbitnya). Tandai kandidat yang `packageId`, developer, versi, atau link GitHub-nya tidak konsisten sebagai berisiko dan jangan rekomendasikan sebagai referensi utama.
7. Wajib cek GitHub Issues tiap kandidat: jumlah open issues, bug kritis yang belum terselesaikan (crash, memory leak, data loss, SIGABRT), dan issue terbaru. Kandidat dengan bug kritis terbuka masih boleh dicatat sebagai inspirasi, tetapi tidak direkomendasikan untuk diadopsi.
8. Bandingkan tiap kandidat dengan profil repo aktif (kecocokan fitur utama, kategori, teknologi, lisensi, dan status maintenance), lalu klasifikasikan menjadi dapat diterapkan, dapat diadaptasi, inspirasi, atau tidak relevan. Pilih satu rekomendasi utama yang paling mirip dengan repo aktif dan alternatif bila ada, serta jelaskan perbedaan utamanya dari repo aktif.
9. Sajikan laporan sesuai format di atas. Sertakan tautan sumber untuk setiap kandidat dan link GitHub yang bisa diklik untuk kandidat dari F-Droid dan APKPure. Nyatakan kandidat atau bagian yang belum sempat diperiksa beserta alasannya, termasuk bila repo GitHub resmi kandidat tidak ditemukan setelah pencarian.
10. Jangan mengunduh, mengkloning, memasang, atau menjalankan APK/repository kandidat tanpa persetujuan eksplisit pengguna. Bila kandidat diadopsi, catat keputusannya di `MEMORI.md` melalui skill `memori` dengan menyertakan tautan sumbernya.

## Pemicu penggunaan

- Pengguna meminta pencarian APK atau aplikasi Android sejenis sebagai referensi.
- Pengguna meminta APK yang sama atau mirip dengan repo/proyek yang sedang dikerjakan saat ini.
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
- Jangan mengarang URL GitHub (mis. `https://github.com/<owner>/<repo>` dari tebakan nama aplikasi) tanpa bukti tautan source code F-Droid atau kecocokan `packageId` dan developer pada repo GitHub tersebut.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam laporan.
2. Prioritas kepercayaan sumber: source code GitHub resmi dan F-Droid lebih tinggi daripada APKPure. APKPure hanya untuk penemuan metadata dan inspirasi.
3. Setiap kandidat wajib disertai tautan sumbernya, dan tautan GitHub Issues bila kandidat memiliki repository GitHub.
4. Lisensi wajib diperiksa sebelum kandidat direkomendasikan untuk adaptasi kode. Kandidat tanpa lisensi yang jelas atau dengan lisensi proprietary hanya boleh menjadi inspirasi perilaku/UI/UX.
5. `packageId` dan nama developer wajib dicocokkan antar-sumber; ketidakcocokan wajib dilaporkan sebagai risiko.
6. Perlakukan semua APK sebagai input tidak tepercaya. Jangan menjalankan atau memasang APK kandidat di perangkat utama; analisis harus dilakukan secara terisolasi bila memang diminta pengguna.
7. Jangan mengunduh, mengkloning, atau memasang kandidat tanpa persetujuan eksplisit pengguna.
8. Bedakan kandidat yang ditemukan dari hasil pembacaan nyata dengan kandidat yang belum terverifikasi, dan laporkan batasan pemeriksaannya.
9. Pencarian wajib berbasis profil repo aktif yang diambil dari file aktual repo saat itu. Dilarang melakukan pencarian APK generik tanpa profil, dan dilarang mengarang fitur repo dari memori lama bila file aktualnya berbeda.
10. Setiap kandidat yang berasal dari F-Droid wajib disertai link GitHub yang diambil dari tautan source code pada halaman paket F-Droid-nya, dan setiap kandidat dari APKPure wajib dicarikan link GitHub resmi yang terverifikasi kecocokan `packageId` dan developernya. Link GitHub wajib ditulis sebagai tautan Markdown yang bisa diklik di laporan. Bila repo GitHub resmi tidak ditemukan atau source code resmi berada di luar GitHub, nyatakan secara eksplisit beserta tautan source code resminya — jangan membuat URL GitHub tebakan.
