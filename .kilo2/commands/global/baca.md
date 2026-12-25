---
description: Baca ulang hanya file yang sedang menjadi topik pembicaraan aktif atau yang secara eksplisit disebut pengguna.
agent: code
---

# Baca Ulang File dalam Topik Pembicaraan

## Tujuan

Memaksa agent membaca ulang file yang benar-benar berkaitan dengan permintaan aktif dari isi file terbaru pada workspace, sebelum memberikan analisis, diagnosis, jawaban teknis, atau rekomendasi. File target ditentukan dari topik pembicaraan yang sedang aktif pada sesi ini, bukan dari seluruh tab editor yang terbuka.

**Pemanggilan `/baca` berarti melakukan pembacaan baru. Dilarang menganggap file sudah terbaca hanya karena isinya pernah muncul di percakapan, pernah dianalisis pada sesi sebelumnya, tersimpan dalam ringkasan, atau sudah ada dalam ingatan agent.**

Command ini hanya membaca dan menganalisis. Jangan mengubah file, konfigurasi, dependency, Git, maupun sumber daya proyek.

## Aturan Mutlak

1. Baca ulang file dari workspace aktif pada setiap pemanggilan command ini. Jangan menggunakan potongan kode, hasil pembacaan lama, ringkasan percakapan, cache konteks, atau ingatan sebagai pengganti pembacaan aktual.
2. Gunakan tool `Read` untuk membuka kembali setiap file yang telah diidentifikasi. Pastikan sumbernya adalah file pada workspace/repository yang sedang dikerjakan, bukan salinan dari percakapan atau branch remote yang berbeda.
3. Baca hanya file yang sedang dalam topik pembicaraan aktif: file yang disebut atau dilampirkan pengguna pada permintaan aktif, file yang menjadi subjek pertanyaan pengguna terakhir dalam topik yang sama, atau file aktif editor yang path-nya tersedia dan berkaitan dengan topik itu. Jangan membaca semua tab terbuka hanya karena tab tersebut sedang terbuka, dan jangan memperluas pembacaan ke file import, pemanggil, aliran data, state, konfigurasi, atau dependensi yang tidak sedang dibahas. Penelusuran hubungan antarfile hanya dilakukan pada mode lintas file yang diminta pengguna secara eksplisit pada permintaan aktif.
4. Baca keseluruhan isi setiap file yang relevan, bukan hanya beberapa baris di sekitar kata kunci. Jika file terlalu panjang untuk satu pembacaan, baca secara bertahap dari awal sampai akhir dan pastikan tidak ada rentang yang terlewat.
5. Pada mode satu file atau file dalam topik pembicaraan, berhenti setelah seluruh isi file target selesai dibaca. Pada mode lintas file, lanjutkan penelusuran sampai hubungan penting yang diminta telah diperiksa.
6. Jika suatu file tidak dapat dibaca, output terpotong, atau path tidak ditemukan, laporkan hambatan tersebut. Jangan mengklaim file itu sudah dibaca.
7. Jangan mengubah atau memperbaiki file. Jika ditemukan masalah, sampaikan temuan dan lokasi; implementasi harus dilakukan melalui instruksi pengguna yang terpisah.
8. Jangan membaca seluruh repository tanpa alasan. Fokus pada file yang memiliki hubungan nyata dengan tujuan tugas, tetapi jangan mempersempit cakupan hanya demi menghemat pembacaan.

## Prosedur Wajib

### 0. Tentukan target — hanya file dalam topik pembicaraan aktif

Tentukan target berdasarkan urutan berikut:

1. **Path/file disebut atau dilampirkan pengguna pada permintaan aktif:** baca ulang hanya file yang disebut atau dilampirkan itu.
2. **Pengguna tidak menyebut path, tetapi percakapan aktif membahas file tertentu:** baca ulang hanya file yang menjadi subjek topik yang sedang dibahas, misalnya file pada lampiran permintaan aktif, referensi `path/file:baris` yang sedang ditanya pengguna, atau file yang disebut pengguna pada pertanyaan berurutan dalam topik yang sama.
3. **Pengguna menyebut fitur atau topik tanpa nama file:** bila file implementasinya sudah menjadi bagian topik yang sedang dibahas, baca file tersebut. Bila belum ada file topik yang teridentifikasi, cari secara terbatas file implementasi yang benar-benar berkaitan langsung dengan fitur/topik itu, lalu baca hanya file titik awal topik tersebut.

Aturan default topik pembicaraan:

- Identifikasi file topik dari permintaan aktif pengguna: path yang disebut, lampiran file, referensi file dan nomor baris, atau nama file/simbol yang sedang ditanya.
- Jawaban atau kutipan agent pada giliran sebelumnya hanya boleh menjadi petunjuk topik bila permintaan aktif pengguna masih membahas file atau subjek yang sama. Jangan membaca file hanya karena file itu pernah dibaca atau disebut pada topik lama yang sudah berganti.
- Bila topik berpindah ke file lain, tinggalkan file topik lama dan baca hanya file topik terkini.
- Bila beberapa file sedang dibahas dalam satu topik yang sama, baca hanya file-file yang sedang dibahas itu.
- Metadata editor pada `environment_details` (`activeFile`, `openTabs`, `visibleFiles`) hanya boleh menjadi petunjuk pendukung bila file tersebut sejalan dengan topik aktif. Keberadaan file pada tab terbuka saja tidak cukup untuk menjadikannya target.
- **Jangan membaca semua tab terbuka, dan jangan mencari atau membaca file import, caller, callee, dependency, komponen terkait, konfigurasi, test, atau file lain yang tidak sedang dibahas.** Jangan menjalankan pencarian repository untuk memperluas cakupan di luar kebutuhan menemukan file titik awal topik pada butir 3 di atas.
- Jangan menganggap pemanggilan `/baca` tanpa argumen sebagai permintaan analisis fitur atau audit dependensi.
- Setelah seluruh file topik yang teridentifikasi selesai dibaca, laporkan setiap path dan status pembacaannya.
- Jika tidak ada file topik yang dapat diidentifikasi secara pasti dari permintaan aktif, percakapan dalam topik yang sama, lampiran, atau metadata file aktif yang sejalan dengan topik, jangan menebak, jangan membaca semua tab, dan jangan meminta pengguna mengetik path; laporkan bahwa file yang sedang menjadi topik pembicaraan tidak dapat diidentifikasi dari konteks command.

Penelusuran lintas file di luar file topik pembicaraan hanya dilakukan apabila pengguna secara eksplisit meminta dependensi/import, alur antarfile, pemanggil, implementasi fitur, atau cakupan pembacaan yang lebih luas. Jangan memperluas cakupan hanya karena agent mengetahui ada file lain yang terhubung.

### 1. Tetapkan konteks pembacaan

Tentukan konteks minimum sesuai mode:

**Mode target eksplisit (path/file disebut pengguna):**

1. Pastikan setiap path yang disebut benar-benar merupakan file pada workspace aktif.
2. Baca hanya file target dari workspace/working tree aktif, termasuk perubahan yang belum di-commit.
3. Jangan membuka README, manifest, konfigurasi, dependency, test, atau source file lain hanya untuk memperluas pembacaan.
4. Tetap patuhi instruksi dan rules yang sudah berlaku pada sesi Kilo. Baca dokumen aturan tambahan hanya jika diwajibkan dan belum tersedia dalam konteks sesi.

**Mode file dalam topik pembicaraan (tidak ada target eksplisit):**

1. Identifikasi file topik dari permintaan aktif: lampiran file, path yang disebut, referensi file dan nomor baris, atau nama file yang sedang ditanya pengguna.
2. Bila pertanyaan aktif melanjutkan topik sebelumnya tanpa menyebut ulang path, gunakan file yang menjadi subjek topik berurutan terakhir itu, sepanjang topiknya masih sama.
3. Metadata editor (`activeFile`, `openTabs`, `visibleFiles`) hanya menjadi petunjuk pendukung bila file tersebut sejalan dengan topik aktif; abaikan tab lain yang tidak sedang dibahas.
4. Hilangkan path duplikat dan pastikan setiap file topik adalah file workspace, bukan terminal atau tab khusus.
5. Baca setiap file topik tersebut dari workspace/working tree aktif, termasuk perubahan yang belum di-commit.
6. Jangan membuka file di luar topik pembicaraan hanya untuk menelusuri import, manifest, konfigurasi, dependency, test, atau source file terkait.
7. Jika file topik tidak dapat dipastikan, jangan menebak dan jangan membaca semua tab; catat keterbatasan itu dalam laporan.

**Mode lintas file (hanya jika diminta pengguna):**

1. Pahami fitur, alur, dan hasil yang diminta.
2. Identifikasi root workspace dan repository yang benar-benar terkait.
3. Periksa struktur direktori dan aturan proyek yang relevan.
4. Baca konfigurasi, manifest, versi teknologi, atau SHA submodule hanya jika diperlukan untuk memahami hubungan yang sedang ditelusuri.
5. Gunakan working tree aktif, termasuk perubahan yang belum di-commit. Jangan mengganti isinya dengan branch remote.

### 2. Susun daftar file kandidat

Tentukan cakupan sebelum membuat daftar file:

- **Mode target eksplisit** — jika pengguna menyebut path/file, daftar kandidat hanya berisi file yang disebut.
- **Mode file dalam topik pembicaraan** — jika pengguna hanya menjalankan `/baca` tanpa target, daftar kandidat berisi hanya file yang sedang menjadi subjek topik pembicaraan aktif, setelah duplikasi dihapus. Tab terbuka yang tidak dibahas dalam topik tidak dimasukkan.
- **Mode lintas file** — hanya jika pengguna meminta penelusuran fitur, dependensi/import, pemanggil, alur antarfile, atau beberapa file di luar file topik. Dalam mode ini, susun daftar berdasarkan bukti implementasi aktual, bukan tebakan.

Pada mode target eksplisit dan mode file dalam topik pembicaraan, jangan menjalankan inventarisasi atau pencarian repository untuk memperluas cakupan, kecuali pencarian terbatas untuk menemukan file titik awal topik sebagaimana diatur pada langkah 0 butir 3. Kategori pada tabel berikut hanya dipertimbangkan dalam mode lintas file.

Periksa kategori berikut sesuai relevansi:

| Kategori                   | File yang perlu dicari                                                                                                                                                       |
| -------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Target utama               | File layar, komponen, class, fungsi, service, modul, atau konfigurasi yang disebut pengguna atau menjadi titik awal masalah.                                                 |
| Pemanggil dan penggunaan   | Semua tempat yang memanggil, mengimpor, mendaftarkan, menghubungkan, atau menggunakan target utama.                                                                          |
| Dependensi langsung        | Modul, helper, hook, provider, store, model, type, interface, konstanta, utilitas, dan package lokal yang dipakai target.                                                    |
| Alur data                  | Sumber data, validasi, transformasi, penyimpanan, cache, API, database, event, callback, dan tujuan akhir data.                                                              |
| State dan lifecycle        | State management, subscription, listener, effect, lifecycle, cleanup, timer, dan proses asynchronous yang berhubungan.                                                       |
| UI dan navigasi            | Screen/route, parent-child component, navigasi, modal, overlay, tema, style, dan komponen bersama yang memengaruhi tampilan atau interaksi.                                  |
| Native dan platform        | Native module, bridge, Kotlin/Java/Swift, manifest, permission, Gradle, konfigurasi platform, dan integrasi perangkat bila terlibat.                                         |
| Konfigurasi dan dependency | Manifest package, lockfile, konfigurasi compiler, linter, analyzer, formatter, build, dan file environment contoh yang relevan. Jangan membuka secret atau nilai kredensial. |
| Pengujian dan dokumentasi  | Test, fixture, mock, contoh, dokumentasi internal, serta kontrak API yang menjelaskan perilaku yang sedang diperiksa.                                                        |

Pada mode satu file atau file dalam topik pembicaraan, abaikan seluruh kategori tambahan di tabel ini. Pada mode lintas file, pertimbangkan kategori yang benar-benar diperlukan; jangan membaca kategori yang tidak relevan.

### 3. Telusuri hubungan antarfile (hanya jika diminta)

Bagian ini **tidak dijalankan pada mode satu file atau file dalam topik pembicaraan**. Jalankan hanya jika pengguna meminta dependensi/import, pemanggil, alur antarfile, atau analisis fitur yang memang memerlukan beberapa file.

Dalam mode lintas file, lakukan pencarian untuk menemukan hubungan yang tidak terlihat dari file target saja:

1. Cari seluruh import, export, pemanggilan fungsi, penggunaan class, pendaftaran module, route, event, dan referensi simbol yang relevan.
2. Telusuri hubungan ke arah pemanggil (_caller/upstream_) dan ke arah dependensi atau pemanggilan lanjutan (_callee/downstream_).
3. Periksa apakah satu fungsi dipakai di lebih dari satu tempat dan apakah perubahan/perilaku yang dibahas dapat memengaruhi pemanggil lain.
4. Untuk bug, telusuri alur dari pemicu sampai hasil atau efek sampingnya. Jangan menyimpulkan akar masalah dari satu file.
5. Gunakan `rg` jika tersedia. Jika gagal atau tidak tersedia, gunakan `grep`, `grep -r`, `find`, atau mekanisme pencarian lain yang tersedia.
6. Setelah path diketahui, buka file secara langsung dengan `Read`. Jangan menggunakan hasil pencarian teks sebagai pengganti pembacaan file.

### 4. Baca ulang setiap file secara aktual

Untuk setiap path dalam daftar kandidat yang dinyatakan relevan:

1. Panggil `Read` kembali pada file tersebut meskipun file pernah dibaca sebelumnya pada percakapan atau sesi yang sama.
2. Baca isi dari workspace aktif, bukan dari potongan kode yang disalin pada chat.
3. Periksa seluruh file untuk memahami import, deklarasi, implementasi, komentar, kondisi, error handling, dan relasi antarbagian.
4. Jika output tool memiliki batas panjang, lanjutkan dengan rentang berikutnya sampai EOF. Pastikan rentang pembacaan saling menyambung dan tidak ada baris yang terlewat.
5. Jika file menggunakan symlink, pastikan targetnya valid dan baca konten target yang benar-benar digunakan.
6. Jika file merupakan file generated, vendor, atau dependency eksternal, tentukan apakah isinya benar-benar diperlukan. Jangan membaca direktori dependency secara massal; cukup baca deklarasi/API atau bagian yang relevan.
7. Catat path, alasan relevansi, rentang baris yang terbaca, dan status kelengkapan.

**Larangan:** Jangan menandai file sebagai sudah dibaca berdasarkan pencarian `rg`, preview editor, diff, nama file, metadata, atau ringkasan AI. Harus ada pembacaan isi file yang aktual.

### 5. Perluas atau persempit cakupan berdasarkan bukti

Pada mode target eksplisit dan mode file dalam topik pembicaraan, jangan memperluas cakupan di luar file target atau file topik yang teridentifikasi.

Pada mode lintas file, setelah membaca kandidat awal:

- Tambahkan file lain jika ditemukan import, pemanggilan, referensi simbol, alur data, konfigurasi, atau efek samping yang belum diperiksa.
- Hapus kandidat dari daftar hanya jika setelah pemeriksaan terbukti tidak memiliki hubungan dengan pekerjaan.
- Jangan membaca file yang tidak berkaitan hanya untuk memperbesar daftar.
- Ulangi pencarian dan pembacaan sampai tidak ada dependensi penting atau jalur pemanggilan yang belum diperiksa.
- Jika hubungan suatu file belum dapat dipastikan, baca file tersebut atau laporkan ketidakpastiannya. Jangan menganggapnya tidak relevan tanpa bukti.

### 6. Periksa konsistensi dan kebaruan bacaan

Sebelum menyimpulkan:

1. Pastikan setiap file relevan dibaca ulang pada pemanggilan command saat ini.
2. Pastikan yang dibaca adalah versi workspace aktif, termasuk perubahan lokal yang belum di-commit.
3. Pastikan seluruh rentang file panjang sudah terbaca.
4. Pada mode lintas file, pastikan referensi penting dari hasil penelusuran sudah masuk ke daftar baca. Pada mode satu file, langkah ini tidak berlaku.
5. Jika diketahui ada perubahan file setelah pembacaan dilakukan, baca ulang file tersebut sebelum menyelesaikan laporan.
6. Jangan menyatakan isi file "terbaru" apabila file gagal dibaca atau sumber bacaan tidak dapat dipastikan.

### 7. Buat catatan cakupan pembacaan

Simpan daftar verifikasi selama menjalankan command dengan format. Pada mode target eksplisit, catatan berisi file yang disebut pengguna. Pada mode file dalam topik pembicaraan, catatan berisi hanya file yang sedang menjadi subjek topik aktif. Jangan menambahkan dependensi yang tidak diminta:

| File            | Alasan dibaca                                               | Cakupan                                 | Status                      |
| --------------- | ----------------------------------------------------------- | --------------------------------------- | --------------------------- |
| `path/file.ext` | File yang disebut/lampiran aktif atau subjek topik saat ini | Seluruh file atau rentang baris lengkap | Terbaca / Terpotong / Gagal |

Setiap file yang dibaca harus memiliki bukti pembacaan. Jangan menggabungkan beberapa file ke dalam satu entri yang membuat status masing-masing tidak jelas.

## Batasan

- Command ini bersifat **read-only**.
- Dilarang mengedit, membuat, menghapus, memindahkan, memformat, atau menimpa file.
- Dilarang mengubah konfigurasi, dependency, database, atau Git working tree.
- Dilarang menjalankan build, memicu GitHub Actions, atau menjalankan script yang mengubah state.
- Jangan membaca nilai secret, password, token, atau kredensial. Bila konfigurasi sensitif perlu diperiksa, baca hanya struktur dan nama variabel yang relevan tanpa menampilkan nilainya.
- Jangan mengarang isi file, nomor baris, relasi pemanggilan, atau hasil pembacaan.
- Jika pengguna kemudian meminta implementasi, perlakukan itu sebagai pekerjaan terpisah dan ikuti seluruh aturan mode/permission serta aturan pengeditan yang berlaku.

## Format Laporan

**Untuk mode target eksplisit atau file dalam topik pembicaraan, gunakan laporan singkat saja:**

- Mode: target eksplisit / file dalam topik pembicaraan aktif.
- Daftar seluruh file topik yang dibaca ulang beserta status masing-masing: lengkap / sebagian / gagal.
- Daftar path yang tidak dapat dibaca dan penyebabnya, jika ada.
- Nyatakan bila file topik tidak dapat diidentifikasi, atau bila metadata editor hanya dipakai sebagai petunjuk pendukung dan tab lain yang tidak sedang dibahas sengaja tidak dibaca.

Jangan menambahkan analisis dependensi atau daftar file terkait di luar file topik pembicaraan.

**Untuk mode lintas file yang diminta pengguna**, setelah pembacaan selesai, berikan laporan lengkap berikut:

**Konteks**

- Tujuan tugas.
- Repository/workspace aktif.
- Teknologi dan area kode yang terlibat.

**File yang berhasil dibaca ulang**

- Path file.
- Alasan file terkait.
- Status: seluruh file terbaca atau rentang lengkap yang dibaca.

**Hubungan antarfile**

- Alur pemanggilan, dependensi, aliran data, state, atau konfigurasi yang telah diverifikasi.
- Sertakan tautan path dan nomor baris yang benar-benar diperiksa jika tersedia.

**Temuan terkini**

- Perbedaan antara kondisi file saat ini dengan konteks/ringkasan sebelumnya, jika ditemukan.
- Masalah atau risiko yang didukung isi file.
- Pisahkan fakta, dugaan, dan hal yang belum dapat dipastikan.

**File yang belum terbaca**

- Path dan alasan kegagalan atau pengecualian.
- Dampak keterbatasan tersebut terhadap kesimpulan.

**Status**

- **Lengkap:** seluruh file relevan sudah dibaca ulang dan seluruh hubungan penting telah ditelusuri.
- **Sebagian:** masih ada file relevan, rentang, atau hubungan yang belum dapat diperiksa.
- **Gagal:** file target atau konteks minimum tidak dapat dibaca sehingga pembaruan konteks tidak dapat dilakukan.

Jangan menyatakan status **Lengkap** jika masih ada file terkait yang hanya dibaca dari konteks lama, belum dibaca dari workspace aktif, atau belum selesai dibaca sampai EOF.
