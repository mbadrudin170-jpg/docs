---
description: Tambahkan pengetahuan baru yang terverifikasi ke skill yang tepat
agent: code
---

# Tambah Pengetahuan ke Skill

## Tujuan

Menambahkan pengetahuan baru yang relevan, terverifikasi, dan dapat digunakan kembali ke skill yang tepat.

Perintah ini bersifat GLOBAL. Gunakan pada semua jenis proyek, repositori, bahasa pemrograman, framework, SDK, dan teknologi tanpa mengasumsikan struktur atau aturan tertentu.

## 1. Identifikasi Konteks

Sebelum melakukan perubahan:

1. Identifikasi pekerjaan dan pengetahuan baru yang ingin disimpan.
2. Identifikasi teknologi, topik, atau bidang pengetahuan yang terkait.
3. Tentukan apakah pengetahuan berlaku secara umum atau hanya untuk proyek tertentu.
4. Temukan repositori dan lingkungan kerja aktif jika pengetahuan berkaitan dengan proyek.
5. Baca instruksi yang berlaku pada lokasi skill target.

Jangan mengasumsikan bahwa semua proyek menggunakan struktur direktori, teknologi, atau sistem aturan yang sama.

## 2. Temukan Skill Secara Dinamis

Cari skill dari seluruh lokasi yang dapat diakses, meliputi:

- Skill global pengguna.
- Skill yang tersedia melalui konfigurasi AI atau editor.
- Skill workspace.
- Skill repositori.
- Skill dari plugin atau integrasi yang tersedia.
- Skill pendukung yang dirujuk oleh skill lain.

Gunakan konfigurasi lingkungan dan dokumentasi tool untuk mengidentifikasi lokasi skill. Jangan mengandalkan satu nama direktori atau satu struktur proyek.

Baca deskripsi dan isi `SKILL.md` untuk menentukan cakupan setiap skill.

Jangan menganggap skill global dan skill proyek sebagai satu jenis lokasi yang sama.

## 3. Tentukan Tingkat Pengetahuan

Sebelum memilih target, kategorikan pengetahuan:

**Pengetahuan global**

- Berlaku lintas proyek atau teknologi.
- Dapat digunakan kembali dalam banyak konteks.
- Tidak bergantung pada konfigurasi atau kondisi satu repositori.
- Tempatkan pada skill global yang sesuai.

**Pengetahuan khusus teknologi**

- Berlaku untuk bahasa, framework, SDK, package, atau teknologi tertentu.
- Dapat digunakan pada beberapa proyek yang memakai teknologi tersebut.
- Tempatkan pada skill teknologi yang sesuai.

**Pengetahuan khusus proyek**

- Hanya berlaku untuk arsitektur, konfigurasi, struktur, atau aturan proyek tertentu.
- Tidak boleh dimasukkan ke skill global.
- Tempatkan pada skill khusus proyek yang sesuai.

Jangan menaikkan pengetahuan khusus proyek menjadi pengetahuan global tanpa bukti bahwa pengetahuan tersebut berlaku secara umum.

## 4. Pilih Skill Target

Pilih skill berdasarkan:

1. Tujuan dan cakupan skill.
2. Hubungan langsung dengan pengetahuan baru.
3. Tingkat penerapan pengetahuan.
4. Isi dan prosedur skill yang sudah ada.
5. Hubungan dengan skill lain.

Prioritaskan memperbarui skill yang sudah tersedia daripada membuat duplikat.

Jika tidak ditemukan skill yang sesuai:

- Jangan memasukkan pengetahuan ke skill yang tidak berhubungan.
- Jangan membuat skill baru secara otomatis.
- Laporkan kebutuhan skill baru beserta cakupan dan lokasi yang disarankan.
- Minta persetujuan pengguna sebelum membuat skill baru.

Jika ada beberapa kandidat yang sama-sama tepat dan pemilihannya memengaruhi cakupan, jelaskan perbedaannya kepada pengguna sebelum mengubah file.

## 5. Verifikasi Pengetahuan

Sebelum menambahkan pengetahuan:

1. Identifikasi sumber informasi.
2. Verifikasi fakta melalui kode, konfigurasi, eksperimen, atau dokumentasi yang relevan.
3. Untuk teknologi eksternal, utamakan dokumentasi resmi.
4. Periksa kesesuaian versi jika perilaku bergantung pada versi.
5. Identifikasi prasyarat, batasan, dan kondisi penerapan.
6. Bedakan fakta, hasil eksperimen, asumsi, dan pendapat.

Jangan menyimpan dugaan sebagai fakta atau instruksi yang wajib diikuti.

Jika informasi belum dapat diverifikasi, tandai ketidakpastiannya dan jangan menjadikannya aturan tetap.

## 6. Periksa Isi Skill

Baca keseluruhan `SKILL.md` target dan referensi yang berkaitan.

Periksa apakah:

- Pengetahuan sudah tersedia.
- Ada informasi lama yang bertentangan.
- Ada prosedur yang perlu diperbaiki.
- Pengetahuan lebih tepat berada di file referensi terpisah.
- Perubahan akan menyebabkan duplikasi atau konflik dengan skill lain.

Jangan menambahkan informasi tanpa memahami struktur dan tujuan skill target.

## 7. Tambahkan atau Perbarui Pengetahuan

Masukkan pengetahuan ke bagian yang paling sesuai.

Ketentuan:

- Pertahankan struktur dan format skill.
- Gunakan bahasa yang jelas, spesifik, dan dapat diterapkan.
- Jelaskan kapan pengetahuan harus digunakan.
- Sertakan langkah atau contoh bila diperlukan.
- Sertakan prasyarat dan batasan.
- Cantumkan sumber yang dapat ditelusuri jika tersedia.
- Perbaiki informasi lama jika terbukti keliru.
- Hindari pengulangan dan instruksi yang saling bertentangan.

Pisahkan konten berdasarkan jenisnya:

- **Instruksi:** tindakan yang harus dilakukan AI.
- **Pengetahuan:** fakta atau konsep yang perlu dipahami.
- **Prosedur:** urutan langkah pelaksanaan.
- **Referensi:** sumber informasi pendukung.
- **Batasan:** kondisi ketika pengetahuan tidak berlaku.

Jika materi terlalu panjang, gunakan file referensi terpisah dan pastikan skill merujuknya dengan benar.

## 8. Jaga Cakupan dan Lokasi

Pastikan lokasi penyimpanan sesuai dengan tingkat penerapan pengetahuan.

- Pengetahuan global hanya boleh masuk ke skill global.
- Pengetahuan teknologi masuk ke skill teknologi yang sesuai.
- Pengetahuan khusus proyek tetap berada di lingkungan proyek.
- Jangan menyalin pengetahuan yang sama ke berbagai skill tanpa alasan.
- Jangan mengubah skill pada lokasi yang tidak sesuai.
- Jangan memindahkan atau menaikkan skill ke lokasi global tanpa persetujuan pengguna.

Jika lokasi global tidak tersedia atau tidak dapat diakses, jangan menggantinya dengan skill proyek. Laporkan keterbatasan tersebut.

## 9. Verifikasi Perubahan

Setelah melakukan perubahan:

1. Baca kembali bagian yang diubah.
2. Pastikan pengetahuan sesuai dengan tujuan skill.
3. Pastikan tidak ada duplikasi atau konflik.
4. Pastikan referensi dan tautan benar.
5. Periksa konsistensi metadata dan format.
6. Periksa daftar file yang berubah.
7. Pastikan perubahan tidak menyentuh file di luar cakupan pekerjaan.

Jangan menghapus atau menimpa perubahan pengguna yang sudah ada.

## Batasan

- Perintah berlaku untuk semua proyek dan teknologi.
- Jangan mengasumsikan struktur repositori tertentu.
- Jangan mengasumsikan lokasi skill tertentu tanpa memeriksa lingkungan.
- Jangan mengubah kode aplikasi atau konfigurasi proyek.
- Jangan mengubah aturan global atau aturan proyek.
- Jangan membuat skill baru tanpa persetujuan pengguna.
- Jangan memindahkan skill antar lokasi tanpa persetujuan.
- Jangan memasukkan informasi yang belum terverifikasi sebagai fakta.
- Jangan menyimpan seluruh riwayat percakapan ke dalam skill.
- Jangan melakukan commit, push, merge, atau perpindahan branch.
- Jangan melakukan pekerjaan lain di luar penambahan pengetahuan.

## Laporan Akhir

**Pengetahuan**

- Ringkasan pengetahuan baru.
- Sumber dan status verifikasi.
- Tingkat penerapan: global, teknologi, atau proyek.

**Skill target**

- Nama dan lokasi skill.
- Alasan pemilihan.
- Cakupan penerapannya.

**Perubahan**

- Bagian yang ditambahkan atau diperbarui.
- Informasi lama yang dikoreksi.
- Referensi pendukung.

**Verifikasi**

- Hasil pemeriksaan duplikasi.
- Hasil pemeriksaan konflik.
- Daftar file yang berubah.

**Status**

- Berhasil: pengetahuan telah disimpan pada skill yang tepat.
- Sebagian: ada keterbatasan akses atau informasi yang belum terverifikasi.
- Tidak ada perubahan: pengetahuan sudah tersedia atau belum layak disimpan.
