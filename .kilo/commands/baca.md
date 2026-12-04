---
description: Baca ulang file yang disebut pengguna atau, tanpa target, hanya file yang terbuka di tab editor aktif.
agent: ask
---

# Baca Ulang File Terkait

## Tujuan

Memaksa agent membaca ulang file yang benar-benar berkaitan dengan permintaan aktif dari isi file terbaru pada workspace, sebelum memberikan analisis, diagnosis, jawaban teknis, atau rekomendasi.

**Pemanggilan `/baca` berarti melakukan pembacaan baru. Dilarang menganggap file sudah terbaca hanya karena isinya pernah muncul di percakapan, pernah dianalisis pada sesi sebelumnya, tersimpan dalam ringkasan, atau sudah ada dalam ingatan agent.**

Command ini hanya membaca dan menganalisis. Jangan mengubah file, konfigurasi, dependency, Git, maupun sumber daya proyek.

## Aturan Mutlak

1. Baca ulang file dari workspace aktif pada setiap pemanggilan command ini. Jangan menggunakan potongan kode, hasil pembacaan lama, ringkasan percakapan, cache konteks, atau ingatan sebagai pengganti pembacaan aktual.
2. Gunakan tool `Read` untuk membuka kembali setiap file yang telah diidentifikasi. Pastikan sumbernya adalah file pada workspace/repository yang sedang dikerjakan, bukan salinan dari percakapan atau branch remote yang berbeda.
3. Pada mode satu file, baca hanya file target dan jangan membaca file lain. Identifikasi serta baca file import, pemanggil, aliran data, state, konfigurasi, atau dependensi hanya pada mode lintas file yang diminta pengguna.
4. Baca keseluruhan isi setiap file yang relevan, bukan hanya beberapa baris di sekitar kata kunci. Jika file terlalu panjang untuk satu pembacaan, baca secara bertahap dari awal sampai akhir dan pastikan tidak ada rentang yang terlewat.
5. Pada mode satu file, berhenti setelah seluruh isi file target selesai dibaca. Pada mode lintas file, lanjutkan penelusuran sampai hubungan penting yang diminta telah diperiksa.
6. Jika suatu file tidak dapat dibaca, output terpotong, atau path tidak ditemukan, laporkan hambatan tersebut. Jangan mengklaim file itu sudah dibaca.
7. Jangan mengubah atau memperbaiki file. Jika ditemukan masalah, sampaikan temuan dan lokasi; implementasi harus dilakukan melalui instruksi pengguna yang terpisah.
8. Jangan membaca seluruh repository tanpa alasan. Fokus pada file yang memiliki hubungan nyata dengan tujuan tugas, tetapi jangan mempersempit cakupan hanya demi menghemat pembacaan.

## Prosedur Wajib

### 0. Tentukan target — default hanya tab editor yang sedang terbuka

Tentukan target berdasarkan urutan berikut:

1. **Path/file disebut pengguna:** baca ulang hanya file yang disebut.
2. **Pengguna menyebut fitur atau topik:** cari file implementasi yang benar-benar berkaitan dengan fitur/topik tersebut, lalu baca sesuai cakupan yang diminta.
3. **Pengguna hanya memanggil `/baca` tanpa menyebut file, fitur, atau topik:** baca ulang **hanya file yang sedang terbuka/aktif pada tab editor Kilo saat command dipanggil**.

Aturan default tab aktif:

- Jika tidak ada target eksplisit, gunakan path file pada tab editor yang sedang aktif. Jangan mencari target lain dari riwayat percakapan, ringkasan, log lama, perubahan Git, atau dugaan agent.
- Baca ulang isi file aktif langsung dari workspace saat ini, dari awal sampai akhir.
- **Jangan mencari atau membaca file import, caller, callee, dependency, komponen terkait, konfigurasi, test, atau file lain.** Jangan menjalankan pencarian repository untuk memperluas cakupan.
- Jangan menganggap pemanggilan `/baca` tanpa argumen sebagai permintaan analisis fitur atau audit dependensi.
- Setelah satu file aktif selesai dibaca, laporkan bahwa file tersebut telah dibaca ulang. Jangan menawarkan atau memulai penelusuran file lain secara otomatis.
- Jika path tab aktif tidak tersedia atau tidak dapat dipastikan, tanyakan satu pertanyaan singkat tentang file yang perlu dibaca. Jangan menebak file aktif.

Penelusuran lintas file hanya dilakukan apabila pengguna secara eksplisit meminta dependensi/import, alur antarfile, pemanggil, implementasi fitur, atau cakupan pembacaan yang lebih luas. Jangan memperluas cakupan hanya karena agent mengetahui ada file lain yang terhubung.

### 1. Tetapkan konteks pembacaan

Tentukan konteks minimum sesuai mode:

**Mode satu file (path disebut atau tab aktif sebagai default):**

1. Pastikan path file target benar-benar merupakan file yang terbuka di tab aktif atau path yang disebut pengguna.
2. Baca file tersebut dari workspace/working tree aktif, termasuk perubahan yang belum di-commit.
3. Jangan membuka README, manifest, konfigurasi, dependency, test, atau source file lain hanya untuk memperluas pembacaan.
4. Tetap patuhi instruksi dan rules yang sudah berlaku pada sesi Kilo. Baca dokumen aturan tambahan hanya jika diwajibkan dan belum tersedia dalam konteks sesi.

**Mode lintas file (hanya jika diminta pengguna):**

1. Pahami fitur, alur, dan hasil yang diminta.
2. Identifikasi root workspace dan repository yang benar-benar terkait.
3. Periksa struktur direktori dan aturan proyek yang relevan.
4. Baca konfigurasi, manifest, versi teknologi, atau SHA submodule hanya jika diperlukan untuk memahami hubungan yang sedang ditelusuri.
5. Gunakan working tree aktif, termasuk perubahan yang belum di-commit. Jangan mengganti isinya dengan branch remote.

### 2. Susun daftar file kandidat

Tentukan cakupan sebelum membuat daftar file:

- **Mode satu file** — jika pengguna menyebut satu path/file, atau hanya menjalankan `/baca` tanpa target, daftar kandidat hanya berisi file tersebut. Untuk pemanggilan tanpa target, file tersebut adalah tab editor aktif. Jangan menambahkan file lain.
- **Mode lintas file** — hanya jika pengguna meminta penelusuran fitur, dependensi/import, pemanggil, alur antarfile, atau beberapa file. Dalam mode ini, susun daftar berdasarkan bukti implementasi aktual, bukan tebakan.

Pada mode satu file, jangan menjalankan inventarisasi atau pencarian repository. Kategori pada tabel berikut hanya dipertimbangkan dalam mode lintas file.

Periksa kategori berikut sesuai relevansi:

| Kategori | File yang perlu dicari |
|---|---|
| Target utama | File layar, komponen, class, fungsi, service, modul, atau konfigurasi yang disebut pengguna atau menjadi titik awal masalah. |
| Pemanggil dan penggunaan | Semua tempat yang memanggil, mengimpor, mendaftarkan, menghubungkan, atau menggunakan target utama. |
| Dependensi langsung | Modul, helper, hook, provider, store, model, type, interface, konstanta, utilitas, dan package lokal yang dipakai target. |
| Alur data | Sumber data, validasi, transformasi, penyimpanan, cache, API, database, event, callback, dan tujuan akhir data. |
| State dan lifecycle | State management, subscription, listener, effect, lifecycle, cleanup, timer, dan proses asynchronous yang berhubungan. |
| UI dan navigasi | Screen/route, parent-child component, navigasi, modal, overlay, tema, style, dan komponen bersama yang memengaruhi tampilan atau interaksi. |
| Native dan platform | Native module, bridge, Kotlin/Java/Swift, manifest, permission, Gradle, konfigurasi platform, dan integrasi perangkat bila terlibat. |
| Konfigurasi dan dependency | Manifest package, lockfile, konfigurasi compiler, linter, analyzer, formatter, build, dan file environment contoh yang relevan. Jangan membuka secret atau nilai kredensial. |
| Pengujian dan dokumentasi | Test, fixture, mock, contoh, dokumentasi internal, serta kontrak API yang menjelaskan perilaku yang sedang diperiksa. |

Pada mode satu file, abaikan seluruh kategori tambahan di tabel ini. Pada mode lintas file, pertimbangkan kategori yang benar-benar diperlukan; jangan membaca kategori yang tidak relevan.

### 3. Telusuri hubungan antarfile (hanya jika diminta)

Bagian ini **tidak dijalankan pada mode satu file**. Jalankan hanya jika pengguna meminta dependensi/import, pemanggil, alur antarfile, atau analisis fitur yang memang memerlukan beberapa file.

Dalam mode lintas file, lakukan pencarian untuk menemukan hubungan yang tidak terlihat dari file target saja:

1. Cari seluruh import, export, pemanggilan fungsi, penggunaan class, pendaftaran module, route, event, dan referensi simbol yang relevan.
2. Telusuri hubungan ke arah pemanggil (*caller/upstream*) dan ke arah dependensi atau pemanggilan lanjutan (*callee/downstream*).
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

Pada mode satu file, jangan memperluas cakupan: selesaikan pembacaan file target saja.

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

Simpan daftar verifikasi selama menjalankan command dengan format. Pada mode satu file, catatan ini cukup berisi satu file target; jangan menambahkan dependensi yang tidak diminta:

| File | Alasan dibaca | Cakupan | Status |
|---|---|---|---|
| `path/file.ext` | Tab aktif atau target eksplisit | Seluruh file atau rentang baris lengkap | Terbaca / Terpotong / Gagal |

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

**Untuk mode satu file, gunakan laporan singkat saja:**

- File yang dibaca ulang: `path/file.ext`
- Status pembacaan: lengkap / sebagian / gagal.
- Tidak ada file lain yang dibaca.

Jangan menambahkan analisis dependensi atau daftar file terkait pada mode satu file.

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
