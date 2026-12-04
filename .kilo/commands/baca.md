---
description: Baca ulang target dari permintaan, konteks tugas, atau editor aktif beserta dependensi terkait dan verifikasi cakupan bacaan.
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
3. Jangan hanya membaca file utama. Identifikasi dan baca juga file yang terhubung melalui import, pemanggilan fungsi, aliran data, state, konfigurasi, dan dependensi implementasi.
4. Baca keseluruhan isi setiap file yang relevan, bukan hanya beberapa baris di sekitar kata kunci. Jika file terlalu panjang untuk satu pembacaan, baca secara bertahap dari awal sampai akhir dan pastikan tidak ada rentang yang terlewat.
5. Jangan berhenti setelah menemukan satu file atau satu penyebab yang terlihat masuk akal. Lanjutkan penelusuran sampai semua hubungan yang dapat memengaruhi tugas telah diperiksa.
6. Jika suatu file tidak dapat dibaca, output terpotong, atau path tidak ditemukan, laporkan hambatan tersebut. Jangan mengklaim file itu sudah dibaca.
7. Jangan mengubah atau memperbaiki file. Jika ditemukan masalah, sampaikan temuan dan lokasi; implementasi harus dilakukan melalui instruksi pengguna yang terpisah.
8. Jangan membaca seluruh repository tanpa alasan. Fokus pada file yang memiliki hubungan nyata dengan tujuan tugas, tetapi jangan mempersempit cakupan hanya demi menghemat pembacaan.

## Prosedur Wajib

### 0. Tentukan target secara otomatis — jangan meminta path yang sudah diketahui

Sebelum memulai pembacaan, tentukan file atau fitur yang menjadi titik awal. **Pengguna tidak wajib mengulang path setiap kali memanggil `/baca`.** Ketiadaan argumen atau path eksplisit bukan alasan untuk langsung meminta klarifikasi.

Gunakan urutan prioritas berikut:

1. **Target eksplisit:** gunakan path, nama file, simbol, atau fitur yang disebut pada argumen command maupun pesan pengguna saat ini.
2. **File editor aktif:** jika target eksplisit tidak ada, gunakan file yang sedang aktif/fokus di editor atau path file aktif yang tersedia dari konteks sesi Kilo. Ini adalah default utama ketika pengguna hanya memanggil `/baca`.
3. **Konteks tugas yang sedang berlangsung:** jika informasi editor aktif tidak tersedia, gunakan file, fitur, layar, error, atau alur yang sedang dibahas pada rangkaian permintaan terbaru yang masih berkaitan.
4. **Bukti workspace:** jika target masih belum berupa path, gunakan pesan error, path pada log, simbol, perubahan working tree, dan pencarian source code untuk menemukan titik awal yang paling kuat didukung bukti.
5. **Klarifikasi:** tanyakan satu hal saja hanya jika seluruh sumber di atas tidak menghasilkan target yang dapat ditentukan atau terdapat beberapa target yang sama kuat dan tidak dapat diprioritaskan.

Aturan default yang wajib dipatuhi:

- Jika Kilo sudah mengetahui path file editor aktif, langsung baca file tersebut sebagai **target awal**, meskipun pengguna tidak menyebut path di pesan pemanggilan `/baca`.
- Contoh: ketika konteks editor menunjukkan `src/app/index.tsx` dan pengguna menjalankan `/baca` tanpa argumen, mulai pembacaan dari `src/app/index.tsx`. Lanjutkan dengan penelusuran import, pemanggil, dependensi, dan alur terkait.
- Jika pengguna menyebut fitur tetapi tidak menyebut file, jangan meminta path. Gunakan file aktif sebagai titik awal bila relevan, lalu cari implementasi fitur tersebut di workspace.
- Jika file aktif ternyata tidak berhubungan dengan fitur yang sedang dibahas, jangan memaksakan file itu sebagai satu-satunya target. Gunakan konteks tugas dan bukti pencarian untuk memilih target yang benar.
- Konteks percakapan, metadata editor, dan log hanya boleh dipakai untuk **menentukan target**. Semuanya tidak menggantikan kewajiban membaca ulang isi file dari workspace aktif.
- Jangan meminta pengguna menyebut ulang path yang sudah terlihat pada konteks editor, pesan sebelumnya dalam tugas yang sama, log, atau hasil pemeriksaan sesi.
- Jangan menjawab bahwa command memerlukan target file yang jelas sebelum mencoba seluruh urutan resolusi di atas.

Jika tidak ada argumen, path editor aktif, konteks tugas yang masih relevan, maupun bukti workspace yang cukup, barulah tanyakan satu pertanyaan singkat untuk menentukan target. Jangan meminta beberapa detail sekaligus.

### 1. Tetapkan konteks pembacaan

### 1. Tetapkan konteks pembacaan

Sebelum mencari file:

1. Pahami permintaan pengguna dan tentukan hasil yang sedang ingin dicapai.
2. Identifikasi root workspace aktif dan root repository yang benar-benar sedang dikerjakan. Jangan menganggap keduanya selalu sama.
3. Periksa struktur direktori yang berhubungan dengan tugas.
4. Baca instruksi dan aturan proyek yang memengaruhi pembacaan atau interpretasi, termasuk `AGENTS.md`, `README.md`, `MEMORI.md`, serta `.agents/rules/` jika diwajibkan oleh konfigurasi workspace.
5. Pastikan teknologi, framework, bahasa, package, dan versi yang relevan melalui manifest atau konfigurasi aktual bila hal itu memengaruhi analisis.
6. Jika workspace memiliki beberapa repository atau Git submodule, identifikasi repository/submodule yang benar-benar terkait. Untuk submodule, periksa SHA yang dipatok repository induk; jangan menggantinya dengan HEAD terbaru yang belum tentu digunakan proyek.
7. Prioritaskan file pada working tree aktif, termasuk perubahan yang belum di-commit. Jangan mengganti isi working tree dengan isi branch remote saat melakukan pembacaan.

### 2. Susun daftar file kandidat

Buat daftar file kandidat sebelum membaca. Turunkan daftar tersebut dari permintaan dan alur implementasi aktual, bukan sekadar menebak nama file.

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

Tidak semua kategori wajib dibaca pada setiap tugas. Namun, setiap kategori harus dipertimbangkan dan alasan pengecualiannya harus jelas.

### 3. Telusuri hubungan antarfile

Lakukan pencarian untuk menemukan hubungan yang tidak terlihat dari file target saja:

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

Setelah membaca kandidat awal:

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
4. Pastikan seluruh referensi penting dari hasil penelusuran sudah masuk ke daftar baca.
5. Jika diketahui ada perubahan file setelah pembacaan dilakukan, baca ulang file tersebut sebelum menyelesaikan laporan.
6. Jangan menyatakan isi file "terbaru" apabila file gagal dibaca atau sumber bacaan tidak dapat dipastikan.

### 7. Buat catatan cakupan pembacaan

Simpan daftar verifikasi selama menjalankan command dengan format:

| File | Alasan dibaca | Cakupan | Status |
|---|---|---|---|
| `path/file.ext` | Target utama/dependensi/pemanggil/konfigurasi | Seluruh file atau rentang baris lengkap | Terbaca / Terpotong / Gagal |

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

Setelah pembacaan selesai, berikan laporan:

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
