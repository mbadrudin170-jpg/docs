---
name: panduan-pembuatan-aturan
description: Gunakan saat membuat, memperbarui, meninjau, atau menata aturan AI agent di file rules atau AGENTS.md, termasuk memutuskan apakah suatu perintah layak menjadi aturan atau cukup masuk ke skill, agar aturan jelas, dapat diuji, konsisten, aman, dan sesuai cakupan global atau proyek.
---

# Panduan Pembuatan Aturan

## Tujuan

Aturan AI agent harus jelas, dapat dijalankan, tidak saling bertentangan, dan ditempatkan pada cakupan yang tepat. Perintah masuk ke file aturan hanya jika wajib dibaca pada setiap pekerjaan dalam cakupannya. Perintah yang hanya perlu saat topik tertentu muncul masuk ke skill; penjelasan referensi masuk ke dokumentasi; konteks dan keputusan proyek masuk ke `MEMORI.md`. Aturan bukan ensiklopedia.

## Prinsip Dasar

1. Setiap aturan harus punya tujuan dan alasan yang jelas.
2. Aturan harus spesifik, dipahami, dan dapat dicek keapatuhan agennya.
3. Cakupan aturan tidak lebih luas dari kebutuhan.
4. Aturan tidak boleh bertentangan dengan instruksi pengguna, kebijakan keselamatan, atau aturan prioritas lebih tinggi.
5. Hindari aturan berulang, multitafsir, tidak mungkin dilakukan, atau tanpa manfaat nyata.
6. Jangan mengarang kondisi, struktur file, kemampuan tool, atau workflow yang belum diverifikasi.
7. Utamakan instruksi singkat dan tegas. Pindahkan penjelasan panjang, contoh, dan prosedur ke skill atau dokumentasi yang dirujuk.
8. Uji wajib dibaca setiap saat: apakah agent wajib mengetahui perintah ini pada setiap pekerjaan dalam cakupan, bahkan sebelum topik muncul? Bila tidak, jadikan skill, dokumentasi, atau `MEMORI.md` — bukan aturan. Aturan boleh punya pemicu, tetapi teks aturannya wajib dibaca sebelum pemicu dikenali.

## Klasifikasi Aturan

Tentukan cakupan sebelum menulis:

- **Global:** berlaku lintas repository, framework, bahasa, atau kategori produk; tidak bergantung pada satu proyek.
- **Teknologi:** berlaku pada framework, bahasa, SDK, runtime, platform, atau tooling tertentu; reusable antar proyek serupa.
- **Proyek/repository:** bergantung pada struktur direktori, arsitektur, dependency, versi, platform, atau workflow satu repository.

Simpan pada lokasi paling sempit yang masih mencakup seluruh konteks aturan. Jangan naikkan aturan khusus proyek menjadi global hanya karena "mungkin berguna"; generalisasikan hanya setelah syarat penerapannya dapat dijelaskan dan dibuktikan.

## Struktur Aturan

Gunakan struktur ringkas sesuai kebutuhan. Tidak semua bagian wajib.

```markdown
# Judul Aturan

## Tujuan
Alasan dan hasil yang ingin dijaga.

## Cakupan
Kapan dan di mana aturan berlaku.

## Aturan
Instruksi wajib yang harus diikuti agent.

## Pengecualian
Kondisi yang membolehkan prosedur berbeda, jika ada.

## Verifikasi
Cara memastikan aturan sudah dipatuhi.
```

Jangan tambah heading hanya untuk memenuhi template bila tidak dibutuhkan.

## Cara Menulis Aturan yang Baik

1. **Satu aturan, satu kewajiban utama.** Pisahkan kewajiban tidak berkaitan menjadi butir terpisah. Urutan tak terpisahkan tulis sebagai prosedur bernomor.
2. **Gunakan kata kerja operasional.** Contoh: Baca, Periksa, Verifikasi, Bandingkan, Catat, Jalankan, Jangan ubah, Laporkan, Sinkronkan. Hindari kata kabur tanpa kriteria yang dapat diperiksa.
3. **Jelaskan pemicu dan objek.** Sebutkan kapan aturan dijalankan bila tidak berlaku setiap saat.
4. **Sebutkan hasil yang diharapkan.** File yang dibaca, pemeriksaan yang dilakukan, kondisi lulus/gagal, informasi yang dilaporkan jika gagal.
5. **Hindari instruksi absolut tanpa alasan.** "Selalu"/"wajib"/"dilarang" hanya untuk ketentuan keras. Jelaskan ruang lingkup dan tambahkan pengecualian sah jika perlu.
6. **Hindari duplikasi.** Cari aturan yang ada sebelum menambahkan. Perbarui aturan lama alih-alih menambah baru. Gunakan rujukan yang jelas, jangan salin perintah sama.

## Prioritas dan Konflik Aturan

1. Jangan bertentangkan instruksi pengguna atau kebijakan keselamatan.
2. Hormati hierarki instruksi agent yang berlaku.
3. Periksa aturan induk dan aturan lebih spesifik.
4. Jangan tulis ulang aturan global dalam file proyek kecuali perlu memperjelas penerapan.
5. Jika aturan umum dan proyek tampak berbeda, jelaskan cakupan dan kondisi; jangan buat konflik baru.
6. Jika dua aturan tingkat sama benar-benar bertentangan, laporkan dan usulkan perubahan minimal; jangan pilih secara diam-diam.
7. Jangan hapus aturan yang tampak berulang sebelum memastikan tidak ada perbedaan cakupan atau alasan.

## Aturan yang Dapat Diuji

Setiap aturan harus punya cara verifikasi, misalnya keberadaan file, hasil pencarian path/simbol, kesesuaian konfigurasi, hasil analisis statis/test, atau perbandingan isi file. Jangan mewajibkan command yang tidak tersedia atau dilarang. Jika verifikasi tidak bisa dilakukan, catat keterbatasan dan jangan klaim berhasil.

## Langkah Pembuatan dan Pembaruan Aturan

1. Pahami kebutuhan: perilaku yang ingin dijaga atau dicegah.
2. Baca konteks: README, instruksi agent, rules, konfigurasi, struktur repository.
3. Cari aturan yang ada: hindari duplikasi dan konflik.
4. Terapkan uji wajib dibaca setiap saat: jika hanya dibutuhkan saat topik muncul, jadikan skill/dokumentasi/`MEMORI.md`, bukan aturan.
5. Tentukan cakupan: global, teknologi, atau proyek.
6. Tentukan lokasi: gunakan file aturan yang memang dibaca agent. Jangan buat lokasi baru tanpa memeriksa konvensi.
7. Rancang butir aturan: tindakan, pemicu, batasan, hasil yang diharapkan.
8. Periksa konflik dan tetapkan satu pemilik topik per kewajiban. Berkas lain merujuk ke pemilik, jangan salin perintah dengan rumusan berbeda.
9. Perbarui secara minimal: ubah hanya bagian yang perlu, pertahankan konten yang masih valid.
10. Perbarui referensi dan registrasi Kilo: sinkronkan tautan dan indeks.
11. Jika aturan baru: tambahkan atau perbarui pada `AGENTS.md` di root repository aktif. Jangan buat file aturan baru sebagai tempat utama.
12. Sinkronkan seluruh mirror sesuai jenis aset: `.agents/rules/` → `.clinerules/rules/` (termasuk `skill_index/`), `.kilo2/commands/` → `.kilo/commands/` dan `.clinerules/workflows/`, serta `.agents/skills/` → `.cline/skills/`. `.cline/` hanya untuk skill; jangan membuat mirror rules atau commands di sana. Jalankan `docs/script/buat_clinerules.sh` bila terminal lokal terhubung untuk menyelaraskan `.clinerules/rules/`, `.clinerules/workflows/`, dan `.cline/skills/`; script tidak mengelola `.kilo/commands/`, sehingga mirror itu harus disinkronkan terpisah dari `.kilo2/commands/`. Jika terminal lokal tidak tersedia, sinkronkan manual seluruh tujuan yang sesuai. Verifikasi setiap pasangan sumber-salinan.
13. Verifikasi: baca ulang, periksa format, konflik, duplikasi, cakupan, bukti penerapan.
14. Laporkan: aturan yang berubah, lokasi, cakupan, alasan, keterbatasan verifikasi.


## Penempatan Aturan Baru

Setiap aturan baru wajib ditambahkan atau diperbarui pada `AGENTS.md` di root repository aktif. Jangan buat file aturan baru sebagai tempat utama.

1. Baca `AGENTS.md` dan temukan bagian yang relevan.
2. Tambahkan atau perbarui dengan heading dan struktur konsisten.
3. Pastikan tidak duplikat; perbarui aturan lama yang tujuannya sama alih-alih tambah baru.
4. Pertahankan aturan lama yang masih valid; jangan ubah yang tidak terkait.
5. Jika aturan dipindah atau diubah nama, perbarui referensinya di tempat lain.
6. Verifikasi aturan baru tercantum tepat sekali tanpa bentrok.

Jika `AGENTS.md` tidak tersedia atau tidak dapat diubah, laporkan hambatan dan jangan menyatakan aturan sudah didaftarkan.


## Memperbarui Aturan yang Sudah Ada

Baca seluruh file target dan aturan terkait. Pertahankan yang masih benar. Ubah hanya bagian yang perlu. Hapus aturan lama hanya jika sudah tidak berlaku, duplikat, atau digantikan secara jelas. Periksa referensi ke nama/path aturan jika file atau folder dipindah atau diubah nama. Jangan mengubah source code, konfigurasi, skill, atau memori di luar ruang lingkup permintaan. Laporkan jika perubahan membutuhkan sinkronisasi ke file lain.

## Menjaga Aturan Tetap Ringkas dan Efektif

Aturan adalah instruksi operasional, bukan ensiklopedia. Pindahkan materi ke skill/dokumentasi/`MEMORI.md` bila penjelasan terlalu panjang, berisi tutorial topik tertentu, banyak contoh implementasi, membutuhkan pembaruan berdasarkan versi teknologi, atau lebih cocok sebagai skill yang dimuat sesuai pemicu.

- **Rules:** kewajiban dan batasan wajib dibaca setiap pekerjaan dalam cakupan.
- **Skills:** panduan prosedural dimuat saat topik muncul.
- **README/dokumentasi:** penjelasan sistem, arsitektur, referensi.
- **MEMORI.md:** keputusan dan konteks proyek antar sesi.

Isi lama di aturan tidak dipindahkan diam-diam tanpa memeriksa cakupan, dampak, dan referensi.

## Pemicu Penggunaan

Gunakan skill ini saat perlu membuat file aturan baru, menulis/perbaiki aturan pada `AGENTS.md` atau `.agents/rules/`, memutuskan apakah perintah layak jadi aturan atau cukup skill, menentukan cakupan global/teknologi/proyek, meninjau aturan bertentangan/duplikat/terlalu umum/tidak dapat diterapkan, memindahkan materi antara rules/skills/dokumentasi/memori, atau mengevaluasi kualitas aturan.

## Yang Tidak Dilakukan

- Jangan ubah rules tanpa memahami konteks dan lokasi pemuatannya.
- Jangan anggap semua proyek pakai struktur direktori yang sama.
- Jangan anggap `.agents/` dan `.agents.md` sama.
- Jangan ubah aturan global hanya untuk kebutuhan satu proyek.
- Jangan tambah aturan tanpa kebutuhan atau bukti yang didukung.
- Jangan tulis tutorial panjang di rules bila lebih tepat jadi skill atau dokumentasi.
- Jangan masukkan perintah ke rules hanya karena ingin selalu terlihat, bila hanya wajib diketahui saat topik muncul; tempatkan di skill.
- Jangan hapus atau ganti aturan bertentangan tanpa memeriksa cakupan dan dampak.
- Jangan ubah source code, konfigurasi, atau file lain di luar ruang lingkup pembuatan aturan.
- Jangan commit atau push kecuali diminta pengguna.

## Aturan Wajib

1. Selalu gunakan bahasa Indonesia.
2. Baca instruksi agent dan semua aturan terkait sebelum mengubah rules.
3. Identifikasi root repository aktif dan lokasi rules yang benar.
4. Tentukan cakupan: global, teknologi, atau khusus proyek.
5. Setiap aturan harus punya tujuan, pemicu/kondisi, dan tindakan yang jelas.
6. Hindari aturan ambigu, berulang, tidak realistis, atau tidak dapat diverifikasi.
7. Periksa konflik sebelum menyimpan perubahan.
8. Pertahankan konten lama yang masih valid; ubah sekecil mungkin.
9. Sinkronkan referensi atau indeks yang diwajibkan.
10. Jika aturan baru, tambahkan atau perbarui pada `AGENTS.md` di root repository aktif.
11. Setiap kali mengubah rules (termasuk `skill_index/`), jalankan `docs/script/buat_clinerules.sh` sebelum menyelesaikan pekerjaan, lalu verifikasi salinan di `.clinerules/rules` selaras penuh dengan sumber.
12. Tetapkan tepat satu pemilik topik per kewajiban; berkas lain merujuk ke pemilik, dilarang salin perintah sama dengan rumusan berbeda.
13. Verifikasi hasil dan laporkan keterbatasan secara jujur.
14. Masukkan perintah ke rules hanya bila wajib dibaca setiap saat dalam cakupan. Perintah topik tertentu jadi skill, referensi jadi dokumentasi, konteks dan keputusan proyek jadi `MEMORI.md`.
