# Muat Skill yang Relevan

## Tujuan

Memuat seluruh skill yang relevan dengan pekerjaan atau topik yang sedang dibahas. Skill harus ditemukan secara dinamis berdasarkan konteks repositori dan kebutuhan tugas, bukan hanya berdasarkan daftar nama yang ditentukan sebelumnya.

## Prosedur

### 1. Pahami repositori terlebih dahulu

Sebelum mencari atau memuat skill:

1. Periksa direktori kerja dan identifikasi repositori aktif.
2. Baca `README.md` di root repositori untuk memahami tujuan, kategori, teknologi, framework, dan arsitektur proyek.
3. Baca seluruh instruksi proyek yang berlaku, termasuk `AGENTS.md`, `CLAUDE.md`, atau file instruksi sejenis jika tersedia.
4. Identifikasi struktur direktori dan lokasi konfigurasi skill.
5. Jika repositori menggunakan submodule, periksa konfigurasi dan SHA yang sedang dipatok oleh repositori induk. Jangan menggunakan versi submodule yang tidak sesuai dengan SHA tersebut.

Jangan mengasumsikan jenis proyek hanya berdasarkan nama folder atau nama repositori.

### 2. Identifikasi kebutuhan skill

Analisis permintaan pengguna dan tentukan:

- Topik utama pekerjaan.
- Teknologi, bahasa pemrograman, framework, dan SDK yang terlibat.
- Jenis pekerjaan, seperti analisis, pengembangan fitur, debugging, pengujian, dokumentasi, atau konfigurasi.
- Area kode dan komponen proyek yang mungkin terdampak.
- Pengetahuan khusus yang diperlukan untuk menyelesaikan pekerjaan.

### 3. Temukan skill secara dinamis

Cari skill dari seluruh lokasi yang berlaku, termasuk:

- Skill global.
- Skill tingkat workspace.
- Skill tingkat repositori.
- Skill dari plugin yang tersedia.
- Skill yang dirujuk oleh skill lain.

Jangan hanya mencari berdasarkan nama file. Periksa deskripsi dan isi `SKILL.md` untuk mengetahui relevansinya.

Jangan membatasi pencarian hanya pada satu direktori jika proyek memiliki lokasi skill tambahan.

### 4. Seleksi skill

Pilih semua skill yang memiliki hubungan nyata dengan pekerjaan.

Prioritaskan:

1. Skill yang secara langsung menangani tugas.
2. Skill teknologi atau framework yang digunakan.
3. Skill yang mengatur prosedur dan standar proyek.
4. Skill pendukung yang menjadi dependensi skill utama.
5. Skill tambahan yang diperlukan untuk menyelesaikan pekerjaan dengan benar.

Hindari memuat skill yang tidak berhubungan hanya karena memiliki kata kunci serupa.

### 5. Muat isi skill secara lengkap

Untuk setiap skill terpilih:

1. Baca seluruh isi `SKILL.md`, bukan hanya bagian deskripsi.
2. Ikuti referensi ke file pendukung, dokumentasi, dan skill dependensi yang disebutkan.
3. Baca file pendukung yang relevan sebelum melanjutkan pekerjaan.
4. Patuhi instruksi, batasan, urutan kerja, dan prosedur yang ditentukan oleh skill.
5. Jika ada instruksi yang bertentangan, identifikasi konflik dan ikuti hierarki instruksi yang berlaku. Jangan mengabaikan aturan proyek.

Jangan menyatakan suatu skill sudah dimuat jika isinya belum benar-benar dibaca.

### 6. Verifikasi pemuatan

Sebelum menyelesaikan perintah:

- Pastikan semua skill yang relevan telah ditemukan dan dibaca.
- Pastikan dependensi skill yang diperlukan sudah dimuat.
- Pastikan tidak ada instruksi penting dari skill yang terlewat.
- Catat skill yang tidak dapat diakses beserta alasannya.

Jika lokasi skill tidak dapat diakses, jangan mengarang isi atau menganggap skill tersebut sudah dimuat.

## Format Laporan

Setelah proses selesai, tampilkan ringkasan:

**Konteks proyek**

- Nama dan kategori proyek.
- Bahasa pemrograman dan framework utama.
- Jenis pekerjaan yang sedang dilakukan.

**Skill berhasil dimuat**

- Nama skill.
- Lokasi file.
- Alasan relevansi.

**Skill pendukung**

- Nama skill dan dependensinya, jika ada.

**Skill tidak dapat dimuat**

- Nama atau lokasi skill.
- Alasan kegagalan akses, jika ada.

**Status**

- Berhasil jika semua skill yang diperlukan telah dimuat.
- Sebagian jika masih ada skill relevan yang tidak dapat diakses.
- Gagal jika konteks proyek atau skill utama tidak dapat diperiksa.

## Batasan

- Perintah ini hanya bertugas membaca dan memuat skill.
- Jangan mengubah kode, konfigurasi, aturan, skill, dokumentasi, atau file proyek lainnya.
- Jangan membuat skill baru.
- Jangan menjalankan implementasi pekerjaan yang sedang dibahas.
- Jangan menganggap pencarian skill selesai hanya karena menemukan satu skill yang relevan.
- Jangan meminta pengguna menyebutkan nama skill jika skill dapat ditemukan melalui pemeriksaan repositori.
- Jangan mengulang pembacaan file yang sama tanpa alasan.
