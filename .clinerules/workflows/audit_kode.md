---
description: "Audit kode menyeluruh secara read-only (hanya membaca): dummy/backend, fungsi belum terhubung, bug data null, UX, tes, dan dokumentasi."
agent: code
---

# Audit Kode

## Tujuan

Melakukan audit kode menyeluruh pada repository aktif dan menghasilkan laporan temuan berbasis bukti, tanpa mengubah berkas apa pun. Command ini menjawab pertanyaan "apa yang masih perlu dikerjakan dan mengapa" dengan menelusuri kode aktual, bukan hanya README, nama berkas, atau hasil pencarian pertama.

Istilah yang dipakai: _read-only_ berarti hanya membaca; _dummy_ berarti data contoh buatan untuk pengembangan; _backend_ berarti server di luar aplikasi yang menyimpan dan mengirim data; _store_ berarti tempat penyimpanan data di memori aplikasi; _persistensi_ berarti data tetap tersimpan setelah aplikasi ditutup.

**Hasil akhir command adalah laporan audit. Jangan memperbaiki, mengedit, atau memformat berkas selama command berjalan; perubahan hanya dikerjakan setelah pengguna memilih item pada sesi berikutnya.**

## Batas tindakan — prioritas tertinggi

1. Dilarang membuat, mengedit, menghapus, memindahkan, mengganti nama, atau memformat berkas (command `edit`, `write`, atau formatter mode tulis).
2. Dilarang menjalankan build aplikasi lokal, memicu GitHub Actions, menginstal dependensi, menjalankan migrasi, atau perintah Git yang mengubah keadaan repository. Ikuti aturan build repository.
3. Pemeriksaan statis hanya boleh yang tidak mengubah berkas dan tidak membangun aplikasi (misalnya ESLint tanpa `--fix`, `tsc --noEmit`, dan Jest yang sudah ada). Bila suatu pemeriksaan diragukan efeknya, jangan jalankan dan laporkan alasannya.
4. Setiap temuan wajib memiliki bukti berupa path berkas dan nomor baris yang diverifikasi dari pembacaan atau pencarian aktual, bukan tebakan.
5. Jangan menganggap niat pengguna. Bila suatu temuan bergantung pada keputusan yang belum jelas (misalnya data contoh memang disengaja untuk tahap ini), tandai sebagai "perlu konfirmasi pengguna", bukan kesalahan pasti.

## Argumen command

Gunakan seluruh teks setelah command melalui `$ARGUMENTS` sebagai fokus audit:

- Kosong: audit menyeluruh seluruh source code aplikasi aktif.
- Menyebut berkas, layar, modul, atau kategori: batasi fokus pada target itu, tetapi tetap telusuri pemanggil, dependensi, dan store terkait secukupnya.
- Berisi kata `tanpa-statis`: jangan menjalankan pemeriksaan statis dan tes.
- Berisi kata `statis`: jalankan pemeriksaan statis/pengujian read-only yang tersedia pada Langkah 7.

## Prasyarat wajib sebelum analisis

1. Identifikasi root workspace, repository aktif, branch, HEAD, remote, dan status Git read-only. Petakan submodule dan symlink tanpa mengubahnya.
2. Baca `README.md`, `AGENTS.md`, dan section `MEMORI.md` yang relevan pada repository aktif. Bila `MEMORI.md` sangat panjang, baca heading beserta section relevan dan catat bagian yang belum terbaca.
3. Baca seluruh aturan di `.agents/rules/` yang tersedia, atau catat path yang tidak ditemukan. Jangan membuat berkas pengganti.
4. Jalankan prosedur Skills-First sesuai `AGENTS.md`: baca indeks `skill_index/global_md.md` dan indeks teknologi yang benar-benar disentuh (misalnya `react_expo.md`), buat pertimbangan kandidat internal untuk setiap entri, lalu muat penuh semua skill yang relevan sebelum analisis dimulai. Kandidat yang lazim untuk audit ini antara lain `kerapian-kode`, `penanganan-data-null-expo`, `ux-engineering` beserta pendamping teknologinya, `pemeriksaan-referensi-repo`, `panduan-log` bila menyentuh log, dan `penanganan-linter` bila ada diagnostic. Bila loader skill gagal, baca `SKILL.md` langsung sesuai `.agents/rules/pemuatan_skill.md`.
5. Periksa folder `referensi_github/` pada repository aktif. Bila tidak ada, catat tidak tersedia dan lanjutkan; bila ada, inventarisasi dan periksa bagian yang relevan dengan fokus audit sebelum menyimpulkan rekomendasi.

## Langkah 1 — Inventarisasi kode

1. Petakan struktur aplikasi aktual: layar/route, komponen, store atau service, data contoh, lapisan jaringan, penyimpanan lokal, konfigurasi, berkas tes, dan dokumen. Gunakan daftar berkas beserta jumlah baris untuk menemukan berkas kosong atau sangat kecil.
2. Telusuri alur utama pengguna dari entri aplikasi sampai layar tujuan, termasuk navigasi antarlayar. Jangan menyimpulkan keterhubungan hanya dari nama berkas.
3. Tentukan cakupan yang dikecualikan (dependensi, berkas hasil generate, `node_modules`, folder referensi, dan salinan sinkronisasi) dan sebutkan pengecualian itu pada laporan.

## Langkah 2 — Audit data dummy, backend, dan persistensi

Periksa dan buktikan hal berikut dari kode:

1. Semua sumber data yang dipakai aplikasi: data contoh (`dummy`, `mock`, fixture, konstanta tetap), pemanggilan jaringan, backend, database lokal, dan penyimpanan perangkat. Untuk setiap sumber, sebutkan berkas dan baris inisialisasinya.
2. Bila data awal berasal dari dummy, telusuri apakah dummy itu hanya untuk tes/fixtures atau benar-benar menjadi data aplikasi yang tampil ke pengguna; tulis perbedaannya secara eksplisit.
3. Backend dan kontrak data: adakah pemanggilan jaringan (misalnya `fetch` atau klien API), konfigurasi alamat server dari variabel lingkungan, validasi respons, penanganan gagal jaringan, dan pemisahan status memuat, kosong, gagal, serta berhasil. Nama variabel lingkungan boleh dicatat, nilainya tidak boleh dicetak.
4. Persistensi: pisahkan yang hanya di memori dari yang tersimpan permanen (AsyncStorage/SecureStore/SQLite/berkas). Sebutkan data apa yang hilang saat aplikasi ditutup dan data apa yang bertahan, beserta bukti barisnya.
5. Data sensitif dan identitas: token, kata sandi, email, atau URL payload penuh yang ikut tercatat di log atau tersimpan tanpa perlindungan; login yang diteruskan ke pengguna lain/pengguna pertama tanpa pencocokan identitas; penyimpanan sesi yang masih berupa id mentah.

## Langkah 3 — Audit fungsi belum terhubung dan simulasi

1. Cari penanda pekerjaan belum selesai: `TODO`, `FIXME`, handler kosong, tombol dan `onPress` tanpa akibat, komponen placeholder, teks "contoh"/"segera", nilai konstanta tetap yang tampil sebagai data pengguna (misalnya jumlah unduhan tetap), dan cabang yang hanya menggerakkan animasi/timer tanpa melakukan pekerjaan nyata.
2. Telusuri setiap aksi utama pengguna (simpan, hapus, ubah, masuk, keluar, unduh/instal, kirim) dari tombol sampai akhir alur. Buktikan apakah aksi itu benar-benar mengubah data, hanya mengubah tampilan sementara, atau tidak melakukan apa pun. Pencarian `fetch(`, pemanggilan store, dan navigasi hanyalah petunjuk awal; bacalah isi handler-nya.
3. Periksa pasangan baca-tulis: data yang hanya dibaca statistiknya tetapi tidak pernah bisa ditulis pengguna (misalnya ulasan yang hanya dihitung rata-ratanya), fungsi store yang tidak dipanggil dari layar mana pun, dan data yang dibuat tetapi tidak pernah dipakai (kategori, konstanta, komponen).
4. Bedakan status tiap temuan dengan tegas: "sudah berfungsi penuh", "berfungsi lokal saja (hilang saat ditutup)", "simulasi tampilan saja", "belum ada", atau "perlu konfirmasi pengguna". Jangan menyebut fitur berfungsi penuh bila hanya tampilan atau animasinya yang ada.

## Langkah 4 — Audit bug data kosong dan penanganan null

Ikuti skill `penanganan-data-null-expo` (atau padanannya untuk teknologi lain) dan buktikan hal berikut:

1. Sumber nilai yang berpotensi kosong: parameter rute, hasil pencarian, nilai opsional, respons jaringan, penyimpanan lokal, dan state sebelum dimuat. Telusuri alurnya sampai titik pakai di UI.
2. Pembedaan makna yang wajib dibedakan: belum selesai dimuat, daftar kosong, tidak ditemukan, gagal memproses, `null` eksplisit, `undefined`, string kosong, angka `0`, dan `false`. Laporkan keadaan yang dicampur (gagal disamarkan sebagai kosong, kosong disamarkan sebagai memuat, nilai lama tampil saat gagal).
3. Penggunaan `any`, assertion paksa, non-null assertion (`!`), fallback umum yang menyembunyikan error, atau perubahan konfigurasi pemeriksaan tipe. Jangan mengusulkan jalan pintas tersebut sebagai perbaikan.
4. Cakupan per temuan: sebutkan pemicu, layar yang terdampak, data valid yang ikut tertukar (misalnya `0`/`false`), dan perbaikan terkecil yang menjaga makna data.

## Langkah 5 — Audit UX dan layar

Ikuti skill `ux-engineering` dan pendamping teknologinya, dan periksa dari kode (bukan dari klaim perangkat):

1. Satu tujuan utama dan satu aksi utama per layar; hierarki yang membingungkan atau aksi utama terduplikasi.
2. Setiap kontrol interaktif: nama aksesibilitas adalah tindakan pengguna, peran tombol, keadaan terpilih/nonaktif, dan area sentuh efektif minimum 44 unit layar. Hitung dari gaya dan `hitSlop`, jangan hanya melihat keberadaan `hitSlop` kecil.
3. Formulir: label tetap terlihat dan terhubung ke kolom, placeholder bukan pengganti label, pesan galat dekat kolom dan menjelaskan cara memperbaikinya, tombol nonaktif dapat dijelaskan pelakunya.
4. Keadaan yang harus dibedakan pada setiap layar: sedang memuat, kosong, tidak ditemukan, gagal, dan berhasil. Catat layar yang belum punya tampilan kosong atau gagal.
5. Teks tombol yang tidak sama dengan tindakannya (misalnya tombol simpan bertuliskan nama layar), statistik yang tampil ganda berurutan, label yang hilang sesudah penghapusan kolom, dan aksi berisiko tanpa konfirmasi.
6. Konsistensi token tema dan jarak dari komponen bersama yang benar-benar ada, bukan tebakan nama komponen dari repository lain. Perilaku di perangkat tidak boleh diklaim terbukti dari audit statis; nyatakan belum terverifikasi bila belum diuji di perangkat.

## Langkah 6 — Audit tes dan dokumentasi

1. Inventarisasikan berkas tes yang sudah ada beserta cakupannya (komponen murni, layar, store), jumlah tes, dan pola mock yang dipakai. Bandingkan dengan layar dan aksi yang belum teruji; sebutkan kondisi penting yang belum tercakup (kosong, gagal, tanpa login, duplikat, data tidak sah).
2. Bandingkan README, tabel struktur, dan klaim status pada dokumentasi dengan kode aktual. Catat klaim yang sudah tidak sesuai (masih disebut kerangka/teks contoh/kosong padahal sudah terisi, jumlah berkas command/skill lama), perintah pemeriksaan yang hilang, dan variabel lingkungan yang belum dicatat.
3. Periksa aturan dan memori hanya bila relevan dengan temuan; jangan mengusulkan perubahan dokumentasi tanpa menyebut baris sumber yang menjadi buktinya.

## Langkah 7 — Pemeriksaan statis read-only (hanya bila diminta atau aman)

1. Jalankan hanya pemeriksaan yang disetujui ruang lingkupnya dan tidak mengubah berkas: ESLint tanpa `--fix`, `tsc --noEmit`, dan Jest pada berkas yang sudah ada. Format ulang dengan mode tulis dilarang pada command ini.
2. Laporkan diagnostic apa adanya beserta alasannya. Jangan menonaktifkan aturan, memperluas abaian, atau menambahkan suppression; ikuti aturan integritas linter repository.
3. Bila alat tidak tersedia atau pemeriksaan gagal karena lingkungan, laporkan hambatan dan perintah yang persis perlu dijalankan pengguna; jangan mengklaim pemeriksaan lolos.
4. Audit diff tidak berlaku karena tidak ada perubahan; bila pengguna sebelumnya sudah punya perubahan lokal, catat status Git awal dan jangan menyimpulkan perubahan itu bagian dari pekerjaan baru.

## Format laporan wajib

Seluruh laporan memakai Bahasa Indonesia sederhana, diawali inti satu kalimat, dan istilah asing dijelaskan artinya pada kemunculan pertama. Setiap temuan wajib memakai format berikut:

- Temuan: judul singkat berupa gejala yang terbukti dari kode.
- Lokasi: `path/relatif/file.ext:nomor_baris` (teks biasa, bukan tautan Markdown).
- Bukti: alur singkat dari pemicu sampai titik pakai, atau perilaku yang dibaca (bukan dugaan).
- Dampak: apa yang dialami pengguna atau pengembang.
- Status: berfungsi penuh, berfungsi lokal saja, simulasi tampilan saja, belum ada, atau perlu keputusan pengguna.
- Usulan langkah berikutnya: perbaikan terkecil yang disarankan, tanpa mengerjakannya pada command ini.

Urutan laporan:

1. Ringkasan keadaan: apa yang sudah berfungsi dan apa yang belum, dalam satu paragraf.
2. Temuan terurut berdasarkan prioritas dampak (data hilang, keamanan/identitas, fitur inti belum terhubung, bug data, UX, tes, dokumentasi).
3. Hal yang sudah selesai agar tidak dikerjakan ulang.
4. Kesenjangan dan keterbatasan audit: berkas yang belum terbaca mendalam, pemeriksaan statis yang tidak dijalankan, referensi yang tidak tersedia, dan hal yang menunggu verifikasi perangkat.
5. Penutup: nyatakan command hanya membaca, sebutkan skill yang dimuat beserta status pemuatannya, lalu tunggu keputusan pengguna tentang item mana yang dikerjakan.

## Verifikasi sebelum selesai

- [ ] Tidak ada berkas yang dibuat, diubah, dihapus, dipindahkan, atau diformat.
- [ ] Tidak ada build, instalasi, migrasi, atau workflow yang dijalankan.
- [ ] Setiap temuan memiliki path dan nomor baris yang diverifikasi dari kode aktual.
- [ ] Status "berfungsi" dibedakan tegas dari "simulasi" dan "berfungsi lokal saja".
- [ ] Perbedaan dummy/backend/persistensi, keadaan data kosong, cakupan tes, dan kesesuaian dokumentasi sudah dilaporkan atau dinyatakan sebagai kesenjangan.
- [ ] Laporan berhenti pada rekomendasi dan menunggu pilihan pengguna.

