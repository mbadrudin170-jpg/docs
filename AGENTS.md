# AGENTS.md

## Wajib di Awal Setiap Sesi

Sebelum melakukan pekerjaan apa pun, wajib mencari dan membaca file `.agents.md` terlebih dahulu.

1. Identifikasi root workspace aktif, bukan hanya root repository atau subfolder tempat file yang sedang dikerjakan berada.
2. Periksa file `.agents.md` pada root workspace aktif. Jika repository yang dikerjakan berada di dalam subfolder atau menjadi submodule, periksa juga root workspace induknya.
3. Jika file `.agents.md` ditemukan, baca seluruh isinya dan patuhi semua instruksinya selama sesi. Jangan hanya membaca bagian yang tampak relevan.
4. Bedakan file `.agents.md` dengan folder `.agents/`; keduanya bukan hal yang sama. Jangan menganggap folder `.agents/` menggantikan file `.agents.md`.
5. Jika file `.agents.md` tidak ditemukan pada root workspace maupun lokasi induk yang relevan, laporkan bahwa file tersebut tidak tersedia. Jangan membuat file pengganti tanpa instruksi pengguna.
6. Setelah membaca `.agents.md`, lanjutkan dengan membaca `README.md`, `AGENTS.md` repository aktif, `MEMORI.md` jika tersedia, seluruh aturan di `.agents/rules/`, serta skill yang relevan sebelum bekerja.
7. Jika sesi dimulai ulang, konteks ter-reset, atau berpindah ke workspace lain, ulangi pemeriksaan ini. Jangan mengandalkan isi `.agents.md` dari sesi atau workspace sebelumnya.

Urutan ini wajib dijalankan sebelum analisis, pencarian, pengeditan, atau tindakan lain pada repository.

## Aturan Wajib

1. Selalu gunakan bahasa Indonesia karena saya tidak bisa berbahasa Inggris.
2. Setelah membaca `.agents.md` pada awal sesi, baca `README.md` di root repository aktif untuk mengetahui konteks proyek.
3. Setelah mengerjakan file kode, wajib menjalankan analisis:
   - Flutter: `flutter analyze`
   - Expo: `npx eslint && npx tsc --noEmit`
4. Wajib selalu memperbarui `MEMORI.md` di root jika mendapatkan informasi terbaru dari saya.
5. Baca terlebih dahulu semua file yang ada di `.agents/rules` dan patuhi semua aturan di dalamnya.
6. Semua skill, aturan, dan perintah bersifat global; sesuaikan dengan tipe repo, yaitu Expo atau Flutter.
7. Sebelum mengedit, baca terlebih dahulu file yang akan diedit.
8. Dilarang menjalankan `npx expo start` tanpa tunnel karena tidak ada emulator. Gunakan development build untuk debugging.
9. Jangan terlalu hemat token; gunakan konteks secukupnya agar pekerjaan akurat.
10. Jadikan file-file di folder `referensi_github` sebagai referensi. Folder tersebut berisi proyek saya yang sudah dibuat.
11. Dilarang berasumsi liar; semua harus sesuai data terbaru.
12. Setiap kali menghapus, menambah, mengganti nama, atau memindahkan file/folder, wajib menjalankan `rg` terlebih dahulu untuk mengecek file mana yang merujuk ke file/folder tersebut. Jika `rg` gagal atau tidak terpasang, gunakan fallback `grep` / `grep -r` sesuai skill `ripgrep` (`.agents/skills/global/ripgrep/SKILL.md`). Jika tool `skill` gagal memuat skill tersebut, jangan berhenti atau mengulang loader yang gagal; baca `SKILL.md` langsung melalui `Read` (atau `cat`/`sed`) sesuai `.agents/rules/pemuatan_skill.md`, lalu lanjutkan dengan fallback pencarian. Perbarui semua referensi agar tetap sinkron.
13. Selalu muat atau baca skill yang sesuai dengan topik. Jika pemanggilan tool `skill` gagal untuk skill apa pun, gunakan fallback pembacaan langsung sesuai `.agents/rules/pemuatan_skill.md`. Di dalam skill terdapat panduan agar pekerjaan dan komunikasi tetap selaras dengan keinginan saya.
14. Semua skill yang terdaftar wajib ditambahkan ke `.agents/rules/skill_index`, disesuaikan dengan folder skill-nya.
15. Setiap kali memperbaiki skill, wajib memperbarui juga file skill yang ada di folder `.agents/rules/skill_index`.
16. Baca file-file yang ada di folder `referensi_github` sebagai referensi untuk meningkatkan proyek ini.
17. Wajib membaca dan mematuhi `.agents/rules/build_hanya_github_actions.md`: Kilo dilarang build lokal dan dilarang memicu GitHub Actions; hanya pengguna yang menjalankan build secara manual melalui halaman GitHub Actions.

## Standar Referensi File dan Nomor Baris

Setiap kali memberikan penjelasan yang berkaitan dengan source code, AI wajib menyertakan tautan Markdown yang dapat diklik menuju file dan nomor baris yang tepat. Tujuannya agar pengguna dapat langsung membuka lokasi kode dari chat tanpa mencari file secara manual.

### 1. Format Tautan Wajib

Gunakan format Markdown berikut:

`[teks_tautan](path/relatif/file.ext:nomor_baris)`

Contoh bentuk yang harus digunakan dalam jawaban:

[WifiScannerModule.kt:128](modules/wifi/android/WifiScannerModule.kt:128)

[ wifi-scanner.ts:45 ](src/services/wifi-scanner.ts:45)

Contoh sintaks generik:

`[contoh](contoh/file.tsx:50)`

Teks yang terlihat boleh berupa nama file dan nomor baris, nama fungsi, atau deskripsi singkat. Tujuan tautan wajib berisi path file yang benar diikuti tanda titik dua dan nomor baris.

### 2. Aturan Wajib

1. Gunakan tautan Markdown `[label](path/file:baris)` untuk setiap referensi lokasi source code yang ditampilkan kepada pengguna.
2. Jangan hanya menampilkan path sebagai teks biasa atau inline code jika lokasi tersebut dapat dibuat menjadi tautan.
3. Jangan membungkus tautan Markdown dengan inline code atau code block. Tautan harus ditulis sebagai Markdown aktif agar dapat diklik.
4. Gunakan path relatif terhadap root repository atau direktori kerja sesi Kilo yang benar-benar menjadi konteks pekerjaan.
5. Ambil nomor baris dari isi file aktual menggunakan pembacaan file atau alat yang menampilkan nomor baris. Jangan menebak atau mengandalkan ingatan.
6. Pastikan tujuan tautan mengikuti pola `path/file.ext:nomor_baris`, bukan hanya nama file.
7. Tampilkan tautan tepat di dekat temuan atau penjelasan yang didukungnya.
8. Jika pembahasan melibatkan beberapa file, buat tautan terpisah untuk setiap file dan jelaskan peran masing-masing.
9. Jika file berubah setelah dianalisis, baca ulang atau periksa ulang nomor baris sebelum mengirim jawaban.
10. Jika nomor baris tidak dapat diverifikasi, jangan membuat tautan dengan nomor perkiraan. Sebutkan path yang diketahui dan jelaskan bahwa nomor baris belum dapat dipastikan.
11. Jangan membuat tujuan tautan dari path tebakan. Pastikan file benar-benar ada di repository/workspace yang sedang dianalisis.
12. Untuk file dengan path yang mengandung spasi atau karakter khusus, pastikan format URL tidak merusak tujuan tautan. Bila tidak yakin, gunakan referensi path yang dapat diresolusikan dan jelaskan keterbatasannya.

### 3. Penelusuran Alur Antarfile

Jika menjelaskan alur yang melibatkan beberapa lapisan, sertakan tautan pada setiap bagian yang relevan. Contoh:

- Pemicu UI: [index.tsx:45](src/app/index.tsx:45)
- Pemanggil service: [wifi-scanner.ts:20](src/services/wifi-scanner.ts:20)
- Implementasi native: [WifiScannerModule.kt:128](modules/wifi/android/WifiScannerModule.kt:128)

Jangan menyimpulkan hubungan pemanggilan hanya berdasarkan nama file. Baca implementasi dan pastikan alur tersebut benar-benar terhubung.

### 4. Format Rentang Baris

Jika penjelasan mencakup beberapa baris, tampilkan rentang pada label tautan, tetapi arahkan tujuan ke baris awal yang telah diverifikasi. Contoh:

[WifiScannerModule.kt:128–145](modules/wifi/android/WifiScannerModule.kt:128)

Dengan demikian, klik membuka file pada baris awal bagian yang dibahas. Jangan menganggap klik akan memilih seluruh rentang kecuali editor memang mendukungnya.

### 5. Jika Tautan Tidak Bisa Dibuka

- Periksa apakah path relatif dihitung dari root repository/direktori sesi yang benar.
- Pada workspace multi-repository, pastikan path mengarah ke repository yang sedang dikerjakan, bukan root workspace induk yang berbeda.
- Pastikan file tersebut benar-benar tersedia dan tidak berada di luar cakupan workspace.
- Jika tautan relatif tidak dapat diresolusikan atau ambigu, periksa direktori kerja sesi. Gunakan path absolut hanya jika diperlukan dan sesuai dukungan editor.
- Jangan menyatakan tautan pasti dapat dibuka apabila path belum berhasil diresolusikan.
- Tetap berikan alasan kegagalan dan jangan mengganti nomor baris terverifikasi dengan perkiraan.

## Checklist Sebelum Bekerja

- [ ] File `.agents.md` pada root workspace aktif sudah dicari dan dibaca, atau ketidaktersediaannya sudah dicatat.
- [ ] Baca semua aturan yang ada.
- [ ] Konteks proyek sudah dipahami sebelum melakukan pekerjaan.
