# Perbarui README

## Tujuan

Memeriksa dan memperbarui `README.md` agar selalu sesuai dengan kondisi aktual proyek, termasuk fitur, teknologi, struktur direktori, instalasi, konfigurasi, dan cara penggunaan.

## 1. Pahami repositori

Sebelum mengubah dokumentasi:

1. Periksa direktori kerja dan identifikasi repositori aktif.
2. Baca `README.md` yang sudah ada.
3. Baca seluruh instruksi proyek yang berlaku, seperti `AGENTS.md` dan aturan di direktori `.agents/rules/`.
4. Periksa struktur direktori untuk memahami susunan proyek.
5. Identifikasi bahasa pemrograman, framework, SDK, platform, dan teknologi yang digunakan.
6. Periksa konfigurasi utama, dependency manifest, lockfile, entry point, serta file konfigurasi penting lainnya.

Jangan menyimpulkan jenis proyek hanya dari nama folder atau repositori.

## 2. Tentukan README yang tepat

Tentukan README berdasarkan cakupan repositori:

- Jika repositori merupakan proyek aplikasi atau library, utamakan `README.md` di root repositori tersebut.
- Jika repositori merupakan workspace induk yang berisi beberapa repositori atau submodule, README root harus menjelaskan workspace induk, bukan menganggapnya sebagai satu aplikasi.
- Jangan otomatis memperbarui README di seluruh subfolder atau submodule.
- Jika pengguna menyebutkan lokasi README tertentu, prioritaskan lokasi tersebut.
- Jika terdapat beberapa README, tentukan mana yang sesuai dengan cakupan pekerjaan.

Untuk repositori yang menggunakan submodule, periksa `.gitmodules` dan SHA submodule yang dipatok oleh repositori induk. Jangan menggunakan kondisi branch HEAD submodule yang berbeda dari SHA tersebut sebagai dasar dokumentasi.

## 3. Audit kesesuaian dokumentasi

Bandingkan isi README dengan kondisi aktual proyek.

Periksa bagian berikut jika relevan:

- Nama dan deskripsi proyek.
- Tujuan dan fungsi utama.
- Fitur yang benar-benar sudah tersedia.
- Teknologi, framework, SDK, dan dependency.
- Struktur direktori penting.
- Persyaratan sistem dan versi minimum.
- Petunjuk instalasi dan konfigurasi.
- Cara menjalankan atau menggunakan proyek.
- Konfigurasi environment variable.
- Perintah CLI dan script yang tersedia.
- Arsitektur atau alur kerja utama.
- Screenshot, demo, tautan, dan referensi.
- Status pengembangan, kontribusi, dan lisensi.

Tidak semua bagian wajib ada. Sesuaikan dengan jenis proyek.

## 4. Verifikasi informasi

Gunakan sumber informasi dengan urutan prioritas:

1. Kode sumber aktual.
2. Konfigurasi dan manifest proyek.
3. Lockfile dan deklarasi versi dependency.
4. Pengujian, contoh penggunaan, dan script yang tersedia.
5. Dokumentasi lain dalam repositori.

Ketentuan:

- Jangan mencantumkan fitur yang belum terbukti tersedia.
- Jangan mengarang perintah instalasi, konfigurasi, atau penggunaan.
- Pastikan setiap perintah yang dicantumkan sesuai dengan script atau tool yang benar-benar tersedia.
- Jangan menebak versi teknologi atau dependency.
- Jangan menampilkan nilai rahasia dari `.env`, token, API key, password, atau kredensial lainnya.
- Nama environment variable hanya boleh dicantumkan jika dapat diverifikasi dari konfigurasi atau contoh environment.
- Bedakan fitur yang sudah tersedia dengan fitur yang masih direncanakan jika informasi tersebut memang diperlukan.
- Jangan menganggap komentar kode sebagai bukti bahwa suatu fitur sudah berfungsi.

Jika informasi tidak dapat diverifikasi, jangan membuat klaim tersebut.

## 5. Perbarui README

Setelah pemeriksaan selesai:

1. Pertahankan bagian README yang masih akurat.
2. Perbaiki informasi yang sudah tidak sesuai.
3. Tambahkan informasi penting yang belum tersedia.
4. Hapus informasi usang atau klaim yang terbukti salah.
5. Susun dokumentasi agar mudah dipahami dan diikuti.
6. Gunakan bahasa yang konsisten dengan README sebelumnya.
7. Pertahankan tautan, badge, gambar, atribusi, dan informasi lisensi yang masih valid.
8. Gunakan format Markdown yang rapi dan konsisten.
9. Hindari penjelasan berulang dan informasi yang tidak membantu pengguna.

Jangan melakukan penulisan ulang total jika perbaikan terarah sudah cukup.

## 6. Pemeriksaan akhir

Setelah memperbarui README:

- Periksa kembali setiap informasi agar sesuai dengan kode dan konfigurasi.
- Periksa format Markdown, heading, daftar, blok kode, dan tabel.
- Periksa tautan relatif agar mengarah ke file yang tersedia.
- Pastikan contoh perintah dan konfigurasi dapat ditemukan pada proyek.
- Pastikan tidak ada informasi rahasia yang ikut ditulis.
- Periksa `git diff` untuk memastikan perubahan hanya menyentuh README yang ditargetkan.
- Jangan menimpa perubahan pengguna yang sudah ada tanpa mempertahankannya.

Jika ada informasi yang belum dapat diverifikasi, jelaskan pada laporan akhir.

## Batasan

- Hanya boleh mengubah README yang menjadi target.
- Jangan mengubah kode sumber, konfigurasi, dependency, lockfile, maupun dokumentasi lain.
- Jangan membuat file dokumentasi tambahan.
- Jangan menjalankan build lokal.
- Jangan melakukan commit, push, merge, atau perpindahan branch.
- Jangan mengubah isi submodule.
- Jangan memperbarui semua README secara otomatis.
- Jangan mengarang informasi demi membuat README terlihat lengkap.

## Laporan Akhir

Sampaikan:

**README yang diperbarui**

- Lokasi file.

**Perubahan**

- Informasi yang diperbaiki.
- Informasi baru yang ditambahkan.
- Informasi usang yang dihapus.

**Hasil verifikasi**

- Kesesuaian dengan kode dan konfigurasi.
- Tautan dan contoh perintah.
- Informasi yang belum dapat diverifikasi.

**Status**

- Berhasil: README sudah diperbarui dan diperiksa.
- Sebagian: ada informasi yang tidak dapat diverifikasi.
- Tidak ada perubahan: README sudah sesuai dengan kondisi proyek.
