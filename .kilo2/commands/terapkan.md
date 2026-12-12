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
3. Baca seluruh file yang akan diubah untuk memahami isi, struktur, dan konteksnya. Telusuri pemanggil, import, dan file pendukung secukupnya untuk memastikan perubahan tidak merusak bagian lain. Pembacaan awal ini menjadi dasar analisis, bukan izin untuk mengedit berdasarkan salinan yang mungkin sudah kedaluwarsa.
4. Jika file atau folder akan ditambah, dihapus, diganti nama, atau dipindahkan, periksa dulu semua referensi kepadanya dengan `rg`. Jika `rg` tidak tersedia atau gagal, gunakan `grep` atau pencarian bawaan sebagai pengganti.
5. Susun daftar perubahan kecil dari keputusan diskusi: file tujuan, perubahan pada tiap file, dan cara memverifikasi setiap perubahan.
6. **Tepat sebelum mengedit setiap file, baca ulang file tersebut dari kondisi terbaru menggunakan tool Read.** Lakukan ini satu per satu untuk setiap file, meskipun file tersebut sudah dibaca pada langkah awal. Jangan mengandalkan isi, cuplikan, diff, atau hasil pembacaan sebelumnya sebagai dasar langsung untuk menulis perubahan.
7. Bandingkan hasil pembacaan terbaru dengan isi yang digunakan saat analisis dan periksa perubahan lokal melalui status/diff Git. Jika file berubah sejak pembacaan awal, pelajari perubahan tersebut terlebih dahulu, pertahankan perubahan pengguna yang masih ada, lalu sesuaikan rencana atau patch berdasarkan isi terbaru. Jangan menimpa perubahan baru dengan versi lama atau menulis ulang seluruh file dari salinan lama.
8. Jika ada beberapa file yang harus diubah, ulangi langkah baca ulang dan pemeriksaan perubahan tepat sebelum mengedit masing-masing file. Jika file yang sama perlu diedit lagi setelah perubahan pertama atau setelah tindakan lain yang berpotensi mengubah isinya, baca ulang file itu sebelum pengeditan berikutnya.
9. Jika perubahan terbaru bertentangan dengan keputusan diskusi, mengubah ruang lingkup, atau menimbulkan konflik yang tidak dapat diselesaikan dengan aman, jangan memaksakan pengeditan pada file tersebut. Pertahankan perubahan yang sudah ada dan minta klarifikasi hanya untuk keputusan yang benar-benar diperlukan.
10. Terapkan perubahan hanya pada file yang disebut atau terbukti terkait dengan keputusan tersebut. Gunakan pola, gaya, dan struktur yang sudah dipakai proyek.
11. Jangan mengubah file di luar ruang lingkup, jangan melakukan perapikan yang tidak diminta, dan jangan mengganti keputusan diskusi dengan pendekatan lain.
12. Gunakan alat pengeditan bawaan Kilo untuk setiap perubahan kode. Jangan memakai skrip terminal sebagai pengganti alat pengeditan.
13. Jangan menghapus atau mengubah log yang sudah ada tanpa izin pengguna. Jika perubahan memerlukan log baru, ikuti aturan log proyek dan catat hanya variabel yang relevan.
14. Jangan menjalankan build lokal dan jangan memicu GitHub Actions bila aturan proyek melarangnya. Jangan melakukan commit atau push kecuali pengguna memintanya secara eksplisit dalam permintaan ini.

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

Prinsip akhir: diskusi menentukan apa yang harus dikerjakan, command ini melaksanakan keputusan itu ke file terkait, dan setiap pengeditan harus selalu didasarkan pada pembacaan terbaru agar perubahan yang muncul setelah analisis tidak tertimpa.
