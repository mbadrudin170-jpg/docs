---
description: Menerapkan hasil diskusi topik aktif pada sesi saat ini
agent: code
---

# Terapkan Hasil Diskusi

## Tujuan

Implementasikan keputusan yang sudah disepakati untuk **topik yang sedang dibahas dalam sesi percakapan saat ini**. Command ini menjembatani diskusi aktif dengan penerapan ke file terkait. Command bukan untuk mengambil pekerjaan dari sesi lain, mencari topik lain, memulai diskusi baru, atau memperluas ruang lingkup.

## Gerbang Persetujuan Eksplisit

Pemanggilan command `/terapkan` oleh pengguna adalah **persetujuan eksplisit** untuk mulai mengubah berkas sesuai keputusan dan rencana yang telah disepakati dalam diskusi topik aktif pada sesi ini. Sebelum command ini dipanggil, semua pekerjaan berada dalam tahap diskusi dan analisis hanya-baca; jangan membuat, mengedit, menghapus, memindahkan, memformat, atau menulis berkas apa pun.

Aturan ini berlaku untuk **semua perubahan tanpa pengecualian ukuran atau tingkat risiko**, termasuk perbaikan satu baris, typo kode, bug kecil, perubahan konfigurasi, dokumentasi, rules, skills, commands, workflow, refactor, dan fitur baru. Permintaan seperti "perbaiki", "ubah", "buat", "lanjutkan", "implementasikan", "oke", atau persetujuan biasa lainnya tidak menggantikan pemanggilan `/terapkan`.

Persetujuan melalui `/terapkan` hanya mencakup keputusan, file, dan batasan yang sudah disepakati dalam topik aktif. Jangan memperluas ruang lingkup, melakukan refactor tambahan, atau mengubah file lain. Jika implementasi membutuhkan perubahan di luar rencana atau menemukan keputusan yang belum disepakati, hentikan bagian tersebut dan kembali berdiskusi; lanjutkan hanya setelah pengguna memanggil `/terapkan` lagi untuk keputusan yang diperbarui.

Pemanggilan `/terapkan` **tidak** dengan sendirinya mengizinkan commit, push, merge, build, menjalankan workflow, atau tindakan eksternal/destruktif. Tindakan tersebut tetap memerlukan instruksi eksplisit tersendiri sesuai aturan repository.

## Penentu topik dan hasil yang diterapkan

Gunakan aturan berikut secara berurutan:

1. Tentukan topik aktif dari pembahasan dalam sesi saat ini tepat sebelum command dipanggil. Fokus pada masalah, fitur, atau perubahan yang sedang dibicarakan dan hendak ditindaklanjuti.
2. Gunakan pesan-pesan sebelumnya dalam sesi yang sama hanya sejauh diperlukan untuk memahami topik aktif, keputusan yang sudah disepakati, batasan, serta alasan yang masih relevan. Jangan mencampurkan topik lain dalam sesi ini yang tidak berkaitan dengan topik aktif.
3. **Jangan mengambil topik atau keputusan implementasi dari sesi percakapan lain**, ringkasan percakapan lain, atau ingatan tentang pekerjaan terdahulu. Jangan mencari pekerjaan yang perlu dilakukan dari MEMORI.md, catatan sesi, atau dokumentasi proyek.
4. Jika `$ARGUMENTS` berisi teks, perlakukan sebagai penegasan, rincian, atau batasan tambahan untuk topik aktif yang sedang dibahas. Jangan menjadikannya alasan untuk beralih ke topik lain yang tidak sedang dibahas.
5. Jika `$ARGUMENTS` kosong, gunakan keputusan dan konteks topik aktif dari percakapan sesi ini. Jangan meminta pengguna mengulangi hal yang sudah jelas dalam sesi ini.
6. Untuk topik aktif, pisahkan dengan jelas:
   - hasil atau keputusan yang sudah disepakati;
   - file dan bagian kode yang perlu diubah;
   - perilaku atau hasil yang ingin dicapai;
   - hal yang sengaja tidak diubah;
   - pertanyaan yang masih terbuka.
7. Hanya terapkan keputusan yang sudah disepakati dalam pembahasan topik aktif. Jangan memilih sendiri di antara beberapa pilihan yang belum diputuskan.
8. Jika percakapan memuat beberapa topik, pilih topik yang sedang aktif ketika command dipanggil. Gunakan pembahasan sebelumnya hanya jika secara langsung berkaitan dengan topik tersebut; jangan otomatis memilih topik teknis terakhir yang kebetulan disebut jika pembahasan sudah beralih.
9. Jika topik aktif atau keputusan yang disepakati tidak dapat ditentukan, atau masih ada pilihan yang belum diputuskan dan dapat mengubah hasil implementasi, ajukan satu pertanyaan klarifikasi yang paling diperlukan. Selain kondisi tersebut, lanjutkan tanpa meminta konfirmasi ulang.

MEMORI.md, README, dokumentasi, referensi kode, dan aturan proyek tetap boleh dibaca untuk memahami struktur, konvensi, batasan, serta fakta teknis repository. Namun, sumber-sumber itu **bukan sumber untuk menentukan topik pekerjaan atau menggantikan keputusan diskusi pada sesi saat ini**. Jika referensi teknis menunjukkan keputusan diskusi tidak sesuai dengan kondisi aktual, jelaskan perbedaannya dan tangani sesuai langkah kerja.

Judul singkat topik aktif dan hasil yang akan diterapkan boleh ditampilkan di awal pekerjaan agar ruang lingkupnya terlihat, tanpa menunggu persetujuan baru apabila keputusan dalam sesi ini sudah jelas disepakati.

## Langkah kerja

1. Identifikasi root workspace dan repository aktif. Baca `AGENTS.md`, `README.md`, `MEMORI.md`, aturan `.agents/rules`, dan skill yang relevan dengan topik aktif sebelum mengubah file apa pun. Gunakan semuanya sebagai instruksi atau referensi teknis, bukan untuk mengambil topik dari sesi lain.
2. Periksa status Git dan perubahan yang sudah ada. Jangan menimpa, menghapus, atau menganggap perubahan pengguna sebagai hasil pekerjaan ini.
3. Baca seluruh file yang akan diubah untuk memahami isi, struktur, dan konteksnya. Telusuri pemanggil, import, dan file pendukung secukupnya untuk memastikan perubahan tidak merusak bagian lain. Pembacaan awal ini menjadi dasar analisis, bukan izin untuk mengedit berdasarkan salinan yang mungkin sudah kedaluwarsa.
4. Jika file atau folder akan ditambah, dihapus, diganti nama, atau dipindahkan, periksa dulu semua referensi kepadanya dengan `rg`. Jika `rg` tidak tersedia atau gagal, gunakan `grep` atau pencarian bawaan sebagai pengganti.
5. Susun daftar perubahan kecil berdasarkan keputusan topik aktif: file tujuan, perubahan pada tiap file, dan cara memverifikasi setiap perubahan.
6. **Tepat sebelum mengedit setiap file, baca ulang file tersebut dari kondisi terbaru menggunakan tool Read.** Lakukan ini satu per satu untuk setiap file, meskipun file tersebut sudah dibaca pada langkah awal. Jangan mengandalkan isi, cuplikan, diff, atau hasil pembacaan sebelumnya sebagai dasar langsung untuk menulis perubahan.
7. Bandingkan hasil pembacaan terbaru dengan isi yang digunakan saat analisis dan periksa perubahan lokal melalui status/diff Git. Jika file berubah sejak pembacaan awal, pelajari perubahan tersebut terlebih dahulu, pertahankan perubahan pengguna yang masih ada, lalu sesuaikan rencana atau patch berdasarkan isi terbaru. Jangan menimpa perubahan baru dengan versi lama atau menulis ulang seluruh file dari salinan lama.
8. Jika ada beberapa file yang harus diubah, ulangi langkah baca ulang dan pemeriksaan perubahan tepat sebelum mengedit masing-masing file. Jika file yang sama perlu diedit lagi setelah perubahan pertama atau setelah tindakan lain yang berpotensi mengubah isinya, baca ulang file itu sebelum pengeditan berikutnya.
9. Jika perubahan terbaru bertentangan dengan keputusan diskusi, mengubah ruang lingkup, atau menimbulkan konflik yang tidak dapat diselesaikan dengan aman, jangan memaksakan pengeditan pada file tersebut. Pertahankan perubahan yang sudah ada dan minta klarifikasi hanya untuk keputusan yang benar-benar diperlukan.
10. Terapkan perubahan hanya pada file yang disebut atau terbukti terkait dengan keputusan topik aktif. Gunakan pola, gaya, dan struktur yang sudah dipakai proyek.
11. Jangan mengubah file di luar ruang lingkup, jangan melakukan perapikan yang tidak diminta, dan jangan mengganti keputusan diskusi dengan pendekatan lain.
12. Gunakan alat pengeditan bawaan Kilo untuk setiap perubahan kode. Jangan memakai skrip terminal sebagai pengganti alat pengeditan.
13. Jangan menghapus atau mengubah log yang sudah ada tanpa izin pengguna. Jika perubahan memerlukan log baru, ikuti aturan log proyek dan catat hanya variabel yang relevan.
14. Jangan menjalankan build lokal dan jangan memicu GitHub Actions bila aturan proyek melarangnya. Jangan melakukan commit atau push kecuali pengguna memintanya secara eksplisit dalam permintaan ini.

## Verifikasi

1. Baca ulang bagian file yang diubah dan periksa ringkasan perbedaan isi sebelum dan sesudah perubahan, yang disebut diff. Pastikan tidak ada perubahan di luar ruang lingkup topik aktif.
2. Jalankan pemeriksaan yang diwajibkan aturan proyek untuk jenis repository aktif. Untuk Expo atau React Native jalankan `npx eslint && npx tsc --noEmit`; untuk Flutter jalankan `flutter analyze`.
3. Jika pemeriksaan gagal, tentukan apakah kegagalan berasal dari perubahan ini atau sudah ada sebelumnya. Perbaiki hanya kegagalan yang disebabkan oleh perubahan ini dan dalam ruang lingkup yang disepakati.
4. Jangan menyatakan pekerjaan berhasil sebelum perubahan dan pemeriksaan selesai diperiksa. Jika pemeriksaan tidak dapat dijalankan, laporkan hambatan sebenarnya.

## Laporan akhir

Laporkan secara ringkas:

1. Topik aktif dari sesi saat ini dan keputusan yang diterapkan.
2. File yang diubah beserta perubahan utama pada tiap file.
3. Pemeriksaan yang dijalankan dan hasilnya.
4. Hal yang belum selesai, sengaja tidak diubah, atau masih memerlukan keputusan pengguna.

Prinsip akhir: command ini hanya mengimplementasikan keputusan yang disepakati untuk topik aktif dalam sesi saat ini. Sesi lain dan konteks historis tidak boleh menjadi sumber topik atau pekerjaan baru. Setiap pengeditan harus didasarkan pada pembacaan file terbaru agar perubahan yang muncul setelah analisis tidak tertimpa.
