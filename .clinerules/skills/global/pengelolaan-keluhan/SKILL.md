---
name: pengelolaan-keluhan
description: Wajib dimuat sebelum membaca atau menindaklanjuti isi keluhan.md, termasuk referensi konteks seperti keluhan.md:5, keluhan.md:5-10, path yang berakhir dengan /keluhan.md, maupun kutipan entri yang diketahui berasal dari file tersebut. Mengatur klasifikasi, investigasi, prioritas, rencana, implementasi atas instruksi pengguna, verifikasi, dan pemeliharaan catatan keluhan.
---

# Pengelolaan Keluhan

## Tujuan

Mengelola laporan masalah, crash, error, kekurangan UI/UX, permintaan fitur, ide, dan rencana yang dicatat dalam keluhan.md. Skill ini memastikan setiap laporan dipahami dari sumbernya, ditelusuri berdasarkan bukti, ditindaklanjuti sesuai instruksi pengguna, dan tidak dianggap selesai tanpa verifikasi.

Skill ini berlaku global untuk semua repository dan teknologi. Lokasi keluhan.md mengikuti repository aktif; file tersebut bukan aset Kilo Code dan tidak harus berada di repository docs.

## Langkah

### 1. Deteksi sumber dan muat skill

1. Aktifkan skill ini ketika konteks pesan, metadata, atau referensi sumber menyebut file bernama keluhan.md, termasuk nama file dengan nomor baris atau rentang baris.
2. Contoh pemicu yang wajib dikenali:
   - keluhan.md:5
   - keluhan.md:5-10
   - src/fitur/keluhan.md:5
   - Path atau kutipan entri yang secara eksplisit diketahui berasal dari keluhan.md.
3. **Pemuatan skill harus dilakukan sebelum membaca, menganalisis, mengubah, atau menindaklanjuti isi dan lokasi yang dirujuk.** Jangan menunggu pengguna menyebut nama skill.
4. Perlakukan referensi seperti keluhan.md:5 sebagai metadata lokasi sumber: nama file adalah keluhan.md dan angka setelah titik dua menunjukkan baris yang dirujuk. Rentang menunjukkan baris awal hingga akhir.
5. Jika konteks hanya berisi kutipan tanpa path, gunakan informasi percakapan untuk mengenali apakah kutipan tersebut berasal dari keluhan.md. Jangan menganggap semua teks tentang bug otomatis berasal dari file ini.

### 2. Temukan dan baca catatan yang benar

1. Gunakan repository aktif dan path yang diberikan oleh konteks. Jangan langsung menganggap file berada di root repository atau di repository docs.
2. Jika referensi menyertakan nomor baris, baca baris yang dirujuk setelah skill dimuat. Periksa baris di sekitarnya agar konteks kalimat, daftar, atau blok Markdown tidak terpotong.
3. Baca keseluruhan keluhan.md ketika pengguna meminta tinjauan semua catatan, ketika format/struktur dokumen perlu dipahami, atau ketika hubungan dengan laporan lain memengaruhi analisis. Untuk permintaan yang spesifik, jangan memperluas pekerjaan ke semua entri tanpa alasan.
4. Jika terdapat beberapa file bernama keluhan.md dan sumber yang dimaksud belum jelas, gunakan path dari metadata/repository aktif. Minta klarifikasi hanya jika sumber tetap ambigu.
5. Jika file atau baris tidak dapat diakses, jelaskan keterbatasannya. Jangan mengarang isi yang tidak terlihat. Kutipan yang sudah diberikan pengguna tetap boleh dianalisis setelah skill dimuat, dengan menyatakan bahwa konteks file lengkap belum diverifikasi.

### 3. Pahami dan klasifikasikan laporan

Tentukan jenis laporan berdasarkan isinya, bukan hanya judulnya. Kategori yang dapat digunakan:

- **Bug:** perilaku aplikasi menyimpang dari perilaku yang diharapkan.
- **Crash:** aplikasi atau proses berhenti secara tidak normal.
- **Error:** kegagalan teknis yang tidak selalu menyebabkan crash.
- **UI/UX:** masalah tampilan, navigasi, aksesibilitas, atau pengalaman penggunaan.
- **Fitur:** kemampuan baru yang diminta.
- **Peningkatan:** penyempurnaan kemampuan atau alur yang sudah ada.
- **Ide/rencana:** gagasan yang belum menjadi keputusan implementasi.
- **Lainnya:** catatan yang tidak tepat dimasukkan ke kategori di atas.

Bedakan fakta yang tertulis, fakta yang sudah diverifikasi dari kode/log, dugaan, dan informasi yang belum tersedia. Jangan menyebut permintaan fitur sebagai bug atau mengubah ide menjadi keputusan tanpa dasar.

### 4. Investigasi dan tentukan prioritas

1. Pahami perilaku saat ini, perilaku yang diharapkan, dampak, kondisi pemicu, dan ruang lingkup laporan.
2. Untuk bug, crash, atau error, telusuri alur kode yang relevan sampai akar masalah. Periksa implementasi, state, dependensi, konfigurasi, log, dan dokumentasi resmi bila diperlukan.
3. Jangan berhenti pada gejala atau langsung mengusulkan perubahan sebelum bukti yang tersedia diperiksa.
4. Jika reproduksi atau informasi penting belum tersedia, catat apa yang diketahui, apa yang belum diketahui, dan bukti apa yang dibutuhkan. Ajukan hanya pertanyaan yang benar-benar menghalangi analisis.
5. Tentukan tingkat dampak dan prioritas hanya jika bukti cukup. Jelaskan alasan prioritas; jangan membuat urgensi atau tenggat yang tidak diberikan pengguna.
6. Jika laporan berkaitan dengan laporan lain, jelaskan hubungannya. Jangan menggabungkan atau menghapus laporan berbeda hanya karena gejalanya terlihat mirip.

### 5. Susun rencana penyelesaian

Rencana harus sesuai jenis laporan dan mencakup, bila relevan:

- Temuan dan akar masalah atau kebutuhan yang teridentifikasi.
- File, modul, atau komponen yang kemungkinan terlibat.
- Perubahan yang disarankan beserta alasan teknis.
- Risiko, dependensi, dan kemungkinan dampak samping.
- Kriteria penerimaan yang dapat diperiksa.
- Langkah verifikasi yang sesuai dengan teknologi dan aturan repository.

Nyatakan dengan jelas bagian yang sudah terbukti dan bagian yang masih berupa hipotesis. Jangan menyajikan rencana sebagai implementasi yang sudah dilakukan.

### 6. Implementasikan hanya sesuai instruksi pengguna

1. Membaca, menunjukkan, mengutip, atau meminta analisis keluhan **bukan** izin untuk mengubah kode.
2. Implementasi boleh dimulai ketika pengguna secara jelas meminta perbaikan, pembuatan fitur, atau pelaksanaan rencana untuk keluhan yang dimaksud.
3. Batasi perubahan pada keluhan atau entri yang dipilih. Jangan sekaligus mengerjakan laporan lain yang kebetulan ditemukan.
4. Ikuti seluruh aturan repository, skill teknologi yang relevan, batasan build, dan instruksi pengguna. Jangan menjalankan build lokal atau memicu GitHub Actions jika aturan repository melarangnya.
5. Jangan mengubah file keluhan.md hanya karena kode aplikasi sedang diperbaiki. Pembaruan catatan backlog dilakukan ketika pengguna meminta pengelolaan/pembaruan catatan atau secara jelas memasukkan pembaruan tersebut ke dalam lingkup pekerjaan.
6. Jangan melakukan commit, push, atau tindakan Git lain tanpa instruksi yang sesuai.

### 7. Verifikasi dan pelihara catatan

1. Verifikasi perubahan menggunakan pemeriksaan yang diizinkan oleh aturan repository: analisis statis, tes, pemeriksaan kode, atau bukti runtime yang tersedia.
2. Perubahan kode saja tidak membuktikan keluhan telah selesai. Bedakan status implementasi dari status verifikasi.
3. Laporkan hasil verifikasi secara spesifik: pemeriksaan yang dilakukan, hasilnya, dan pemeriksaan yang belum dapat dilakukan.
4. Ketika pengguna meminta memperbarui keluhan.md, pertahankan format, urutan, dan maksud catatan yang ada. Lakukan perubahan sekecil mungkin.
5. Jangan menghapus laporan lama atau menandai laporan selesai tanpa bukti yang sesuai. Jika catatan perlu ditutup, pertahankan riwayat atau konteks sesuai struktur dokumen.
6. Bila dokumen belum memiliki status, jangan memaksakan skema baru. Status seperti Baru, Dianalisis, Siap dikerjakan, Sedang dikerjakan, Menunggu informasi, Terverifikasi/Selesai, Ditunda, atau Tidak dilanjutkan dapat digunakan hanya bila sesuai dengan format dan keputusan pengguna.

## Pemicu penggunaan

- Konteks otomatis dari Kilo menyertakan lokasi sumber seperti keluhan.md:5 atau keluhan.md:5-10.
- Pesan menyertakan path apa pun yang berakhir dengan keluhan.md, dengan atau tanpa nomor baris.
- Pengguna menunjukkan, mengutip, atau merujuk satu entri yang diketahui berasal dari keluhan.md, meskipun nama file tidak ditulis ulang di pesan saat ini.
- Pengguna meminta membaca, mengklasifikasikan, menganalisis, memprioritaskan, merencanakan, memperbaiki, memverifikasi, atau memperbarui catatan dalam keluhan.md.
- Agen menemukan keluhan.md sebagai sumber backlog yang sedang diminta untuk ditindaklanjuti.

## Yang tidak dilakukan

- Tidak menganggap setiap entri sebagai bug.
- Tidak mengimplementasikan keluhan hanya karena isinya ditampilkan atau dianalisis.
- Tidak mengerjakan seluruh backlog ketika pengguna hanya memilih satu entri.
- Tidak mengarang isi file, langkah reproduksi, akar masalah, dampak, atau hasil verifikasi.
- Tidak menghapus, menggabungkan, menulis ulang, atau mengubah status catatan tanpa dasar dan kewenangan.
- Tidak menandai keluhan selesai hanya karena kode telah diubah.
- Tidak memaksakan format atau alur status baru pada dokumen yang sudah memiliki format sendiri.
- Tidak mengubah aset Kilo Code di repository selain docs.

## Aturan wajib

1. **Pengenalan referensi keluhan.md bersifat wajib dan mendahului pekerjaan.** Saat konteks memuat keluhan.md:baris, keluhan.md:baris-awal-baris-akhir, path berakhiran /keluhan.md, atau kutipan yang diketahui berasal dari file itu, muat skill ini sebelum tindakan lain terhadap keluhan.
2. Perlakukan referensi file dan nomor baris sebagai petunjuk sumber yang harus ditelusuri, bukan teks dekoratif.
3. Baca sumber yang benar sebelum membuat kesimpulan. Jika akses gagal, ungkapkan batasannya.
4. Pisahkan permintaan analisis, rencana, implementasi, verifikasi, dan pembaruan backlog; jalankan hanya tahap yang diminta atau sudah termasuk secara jelas dalam ruang lingkup.
5. Jaga satu keluhan yang dipilih tetap menjadi ruang lingkup kerja. Laporan lain hanya boleh disentuh jika pengguna memintanya atau dependensinya memang diperlukan dan dijelaskan.
6. Gunakan bukti kode, log, tes, dan dokumentasi untuk mendukung kesimpulan. Labeli dugaan dan ketidakpastian secara eksplisit.
7. Pertahankan isi dan riwayat keluhan.md; jangan melakukan perubahan backlog secara diam-diam.
8. Laporkan hasil secara akurat dan jangan mengklaim pekerjaan atau verifikasi berhasil tanpa bukti.
