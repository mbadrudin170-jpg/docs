---
name: memori
description: Gunakan saat menyimpan atau memperbarui konteks penting antar sesi, seperti keputusan dan alasannya, batasan, root cause, konfigurasi, status verifikasi, atau preferensi pengguna. Padatkan redaksi tanpa batas panjang buatan dan tanpa menghilangkan fakta esensial. Berlaku lintas repository dan framework.
---

# Memori Proyek

## Tujuan

Menjaga `MEMORI.md` di root proyek sebagai satu-satunya memori jangka panjang. Prinsip utama: **kelengkapan informasi penting lebih utama daripada ukuran teks; ringkas redaksinya, bukan substansinya.**

## File target dan cakupan

Gunakan hanya `MEMORI.md` di root repository aktif. Jika belum ada, buat dengan judul, penanda pembaruan, dan kategori yang diperlukan. Jangan membuat berkas memori alternatif atau menggandakan isi README, dokumentasi, rules, maupun skill; simpan konteks lintas sesi di memori dan letakkan prosedur teknis pada berkas pemiliknya dengan rujukan yang jelas. Skill ini berlaku lintas repository, bahasa, framework, dan platform.

## Pemicu penggunaan

Gunakan saat pengguna meminta informasi disimpan/diingat; saat menemukan keputusan, preferensi, batasan, akar masalah, workaround, konfigurasi, risiko, atau status proyek yang berguna untuk sesi berikutnya; saat pekerjaan mengubah pemahaman proyek; dan sebelum sesi berakhir bila ada pengetahuan penting yang belum tersimpan.

Jangan menambahkan narasi progres rutin yang mudah diketahui dari kode atau riwayat Git. Namun, permintaan eksplisit pengguna untuk menyimpan informasi wajib dipenuhi, termasuk informasi sementara, selama tidak melanggar keamanan.

## Prioritas informasi

**Catat lebih dahulu, padatkan setelah kelengkapannya dipastikan.** Informasi berikut wajib dipertahankan bila ditemukan dan masih relevan:

- Instruksi, batasan, dan preferensi pengguna; keputusan yang dipilih/ditolak beserta alasannya.
- Arsitektur, kontrak data/API, konvensi, alur kerja, dan konfigurasi yang tidak mudah disimpulkan dari source code.
- Root cause, kondisi pemicu, perbaikan/workaround yang terbukti, alternatif yang gagal, dan konsekuensi yang harus dihindari.
- Versi dependensi/alat yang kritis, alasan kompatibilitas, nama env/secret dan lokasi konfigurasinya—tanpa nilai rahasia.
- Status implementasi dan verifikasi yang memengaruhi langkah berikutnya: pemeriksaan yang benar-benar dilakukan, kegagalan tersisa, prasyarat, risiko, hal yang belum diuji, serta cara membuktikannya.
- Pengetahuan negatif yang mencegah pengulangan kesalahan, termasuk API yang tidak tersedia atau tindakan yang sengaja tidak dilakukan beserta alasannya.
- Referensi resmi yang menjadi dasar keputusan dan masih berguna.

Jangan menghilangkan alasan, cakupan, pengecualian, ketergantungan, path/simbol penting, atau status belum terverifikasi hanya agar catatan lebih pendek. Bila detail diperlukan agar sesi berikutnya tidak salah menerapkan keputusan atau mengulangi investigasi, pertahankan.

Yang boleh dihilangkan atau dipadatkan adalah langkah rutin yang dapat dibangun ulang dari kode/commit/dokumentasi dan tidak punya konteks tambahan, output log/stack trace/dump panjang, perubahan mekanis, informasi sementara tanpa dampak lanjutan, serta duplikasi yang benar-benar sama. Ringkas diagnostik menjadi gejala penting, akar masalah, perbaikan, dan statusnya—bukan seluruh output. Keberadaan implementasi di kode atau Git **bukan alasan otomatis untuk menghapus konteks**: source code sering menjelaskan apa yang dilakukan, tetapi tidak menjelaskan mengapa keputusan dibuat, batasan yang disepakati, alternatif yang ditolak, atau apa yang belum diuji.

## Langkah

1. **Baca memori.** Baca `MEMORI.md` sebelum mengubahnya. Untuk berkas besar, baca bertahap sampai semua bagian yang akan ditata ulang terbaca; jangan menyimpulkan isi bagian yang belum dibaca.
2. **Kumpulkan fakta.** Periksa sumber relevan: keputusan pengguna, kode, konfigurasi, dokumentasi, diff/riwayat Git, dan hasil pemeriksaan. Bedakan fakta terverifikasi, keputusan pengguna, dan dugaan belum terverifikasi.
3. **Inventarisasi sebelum menulis.** Untuk tiap temuan penting, identifikasi apa yang perlu diketahui sesi berikutnya: fakta/keputusan, alasan, cakupan, batasan/konsekuensi, lokasi sumber, dan status verifikasi. Simpan unsur yang memang diperlukan; jangan wajibkan semua unsur untuk setiap catatan.
4. **Periksa duplikasi dan pemilik.** Perbarui paragraf yang sudah ada bila topiknya sama; gabungkan hanya fakta dengan makna yang benar-benar sama. Jika prosedur teknis dimiliki skill atau dokumentasi, simpan detail di sana dan rujuk dari memori, tetapi jangan hilangkan alasan atau konteks yang tidak tercatat pada sumber itu.
5. **Padatkan tanpa mengurangi makna.** Hapus pengulangan, kata pengisi, kronologi mekanis, dan rincian yang mudah dibangun ulang. Pertahankan informasi yang mencegah salah keputusan, pengulangan bug, atau klaim verifikasi palsu. Tidak ada target panjang atau batas karakter/kata.
6. **Perbarui keadaan dengan hati-hati.** Verifikasi informasi baru sebelum mengganti fakta lama. Tulis keadaan terkini; simpan riwayat sebelumnya bila menjelaskan migrasi, alasan, kompatibilitas, risiko, atau keputusan yang masih berdampak. Jangan menghapus catatan yang belum terbukti usang. Tandai hipotesis bernilai sebagai `belum terverifikasi`.
7. **Susun dan beri waktu.** Letakkan fakta pada kategori yang tepat; pecah subsection bila satu paragraf terlalu padat atau topiknya berbeda. Setiap perubahan isi wajib memperbarui penanda waktu berdasarkan jam sistem saat perubahan dalam zona `Asia/Jakarta` (WIB).
8. **Audit kelengkapan.** Cocokkan inventaris fakta penting dengan hasil akhir. Setiap fakta yang tidak dimasukkan harus memang duplikat, tidak relevan, sementara tanpa permintaan penyimpanan, sensitif, atau mudah ditemukan di sumber kanonis tanpa kehilangan konteks.
9. **Verifikasi berkas.** Pastikan Markdown benar, kategori tidak kosong/duplikat, format dipatuhi, tidak ada secret, dan semua fakta penting tetap terwakili.

## Struktur dan format

Gunakan heading deskriptif sesuai kebutuhan—misalnya konteks pengguna, alur kerja, komunikasi, proyek tertentu, desain/pustaka, atau riset. Daftar itu hanya contoh; tambahkan atau pecah subsection bila membantu pencarian. Jangan memaksakan topik berbeda ke satu kategori.

Aturan `MEMORI.md`:

1. Setiap heading yang berisi catatan wajib diikuti tepat satu paragraf; subsection juga satu paragraf masing-masing.
2. Jangan gunakan bullet, daftar bernomor, atau satu baris terpisah per fakta di dalam memori.
3. Jangan tulis tanggal pada isi paragraf. Satu-satunya tanggal/waktu berada tepat di bawah judul utama dengan format `> Diperbarui: YYYY-MM-DD HH:mm:ss WIB (Asia/Jakarta)`.
4. Gunakan bahasa Indonesia dan istilah teknis konsisten. Sertakan path serta nama fungsi/class/simbol yang membantu menemukan sumber; nomor baris hanya bila telah diverifikasi dan bermanfaat karena dapat berubah.
5. Tandai status secara jelas bila penting, misalnya `terverifikasi`, `belum terverifikasi`, atau `keputusan pengguna`. Bedakan pemeriksaan statis, CI, dan runtime/perangkat.

Tidak ada batas maksimum karakter, kata, kalimat, atau ukuran berkas. Jangan memangkas fakta penting untuk memenuhi target panjang atau membuat paragraf terlihat pendek. Jika memori menjadi panjang, hapus pengulangan atau pecah berdasarkan topik—bukan menghilangkan substansi. Aturan satu paragraf adalah format penyajian, bukan alasan mencampur banyak topik menjadi kalimat yang sulit dipahami.

## Yang tidak dilakukan

- Jangan menulis ulang atau meringkas seluruh memori hanya karena aturan keringkasan berubah; gunakan edit minimal.
- Jangan memangkas catatan lama secara retroaktif tanpa permintaan penataan ulang dan audit fakta satu per satu.
- Jangan menghapus konteks karena kode/Git sudah menunjukkan implementasinya, kecuali benar-benar duplikat dan tidak ada alasan, batasan, atau status tambahan.
- Jangan mengubah keputusan pengguna menjadi opini/dugaan agen atau mengklaim pemeriksaan yang tidak dilakukan.
- Jangan menyimpan nilai secret, kredensial, log panjang, atau data pribadi/sensitif yang tidak diperlukan.
- Jangan membuat berkas memori kedua atau commit otomatis.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia.
2. Permintaan eksplisit pengguna untuk menyimpan informasi wajib dipenuhi; jangan menolaknya karena informasi dianggap sementara, sudah ada di riwayat, atau membuat memori lebih panjang.
3. Keringkasan berarti menghapus pengulangan, bukan fakta. Kelengkapan keputusan, alasan, batasan, pengecualian, risiko, lokasi, dan status verifikasi harus terjaga.
4. Jangan menggunakan batas panjang buatan atau melewatkan fakta penting demi mengecilkan berkas.
5. Jika ragu apakah suatu fakta berpengaruh pada sesi mendatang, simpan versi ringkas dengan konteks/status yang jelas. Bila belum terverifikasi, tandai demikian.
6. Jangan menimpa informasi lama yang masih valid; perbarui selektif dan pertahankan riwayat yang masih menjelaskan keputusan atau risiko.
7. Jangan mencatat nilai rahasia atau mengarang fakta, versi, hasil tes, path, maupun waktu.
8. Setiap perubahan isi wajib memperbarui penanda waktu WIB di bagian atas. Perubahan memori tidak memerlukan commit kecuali pengguna memintanya.

## Checklist

- [ ] Memori dibaca sebelum edit dan bagian yang ditata ulang terbaca lengkap.
- [ ] Fakta, keputusan pengguna, dan dugaan dibedakan.
- [ ] Semua informasi penting, terutama alasan, batasan, pengecualian, risiko, dan status belum terverifikasi, tetap tercatat.
- [ ] Permintaan eksplisit pengguna tidak diabaikan karena panjang atau sifat sementara.
- [ ] Duplikasi dihapus tanpa menggabungkan fakta yang berbeda.
- [ ] Path, simbol, versi, referensi, dan status telah diperiksa.
- [ ] Tidak ada secret atau informasi sensitif yang tidak diperlukan.
- [ ] Setiap section satu paragraf dan tidak ada tanggal pada isi.
- [ ] Penanda pembaruan di bagian atas memakai waktu sistem Asia/Jakarta.
- [ ] Hasil akhir dicocokkan dengan inventaris agar tidak ada substansi penting yang terlewat.
- [ ] Tidak ada commit kecuali diminta.