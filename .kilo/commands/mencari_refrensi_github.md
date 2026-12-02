# Cari Repository GitHub Serupa

## Tujuan

Mencari sebanyak mungkin repository GitHub yang relevan dengan proyek aktif, berdasarkan kategori aplikasi, fungsi, framework, bahasa pemrograman, dan teknologi yang digunakan proyek tersebut.

Command ini bersifat GLOBAL dan DINAMIS. Jangan mengasumsikan proyek selalu menggunakan framework, bahasa pemrograman, atau kategori tertentu.

## 1. Identifikasi Proyek Aktif

Sebelum melakukan pencarian:

1. Baca `README.md` di root repository.
2. Identifikasi secara menyeluruh:
   - Nama dan tujuan proyek.
   - Kategori aplikasi.
   - Fungsi utama.
   - Fitur-fitur utama.
   - Framework.
   - Bahasa pemrograman utama.
   - SDK dan teknologi pendukung.
   - Platform target.
3. Periksa file konfigurasi dan struktur proyek untuk memverifikasi informasi tersebut.
4. Jika repository menggunakan beberapa framework atau bahasa, identifikasi teknologi yang benar-benar digunakan untuk membangun aplikasi utama.
5. Jangan menggunakan asumsi dari nama folder, nama repository, atau README saja jika terdapat informasi yang bertentangan.

**Penting:** Semua kriteria pencarian harus mengikuti proyek aktif, bukan mengikuti contoh atau proyek sebelumnya.

## 2. Persiapan File Referensi

Gunakan `link_repo_referensi.md` di root repository.

- Jika tersedia, baca seluruh isinya.
- Jika belum tersedia, buat file tersebut dalam keadaan kosong.
- Jangan pernah mengisi, mengedit, menghapus, atau memformat ulang isinya.
- File tersebut hanya boleh diisi oleh pengguna.
- Semua URL repository yang sudah tercantum wajib dikecualikan dari hasil.

## 3. Susun Strategi Pencarian Dinamis

Buat sebanyak mungkin variasi kata kunci berdasarkan hasil identifikasi proyek.

Gunakan beberapa kelompok pencarian:

1. Nama kategori aplikasi.
2. Sinonim kategori.
3. Fungsi utama aplikasi.
4. Sinonim fungsi utama.
5. Fitur-fitur spesifik.
6. Istilah teknis yang berkaitan.
7. Kombinasi kategori dan fitur.
8. Kombinasi framework dan fungsi.
9. Kombinasi bahasa pemrograman dan kategori.
10. Istilah alternatif yang mungkin digunakan developer lain.

Jangan hanya mencari berdasarkan nama proyek.

Gunakan beberapa kombinasi kata kunci agar repository yang menggunakan istilah berbeda tetap dapat ditemukan.

Lakukan pencarian melalui GitHub Repository Search dengan filter bahasa yang sesuai dengan proyek aktif.

Contoh URL pencarian harus dibuat secara dinamis:

`https://github.com/search?q={kata_kunci}+language%3A{bahasa}&type=repositories&s=stars&o=desc`

Gunakan pagination dan variasi kata kunci untuk memperluas cakupan pencarian.

Jangan berhenti setelah menemukan beberapa repository.

## 4. Filter Bahasa Pemrograman

Bahasa pemrograman utama merupakan persyaratan wajib.

1. Periksa tab Languages pada setiap repository.
2. Identifikasi bahasa dengan persentase terbesar.
3. Pastikan bahasa dominan sama dengan bahasa utama proyek aktif.
4. Jangan memasukkan repository yang bahasa utamanya berbeda.
5. Bahasa tambahan diperbolehkan selama bahasa utama tetap sesuai.

Contoh penerapan dinamis:

- Proyek Flutter dengan bahasa utama Dart → prioritaskan repository dengan Dart sebagai bahasa dominan.
- Proyek React Native Expo dengan bahasa utama TypeScript → prioritaskan repository dengan TypeScript sebagai bahasa dominan.
- Proyek dengan framework lain → gunakan bahasa utama yang ditemukan saat identifikasi.

Jangan mengunci daftar bahasa atau framework dalam command ini.

## 5. Filter Framework dan SDK

Setelah bahasa sesuai, verifikasi framework dan SDK repository.

Aturannya:

- Identifikasi framework proyek aktif terlebih dahulu.
- Prioritaskan repository dengan framework yang sama.
- Verifikasi framework melalui file konfigurasi dan dependency.
- Periksa SDK yang digunakan.
- Jangan menyimpulkan penggunaan framework hanya berdasarkan bahasa pemrograman.

Jika framework memiliki beberapa varian atau cara implementasi, pisahkan hasilnya berdasarkan teknologi yang benar-benar digunakan.

Contohnya:

- Framework utama dengan SDK resminya.
- Framework utama tanpa SDK tersebut.
- Framework utama dengan integrasi native.
- Library atau modul pendukung yang kompatibel.

Gunakan pengelompokan yang relevan dengan framework proyek aktif. Jangan membuat kategori yang tidak diperlukan.

**Jangan mencampurkan repository dari framework berbeda hanya karena bahasa pemrogramannya sama.**

## 6. Filter Kategori dan Relevansi

Repository harus memiliki hubungan yang jelas dengan proyek aktif.

Urutan prioritas:

1. Kategori dan fungsi utama sama.
2. Kategori sama dengan fitur berbeda.
3. Fungsi utama sama dengan implementasi berbeda.
4. Memiliki fitur spesifik yang relevan.
5. Library atau modul pendukung yang dapat digunakan dalam proyek.

Jangan memasukkan repository hanya karena memiliki kesamaan kata kunci.

Jika repository hanya menyediakan satu fitur pendukung, kelompokkan secara terpisah dan jelaskan relevansinya.

## 7. Filter Aktivitas Repository

Hanya tampilkan repository yang memenuhi ketentuan:

- Terakhir diperbarui maksimal 6 bulan sebelum tanggal pencarian.
- Tidak diarsipkan.
- Source code dapat diakses.
- Tanggal pembaruan dapat diverifikasi.

Gunakan informasi `Updated at` dari GitHub.

Jangan menggunakan tanggal rilis terakhir sebagai pengganti tanggal pembaruan repository.

## 8. Verifikasi Repository

Periksa setiap kandidat:

- Nama dan URL repository.
- Deskripsi.
- Jumlah stars.
- Tanggal pembaruan terakhir.
- Bahasa utama beserta persentasenya.
- Framework.
- SDK.
- Kategori.
- Kesesuaian dengan proyek aktif.

Gunakan README, Languages, package manifest, konfigurasi, dan source code jika diperlukan.

Jangan mengarang informasi yang tidak dapat diverifikasi.

Jika persyaratan wajib tidak dapat diverifikasi, jangan masukkan repository tersebut ke hasil utama.

## 9. Penyaringan Akhir

Sebelum menyajikan hasil:

- Hapus repository duplikat.
- Hapus repository yang sudah ada di `link_repo_referensi.md`.
- Hapus repository dengan bahasa utama berbeda.
- Hapus repository dengan framework yang tidak sesuai.
- Hapus repository yang tidak relevan dengan kategori proyek.
- Hapus repository yang terakhir diperbarui lebih dari 6 bulan.
- Hapus repository yang diarsipkan.

Jangan membatasi jumlah hasil secara artifisial. Tampilkan semua repository yang berhasil ditemukan dan memenuhi seluruh persyaratan.

## 10. Format Output

Kelompokkan berdasarkan framework, varian SDK, dan kategori yang relevan dengan proyek aktif.

Urutkan setiap kelompok berdasarkan jumlah stars dari tertinggi ke terendah.

Gunakan format:

### [Nama Framework / Teknologi]

| No. | Repository        | Stars | Bahasa Utama        | Updated | Deskripsi         |
| --- | ----------------- | ----: | ------------------- | ------- | ----------------- |
| 1   | [owner/repo](URL) |   10k | Bahasa (persentase) | Tanggal | Deskripsi singkat |

Sertakan:

- Nama repository.
- URL langsung GitHub.
- Stars.
- Bahasa dominan dan persentasenya.
- Framework dan SDK.
- Tanggal pembaruan terakhir.
- Deskripsi singkat.

Buat kelompok tambahan jika ditemukan repository pendukung yang relevan.

Jangan mencampurkan hasil dari framework berbeda dalam satu kelompok.

## 11. Ringkasan Hasil

Tampilkan ringkasan:

- Total repository yang ditemukan.
- Total repository yang lolos seluruh filter.
- Total duplikat.
- Total yang sudah tercantum dalam file referensi.
- Total yang tidak sesuai bahasa.
- Total yang tidak sesuai framework.
- Total yang tidak relevan dengan kategori.
- Total yang tidak aktif atau diarsipkan.

Sertakan tautan pencarian GitHub yang digunakan agar pengguna dapat menelusuri hasil lainnya.

## 12. Batasan Pekerjaan

Command ini hanya bertugas melakukan pencarian dan analisis repository.

DILARANG:

- Mengubah source code.
- Mengubah konfigurasi proyek.
- Mengubah README.
- Mengubah rules, skills, commands, atau memori.
- Mengisi atau mengubah isi `link_repo_referensi.md`.
- Melakukan commit atau push.
- Melakukan perubahan Git lainnya.

Satu-satunya perubahan yang diperbolehkan adalah membuat `link_repo_referensi.md` dalam keadaan kosong jika file tersebut belum tersedia.

Jangan melakukan pekerjaan tambahan di luar ruang lingkup command ini.
