---
name: memori
description: Gunakan saat menemukan informasi berguna yang perlu dipertahankan antar sesi, seperti keputusan arsitektur, konvensi, konfigurasi penting, root cause bug, batasan, konteks proyek yang tidak cukup dijelaskan oleh kode, maupun informasi baru mengenai keperibadian/preferensi pengguna. Skill ini mengatur pembaruan MEMORI.md di root proyek secara aman, sangat ringkas, dan tanpa duplikasi. Sifatnya global: berlaku untuk semua jenis repo (Flutter/Expo dan lain-lain), tidak terkait submodule docs tertentu.
---

# Memori Proyek

## Tujuan

Menjaga `MEMORI.md` di root proyek sebagai memori jangka panjang proyek agar konteks penting tidak hilang antar sesi, termasuk informasi mengenai keperibadian dan preferensi pengguna, tanpa mencatat hal yang sudah jelas dari kode atau riwayat git.

## File target

- Path: `MEMORI.md` (root proyek).
- File ini adalah satu-satunya tempat memori proyek. Jangan membuat file memori lain atau menyebar konteks ke file lain.
- Jika file belum ada, buat dengan struktur minimal yang didefinisikan di bawah sebelum menambah entri.

## Pemicu penggunaan

Gunakan skill ini saat:

- Pengguna meminta mencatat, menyimpan, atau mengingat sesuatu, termasuk informasi mengenai keperibadian atau preferensi pengguna.
- Menemukan keputusan arsitektur, konvensi, atau batasan yang tidak tertulis di kode.
- Menemukan root cause bug, workaround, atau kegagalan yang berharga untuk diingat.
- Menemukan konfigurasi penting (versi, path, env, port, secret location bukan nilainya) yang sering dibutuhkan.
- Menyelesaikan tugas yang mengubah pemahaman proyek.
- Sebelum menutup sesi, jika ada temuan berguna yang belum tercatat.

Jangan gunakan skill ini hanya untuk narasi progres rutin atau ringkasan tugas yang sudah tercakup commit/git log.

## Yang dicatat

- Keputusan arsitektur dan alasannya.
- Konvensi penamaan, struktur, dan workflow yang disepakati.
- Batasan teknis dan keamanan yang harus dihormati.
- Root cause bug penting dan cara memperbaikinya.
- Konfigurasi penting dan lokasinya (tanpa nilai rahasia).
- Dependensi/versi yang kritis dan alasan pemilihannya.
- Informasi mengenai keperibadian dan preferensi pengguna yang relevan untuk interaksi jangka panjang.
- Hal yang sengaja tidak dilakukan dan alasannya.
- Tautan referensi resmi yang sering dipakai.

## Yang tidak dicatat

- Nilai secret, token, password, atau kredensial apa pun.
- Output log, stack trace panjang, atau dump data.
- Informasi yang sudah jelas dari kode, README, atau git history.
- Hipotesis yang belum diverifikasi (catat sebagai "belum terverifikasi" hanya jika bernilai).
- Duplikasi entri yang sudah ada.

## Struktur dan Pola Memori

Gunakan heading kategori deskriptif berdasarkan isi dan kebutuhan repository, bukan template kronologis kaku yang memaksa semua informasi masuk ke kategori teknis yang sama.

**Struktur section bersifat fleksibel.** Kilo boleh dan wajib menambahkan heading section atau subsection baru apabila informasi penting tidak cocok secara tepat dengan kategori yang tersedia, membentuk topik mandiri yang perlu dipisahkan, atau section yang ada sudah terlalu luas sehingga pengelompokan baru membuat memori lebih jelas. Jangan memaksakan informasi ke kategori yang tidak sesuai hanya demi mempertahankan daftar heading lama. Sebelum membuat heading, periksa apakah topiknya sudah tercakup; hindari heading duplikat, terlalu spesifik untuk satu fakta sementara, atau kosong. Section baru tetap harus mengikuti seluruh aturan format: satu paragraf untuk setiap heading yang berisi informasi, tanpa bullet atau daftar bernomor.

Untuk memori yang merangkum konteks pengguna, gunakan pola kategori seperti berikut bila relevan:

```markdown
# Memori Pengguna dan Proyek

### Gambaran Umum

Paragraf tunggal tentang lingkungan, perangkat, dan konteks umum pengguna.

### Alur Kerja dan Preferensi Teknis

Paragraf tunggal tentang workflow, batasan, kebiasaan teknis, dan keputusan kerja.

### Komunikasi dan Bantuan Kode

Paragraf tunggal tentang bahasa, gaya jawaban, format rujukan kode, dan preferensi bantuan.

### Proyek `nama_proyek`

Paragraf tunggal tentang teknologi, arsitektur, fitur, status, serta path penting proyek.

### Proyek Aplikasi Lain

Paragraf tunggal yang mengelompokkan proyek lain yang masih relevan.

### Desain dan Pemilihan Pustaka

Paragraf tunggal tentang preferensi UI, arsitektur komponen, dan pertimbangan pemilihan pustaka.

### Riset dan Referensi Teknis

Paragraf tunggal tentang metode riset, sumber yang dipercaya, dan pola pencarian referensi.
```

**Aturan format wajib:**
1. Setiap section (setiap heading yang memiliki isi) wajib berisi tepat satu paragraf. Subsection boleh digunakan untuk memisahkan topik; masing-masing subsection juga hanya boleh memiliki satu paragraf.
2. Dilarang menggunakan daftar bullet, daftar bernomor, atau satu baris terpisah untuk setiap fakta.
3. **Dilarang mencantumkan tanggal pada isi section atau paragraf mana pun.** Jangan memakai awalan seperti `Pada 10 Desember 2026,`, format `[YYYY-MM-DD]`, atau penanda tanggal lain di dalam isi.
4. Satu-satunya lokasi tanggal pembaruan adalah bagian paling atas dokumen, tepat di bawah judul utama, dengan format `> Diperbarui: YYYY-MM-DD HH:mm:ss WIB (Asia/Jakarta)`.
5. Setiap kali Kilo membuat, mengubah, menambahkan, menghapus, atau menata ulang isi `MEMORI.md`, Kilo wajib memperbarui tanggal pada bagian atas menggunakan tanggal dan waktu sistem saat perubahan dilakukan, dikonversi ke zona waktu `Asia/Jakarta` (WIB, UTC+07:00). Jangan memakai tanggal asumsi atau tanggal dari isi catatan.
6. Jika satu section memuat beberapa fakta atau perubahan, gabungkan menjadi kalimat-kalimat berurutan dalam paragraf yang sama. Pisahkan kalimat dengan tanda baca yang sesuai, bukan dengan bullet atau baris baru.
7. Gunakan kategori deskriptif dan subsection tematik agar fakta yang berbeda tetap mudah ditemukan meskipun ditulis dalam satu paragraf.
8. Jangan membuat heading kosong atau paragraf deskripsi kategori yang hanya mengulang nama heading.
9. **Keringkasan wajib:** Setiap penambahan atau revisi harus memakai redaksi sesingkat mungkin. Gabungkan fakta terkait dan hapus pengulangan atau kata pengisi, tetapi jangan hilangkan informasi yang diperlukan untuk memahami keputusan dan menerapkannya, termasuk alasan, batasan, path, status verifikasi, dan referensi penting.

**Pola paragraf adalah aturan penyajian, bukan alasan untuk menghapus atau mengganti isi memori lama.** Saat menata ulang, pertahankan seluruh fakta, alasan, path, status verifikasi, dan referensi yang masih berlaku. Hilangkan tanggal yang tertanam pada isi tanpa menghilangkan substansi keputusan atau perubahan.


## Prosedur pembaruan

1. Baca `MEMORI.md` di root proyek terlebih dahulu. Jika tidak ada, buat dengan struktur minimal.
2. Tentukan bagian yang tepat untuk informasi baru. Jika tidak ada section yang sesuai, buat section atau subsection baru dengan nama deskriptif; jangan memaksakan informasi ke kategori yang tidak relevan. Pastikan topiknya belum tercakup dan section baru memiliki isi yang cukup bermakna.
3. Periksa duplikasi: jika informasi sudah ada, perbarui isi entri yang ada alih-alih menambah duplikat. Jangan menambahkan tanggal ke dalam paragraf. Gunakan `reply_to`/konteks jika perlu, tetapi cukup edit langsung.
4. Tambahkan informasi baru sebagai kalimat di dalam paragraf section yang sesuai tanpa mencantumkan tanggal pada isi paragraf.
5. Perbarui penanda tanggal di bagian paling atas menjadi tanggal sistem saat ini dengan format `> Diperbarui: YYYY-MM-DD HH:mm:ss WIB (Asia/Jakarta)`. Lakukan ini pada setiap perubahan isi, bukan hanya saat pertama kali membuat file.
6. Tulis setiap section dalam satu paragraf sepadat mungkin; gabungkan fakta terkait dan hapus pengulangan tanpa menghilangkan detail penting.
7. Jangan menulis ulang seluruh file; gunakan edit minimal pada bagian yang relevan. Jika diperlukan penataan kategori, pindahkan entri tanpa menghilangkan fakta, alasan, path, status verifikasi, atau referensi yang masih berlaku.
8. Setelah memperbarui, verifikasi file terbaca dengan benar (tidak rusak format Markdown), tanggal hanya muncul pada penanda pembaruan di bagian atas, dan penandanya sesuai tanggal sistem.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia.
2. Jangan mencatat secret atau nilai sensitif; catat hanya lokasi/kunci, bukan nilainya.
3. Jangan menimpa informasi lama yang masih valid; tambahkan atau perbarui secara selektif. Perubahan format tidak boleh menghapus riwayat, keputusan, detail teknis, maupun konteks yang masih relevan.
4. Jangan mengarang tanggal, versi, atau fakta. Gunakan hanya yang terverifikasi dari kode/konfigurasi/eksekusi.
5. Jika informasi kontradiktif dengan memori lama, perbarui kalimat terkait tanpa menambahkan tanggal ke isi; pertahankan konteks perubahan melalui uraian faktual, bukan penanda tanggal inline.
6. Jangan mencatat hal yang bersifat sementara atau hanya relevan untuk satu tugas kecuali diminta pengguna.
7. Perubahan memori tidak memerlukan commit kecuali pengguna memintanya. Jangan commit otomatis.

## Format Entri

- Tulis setiap section sebagai tepat satu paragraf.
- Jangan tulis tanggal pada isi section atau paragraf. Tanggal dan waktu hanya dicantumkan pada penanda `> Diperbarui: YYYY-MM-DD HH:mm:ss WIB (Asia/Jakarta)` di bagian paling atas dokumen.
- Gunakan em dash (`—`) untuk memisahkan fakta dan alasan jika membantu keterbacaan.
- Gabungkan beberapa fakta dalam satu paragraf dengan kalimat yang jelas dan tanda baca yang tepat.
- Jangan gunakan bullet, daftar bernomor, atau format `- [YYYY-MM-DD]`.
- Gunakan istilah teknis yang konsisten dengan proyek.
- Hindari opini; catat fakta dan keputusan.

Contoh:

```markdown
### Konfigurasi

Backend memakai SQLite dan filesystem sebagai keputusan awal untuk menjaga biaya tetap rendah. `expo-dev-client` wajib tersedia sebelum Development Build dan tidak boleh dipasang diam-diam di CI.
```

## Checklist

- [ ] `MEMORI.md` di root proyek dibaca sebelum edit.
- [ ] Informasi baru terverifikasi dan berguna jangka panjang.
- [ ] Tidak ada duplikasi atau secret.
- [ ] Format kategori deskriptif digunakan sesuai konteks, tanpa menghilangkan isi lama.
- [ ] Seluruh informasi lama yang masih relevan tetap dipertahankan saat penataan ulang.
- [ ] Penanda `> Diperbarui: YYYY-MM-DD HH:mm:ss WIB (Asia/Jakarta)` di bagian paling atas memakai tanggal dan waktu sistem zona Asia/Jakarta saat perubahan terakhir.
- [ ] Tidak ada tanggal pada isi section atau paragraf.
- [ ] Redaksi penambahan/revisi sudah sesingkat mungkin tanpa pengulangan atau kehilangan informasi penting.
- [ ] File terbaca dengan benar setelah edit.
