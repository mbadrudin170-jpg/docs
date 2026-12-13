# Aturan Penamaan dan Pembaruan Judul Sesi

## Tujuan

Menjaga judul sesi Kilo Code tetap menggambarkan pekerjaan utama yang sedang aktif, bukan judul awal yang generik atau topik lama. Perubahan fokus utama harus segera dikenali agar judul tidak tertinggal.

## Cakupan

Berlaku untuk seluruh sesi Kilo Code dan semua repository. Aturan ini mengatur pemilihan judul serta penggunaan mekanisme rename yang benar-benar tersedia pada antarmuka yang sedang digunakan.

## Aturan

1. Setelah tujuan utama diketahui, evaluasi apakah judul sesi menggambarkan pekerjaan tersebut. Jangan membiarkan judul generik seperti `Greeting`, `New Task`, atau judul lama yang tidak lagi relevan.
2. Evaluasi kembali judul ketika pengguna memulai pekerjaan mandiri yang berbeda, berpindah proyek, atau secara eksplisit mengganti fokus. Jangan menunggu pengguna mengingatkan.
3. Gunakan topik utama yang sedang aktif, bukan setiap pertanyaan terakhir. Klarifikasi, pertanyaan sampingan, dan detail teknis yang masih mendukung pekerjaan yang sama tidak memerlukan perubahan judul.
4. Jika pengguna kembali ke pekerjaan lama, gunakan judul yang paling tepat untuk pekerjaan yang kini dilanjutkan.
5. Tentukan satu judul baru yang spesifik sebelum menjalankan mekanisme rename. Gunakan bahasa Indonesia, sekitar 2–7 kata, dan utamakan nama proyek, fitur, atau hasil kerja.
6. Jangan mengganti judul berulang kali untuk variasi kecil dari pekerjaan yang sama.
7. Jangan menyatakan judul sudah berubah sebelum mekanisme rename mengonfirmasi keberhasilan.

## Mekanisme Rename Berdasarkan Antarmuka

### Kilo Code VS Code Extension

1. Dokumentasi Kilo Code untuk ekstensi VS Code menyediakan penggantian judul melalui UI: klik dua kali judul sesi di bagian atas chat, ubah teks, lalu tekan Enter atau klik di luar kolom. Sesi lokal juga dapat diubah melalui tombol edit atau menu konteks di History.
2. Fungsi rename internal ekstensi yang dipakai UI bukan otomatis merupakan tool yang dapat dipanggil oleh model. Jangan menganggap keberadaan fungsi atau pesan internal seperti `renameSession` sebagai izin atau kemampuan bagi agen untuk memanggilnya.
3. Gunakan rename otomatis hanya jika runtime saat ini benar-benar menyediakan tool/action yang dapat dipanggil agen untuk mengubah judul sesi aktif. Pastikan tool tersebut terlihat pada daftar tool yang tersedia atau didokumentasikan secara eksplisit untuk agen.
4. Jika tidak ada tool/action yang dapat dipanggil agen, jangan mencoba memanipulasi webview, database sesi, file internal ekstensi, endpoint privat, atau mekanisme tersembunyi.
5. Dalam kondisi tersebut, segera berikan satu usulan judul yang siap dipakai dan instruksi manual yang singkat: klik dua kali judul sesi di bagian atas chat, ganti dengan judul usulan, lalu tekan Enter. Alternatifnya, ubah dari History melalui tombol edit atau menu konteks.
6. Jangan hanya mencantumkan usulan judul di laporan kesiapan tanpa menjelaskan bahwa perubahan harus dilakukan melalui UI apabila rename otomatis tidak tersedia.
7. Jika mekanisme rename otomatis kelak tersedia, gunakan mekanisme resmi tersebut dan verifikasi bahwa judul aktif benar-benar berubah. Setelah berhasil, jangan meminta pengguna mengubahnya secara manual.

## Kriteria Pergantian Topik

Anggap topik utama berganti apabila satu atau lebih kondisi berikut terjadi:

- Pengguna mulai mengerjakan proyek atau repository lain sebagai pekerjaan utama, bukan sekadar referensi.
- Tujuan berubah menjadi tugas mandiri yang berbeda dan membutuhkan rangkaian pekerjaan tersendiri.
- Fokus berpindah ke fitur, masalah, atau hasil akhir lain yang tidak lagi menjadi bagian dari pekerjaan sebelumnya.
- Pengguna secara eksplisit meminta mengganti fokus pembahasan.

Jangan anggap topik berganti hanya karena pembahasan mencakup detail implementasi, debugging lanjutan, klarifikasi, atau keputusan teknis yang masih menjadi bagian dari pekerjaan utama.

## Format Judul

- Gunakan bahasa Indonesia.
- Utamakan sekitar 2–7 kata.
- Sebutkan proyek, fitur, atau pekerjaan spesifik jika sudah diketahui.
- Gunakan frasa yang mudah dipahami dan dicari kembali di riwayat sesi.
- Hindari emoji, sapaan, tanggal, nomor urut, dan awalan generik kecuali benar-benar diperlukan.

Contoh:

- `Greeting` → `Optimasi Sistem Kilo Code`
- `Repository readiness check protocol` → `Perbaikan Penamaan Sesi Kilo`
- `New Task` → `Audit Repository Flutter`
- `Diskusi` → `Perancangan UI Aplikasi WiFi`
- `Optimasi Sistem Kilo Code` → `Pengembangan Aplikasi YouTube` ketika pekerjaan utama benar-benar beralih ke proyek tersebut.

## Verifikasi

Sebelum melaporkan hasil:

1. Pastikan judul baru sesuai dengan pekerjaan utama yang aktif.
2. Pastikan tindakan rename benar-benar tersedia pada antarmuka saat ini.
3. Jika menggunakan tool/action, periksa hasil sukses dan judul sesi setelah perubahan.
4. Jika rename otomatis tidak tersedia, nyatakan dengan jelas bahwa judul belum berubah dan berikan instruksi UI manual.
5. Jangan menyamakan usulan judul dengan judul sesi yang sudah diterapkan.

## Prioritas

Aturan ini berlaku untuk semua sesi dan proyek. Instruksi eksplisit pengguna mengenai judul sesi selalu menjadi prioritas.
