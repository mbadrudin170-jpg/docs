---
description: Menerapkan hasil diskusi yang sudah disepakati ke file terkait
agent: code
---

# Terapkan Hasil Diskusi

## Tujuan

Terapkan hasil diskusi terakhir yang sudah disepakati ke file yang benar-benar terkait. Command ini adalah perintah untuk melaksanakan keputusan, bukan untuk memulai diskusi baru, mencari solusi lain, atau memperluas ruang lingkup.

## Penentu hasil yang diterapkan

Gunakan aturan berikut secara berurutan:

1. Jika `$ARGUMENTS` berisi teks, gunakan teks itu sebagai penegasan ruang lingkup tambahan. Pertahankan nama file, fungsi, perilaku, dan batasan yang disebut di dalamnya.
2. Jika `$ARGUMENTS` kosong, jangan meminta pengguna mengulangi isi diskusi. Ambil keputusan terakhir yang masih aktif dari percakapan sebelum command dipanggil.
3. Dari diskusi itu, pisahkan dengan jelas:
   - hasil atau keputusan yang sudah disepakati;
   - file dan bagian kode yang harus diubah;
   - perilaku yang harus dicapai;
   - hal yang sengaja tidak diubah;
   - pertanyaan yang masih terbuka.
4. Hanya keputusan yang sudah disepakati yang boleh diterapkan. Jika diskusi masih berisi beberapa pilihan yang belum diputuskan, jangan memilih sendiri secara diam-diam.
5. Jika ada beberapa topik dalam percakapan, gunakan topik teknis paling baru yang masih aktif. Jangan kembali ke topik lama.
6. Jika keputusan yang disepakati benar-benar tidak dapat ditemukan, atau masih ada pilihan yang belum diputuskan dan pilihan itu mengubah hasil akhir, ajukan satu pertanyaan klarifikasi yang paling diperlukan. Selain itu, lanjutkan langsung.

Judul singkat hasil yang akan diterapkan boleh ditampilkan di awal pekerjaan agar ruang lingkupnya terlihat, tanpa menunggu persetujuan baru bila diskusi sudah jelas menyetujui hasil tersebut.

## Langkah kerja

1. Identifikasi root workspace dan repository aktif. Baca `AGENTS.md`, `README.md`, `MEMORI.md`, aturan `.agents/rules`, dan skill yang relevan dengan hasil diskusi sebelum mengubah file apa pun.
2. Periksa status Git dan perubahan yang sudah ada. Jangan menimpa, menghapus, atau menganggap perubahan pengguna sebagai hasil pekerjaan ini.
3. Baca seluruh file yang akan diubah sebelum mengeditnya. Telusuri pemanggil, import, dan file pendukung secukupnya untuk memastikan perubahan tidak merusak bagian lain.
4. Jika file atau folder akan ditambah, dihapus, diganti nama, atau dipindahkan, periksa dulu semua referensi kepadanya dengan `rg`. Jika `rg` tidak tersedia atau gagal, gunakan `grep` atau pencarian bawaan sebagai pengganti.
5. Susun daftar perubahan kecil dari keputusan diskusi: file tujuan, perubahan pada tiap file, dan cara memverifikasi setiap perubahan.
6. Terapkan perubahan hanya pada file yang disebut atau terbukti terkait dengan keputusan tersebut. Gunakan pola, gaya, dan struktur yang sudah dipakai proyek.
7. Jangan mengubah file di luar ruang lingkup, jangan melakukan perapikan yang tidak diminta, dan jangan mengganti keputusan diskusi dengan pendekatan lain.
8. Jika isi file aktual bertentangan dengan asumsi dalam diskusi, percayai isi file aktual. Sesuaikan cara penerapannya sebatas ruang lingkup yang disepakati, lalu laporkan perbedaannya.
9. Gunakan alat pengeditan bawaan Kilo untuk setiap perubahan kode. Jangan memakai skrip terminal sebagai pengganti alat pengeditan.
10. Jangan menghapus atau mengubah log yang sudah ada tanpa izin pengguna. Jika perubahan memerlukan log baru, ikuti aturan log proyek dan catat hanya variabel yang relevan.
11. Jangan menjalankan build lokal dan jangan memicu GitHub Actions bila aturan proyek melarangnya. Jangan melakukan commit atau push kecuali pengguna memintanya secara eksplisit dalam permintaan ini.

## Verifikasi

1. Baca ulang bagian file yang diubah dan periksa ringkasan perbedaan isi sebelum dan sesudah perubahan, yang disebut diff. Pastikan tidak ada perubahan di luar ruang lingkup.
2. Jalankan pemeriksaan yang diwajibkan aturan proyek untuk jenis repository aktif. Untuk Expo atau React Native jalankan `npx eslint && npx tsc --noEmit`; untuk Flutter jalankan `flutter analyze`.
3. Jika pemeriksaan gagal, tentukan apakah kegagalan berasal dari perubahan ini atau sudah ada sebelumnya. Perbaiki hanya kegagalan yang disebabkan oleh perubahan ini dan dalam ruang lingkup yang disepakati.
4. Jangan menyatakan pekerjaan berhasil sebelum perubahan dan pemeriksaan selesai diperiksa. Jika pemeriksaan tidak dapat dijalankan, laporkan hambatan sebenarnya.

## Laporan akhir

Laporkan secara ringkas:

1. Hasil diskusi yang diterapkan.
2. File yang diubah beserta perubahan utama pada tiap file.
3. Pemeriksaan yang dijalankan dan hasilnya.
4. Hal yang belum selesai, sengaja tidak diubah, atau masih memerlukan keputusan pengguna.

Prinsip akhir: diskusi menentukan apa yang harus dikerjakan, command ini melaksanakan keputusan itu ke file terkait, sesudahnya hanya perubahan yang disepakati yang boleh ada.
