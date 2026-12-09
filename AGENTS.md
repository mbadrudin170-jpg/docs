# AGENTS.md

## Wajib di Awal Setiap Sesi

Sebelum melakukan pekerjaan, identifikasi root workspace dan repository aktif, lalu baca instruksi repository serta aturan yang tersedia di folder `.agents/`.

**Repository ini menggunakan folder `.agents/` sebagai lokasi aturan dan skill. Folder tersebut merupakan sumber instruksi; jangan mencari atau membuat file instruksi alternatif sebagai penggantinya.**

1. Identifikasi root workspace aktif, bukan hanya subfolder tempat file yang sedang dikerjakan berada.
2. Periksa `AGENTS.md` pada root repository aktif dan root workspace induk jika workspace berisi beberapa repository atau submodule.
3. Periksa keberadaan folder `.agents/` pada repository aktif. Jika folder tersebut berupa symlink, ikuti targetnya dan pastikan target dapat diakses.
4. Jika folder `.agents/rules/` tersedia, baca seluruh file aturan di dalamnya dan patuhi aturan yang berlaku. Jangan menganggap folder `.agents/` kosong atau tidak tersedia hanya karena tidak ada file instruksi tambahan.
5. Baca `README.md` dan `MEMORI.md` pada root repository aktif jika tersedia. Gunakan README untuk memahami proyek dan MEMORI untuk konteks/keputusan yang perlu dipertahankan.
6. Pilih skill yang relevan melalui indeks di `.agents/rules/skill_index/`, lalu baca file `SKILL.md` terkait secara lengkap sebelum menerapkannya. Ikuti fallback pada `.agents/rules/pemuatan_skill.md` jika loader skill gagal.
7. Jika folder `.agents/` atau bagian yang dibutuhkan tidak tersedia, laporkan path yang tidak ditemukan dan lanjutkan hanya dengan instruksi serta sumber yang benar-benar tersedia. Jangan membuat file atau folder pengganti tanpa instruksi pengguna.
8. Jika sesi dimulai ulang, konteks ter-reset, atau berpindah workspace/repository, ulangi pemeriksaan terhadap root dan instruksi yang berlaku. Jangan mengandalkan isi dari sesi atau workspace sebelumnya.

Urutan ini wajib dilakukan sebelum analisis, pencarian, pengeditan, atau tindakan lain pada repository.

## Aturan Wajib

1. Selalu gunakan bahasa Indonesia karena saya tidak bisa berbahasa Inggris.
2. Setelah membaca `AGENTS.md` dan memeriksa aturan pada folder `.agents/` di awal sesi, baca `README.md` di root repository aktif untuk mengetahui konteks proyek.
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
18. **Wajib menggunakan tool pengeditan bawaan Kilo Code untuk setiap perubahan kode.** Gunakan `edit` untuk perubahan terarah, `apply_patch` untuk perubahan berbasis diff jika tersedia, dan `write` untuk membuat file baru atau menulis ulang seluruh file. Dilarang menggunakan Python, skrip, atau perintah terminal sebagai pengganti tool pengeditan Kilo Code untuk mengubah kode. Jika tool pengeditan Kilo Code tidak tersedia atau gagal, jangan langsung beralih ke Python atau metode lain; hentikan perubahan dan laporkan kendalanya. Metode alternatif hanya boleh digunakan setelah mendapat persetujuan eksplisit dari pengguna.
19. **Setiap log wajib menyertakan variabel yang relevan dengan kejadian atau hasil yang dicatat.** Sertakan nama variabel dan nilainya agar konteks log dapat ditelusuri. Pilih hanya variabel yang diperlukan; jangan mencetak seluruh variabel dalam scope, objek/array besar, payload lengkap, atau dump data. Gunakan pesan singkat dan hindari log berulang atau log pada setiap langkah jika tidak memberi informasi baru. **Dilarang menghapus atau mengubah log yang sudah ada tanpa izin eksplisit pengguna**, termasuk log sementara setelah debugging selesai. Jika log dinilai tidak diperlukan, jelaskan alasannya dan minta persetujuan sebelum menghapusnya.
20. Instruksi dalam command, skill, prompt, snippet, atau konfigurasi turunan wajib selaras dengan aturan global dan aturan repository. Jangan membuat instruksi turunan yang melonggarkan atau membatalkan aturan tersebut. Jika menemukan konflik, telusuri semua sumber yang terkait lalu perbaiki instruksi yang bertentangan secara konsisten. Instruksi eksplisit terbaru dari pengguna berlaku untuk ruang lingkup permintaan tersebut.

## Integritas Linter dan Static Analysis

Linter, analyzer, formatter, dan type checker merupakan alat untuk menjaga kualitas, konsistensi, serta keselamatan kode. Tujuan pekerjaan adalah memperbaiki kode agar memenuhi aturan yang berlaku, bukan mengubah atau menonaktifkan aturan agar pemeriksaan terlihat berhasil.

### 1. Prinsip Wajib

1. Pertahankan seluruh aturan pemeriksaan, tingkat severity, dan cakupan file yang sudah ditetapkan dalam konfigurasi proyek.
2. Perlakukan setiap diagnostic sebagai petunjuk untuk menemukan masalah pada kode. Identifikasi nama tool, rule ID, pesan, lokasi, dan penyebabnya sebelum mengubah implementasi.
3. Perbaiki sumber masalah pada kode dengan pendekatan yang sesuai bahasa, framework, API, dan arsitektur proyek.
4. Pertahankan perilaku aplikasi, kontrak API, keamanan tipe, dan maksud implementasi saat memperbaiki pelanggaran.
5. Jangan menganggap pemeriksaan berhasil hanya karena jumlah diagnostic berkurang. Pastikan masalah benar-benar diselesaikan, bukan disembunyikan.
6. Terapkan prinsip ini pada semua teknologi, termasuk tetapi tidak terbatas pada ESLint, TypeScript, Dart/Flutter Analyzer, Kotlin lint, detekt, SwiftLint, dan pemeriksa statis lainnya.

### 2. Urutan Penanganan Pelanggaran

Untuk setiap pelanggaran:

1. Baca pesan diagnostic lengkap, rule ID, file, dan nomor baris.
2. Periksa konfigurasi yang mengaktifkan aturan tersebut serta versi tool dan dependency yang digunakan proyek.
3. Baca implementasi di sekitar lokasi pelanggaran dan telusuri pemanggil atau kode terkait jika dibutuhkan.
4. Periksa dokumentasi resmi aturan atau tool apabila penyebab maupun solusi bergantung pada perilaku teknis tertentu.
5. Tentukan akar masalah dan pilih perbaikan pada kode yang paling kecil, aman, dan sesuai standar proyek.
6. Terapkan perbaikan tanpa mengubah aturan pemeriksaan.
7. Jalankan kembali pemeriksaan yang relevan dan bandingkan hasilnya dengan diagnostic awal.
8. Pastikan perbaikan tidak menimbulkan error, warning, atau regresi baru.
9. Laporkan diagnostic yang berhasil diperbaiki dan yang masih tersisa beserta alasannya.

Jangan melakukan perubahan konfigurasi sebelum akar masalah pada kode diperiksa. Jangan menebak penyebab hanya dari nama rule atau satu baris pesan error.

### 3. Larangan Mengakali Linter

Dilarang melakukan tindakan berikut hanya untuk menyembunyikan pelanggaran atau membuat pemeriksaan tampak lolos:

- Menghapus rule dari konfigurasi linter/analyzer.
- Mengubah severity dari `error` menjadi `warning`, `off`, atau tingkat yang lebih lemah.
- Menambahkan atau memperluas ignore/exclude untuk melewati file, folder, pola, atau jenis diagnostic yang seharusnya diperiksa.
- Menambahkan atau memperluas komentar penonaktifan seperti `eslint-disable`, `@ts-ignore`, `ignore_for_file`, suppression, atau anotasi sejenis tanpa persetujuan eksplisit pengguna untuk rule dan lokasi yang spesifik. Alasan teknis yang disimpulkan agent sendiri bukan persetujuan pengguna.
- Menghapus pemeriksaan dari skrip, pipeline, pre-commit, atau CI.
- Mengubah konfigurasi formatter, analyzer, compiler, atau type checker untuk menyamarkan masalah kode.
- Mengubah tipe menjadi `any`, memakai cast paksa, menghapus validasi, atau memakai fallback yang tidak aman hanya agar diagnostic hilang.

Larangan ini berlaku baik untuk perubahan global maupun lokal. Jangan mengganti satu bentuk pengabaian dengan bentuk lain yang memiliki tujuan sama.

### 4. Pengecualian yang Benar-Benar Diperlukan

Pengecualian bukan solusi pertama. Pertimbangkan hanya jika ada bukti bahwa:

- Diagnostic merupakan false positive yang dapat direproduksi.
- Aturan tidak dapat diterapkan pada bagian tertentu karena batasan API, platform, kode hasil generator, atau kompatibilitas yang dapat dibuktikan.
- Tool memiliki bug atau keterbatasan yang telah dikonfirmasi melalui dokumentasi resmi, issue maintainer, atau eksperimen yang dapat diulang.

Sebelum menerapkan pengecualian:

1. Jelaskan diagnostic, penyebab, bukti, dan alternatif perbaikan yang telah dievaluasi.
2. Sampaikan alasan mengapa perbaikan pada kode tidak layak atau tidak mungkin dilakukan.
3. Minta persetujuan eksplisit pengguna sebelum mengubah konfigurasi, menambahkan suppression, atau membuat pengecualian. Persetujuan untuk memperbaiki kode atau membuat linter lolos tidak dianggap sebagai persetujuan suppression.
4. Setelah disetujui, batasi pengecualian pada baris, simbol, file, atau pola paling sempit yang benar-benar diperlukan.
5. Sertakan komentar alasan teknis dan rule ID jika mekanisme tool mendukungnya.
6. Jangan menonaktifkan aturan secara global jika pengecualian lokal sudah cukup.
7. Catat dampak dan cara menghapus pengecualian ketika penyebabnya sudah tidak berlaku.

Jika pengguna belum menyetujui pengecualian, jangan menerapkannya. Laporkan diagnostic yang belum terselesaikan dan tunggu arahan pengguna.

### 5. Perubahan Konfigurasi Linter

Perubahan konfigurasi linter hanya boleh dilakukan jika pengguna secara eksplisit memintanya atau menyetujui usulan yang disertai bukti teknis.

Sebelum mengubah konfigurasi:

- Identifikasi rule dan file konfigurasi yang tepat.
- Jelaskan alasan teknis serta dampak terhadap seluruh kode yang diperiksa.
- Periksa apakah perubahan memengaruhi proyek lain, direktori lain, atau pipeline CI.
- Utamakan koreksi konfigurasi yang mengembalikan perilaku yang memang dimaksudkan, bukan melonggarkan standar.
- Pertahankan rule lain, severity, cakupan pemeriksaan, dan integrasi yang tidak terkait.
- Jangan menghapus rule yang belum dipahami atau belum terbukti tidak diperlukan.

Perubahan konfigurasi yang diminta secara eksplisit tetap harus dijelaskan dan diverifikasi. Izin untuk memperbaiki kode tidak otomatis berarti izin untuk mengubah standar linter.

### 6. Verifikasi dan Pelaporan

Setelah perbaikan:

1. Jalankan linter, analyzer, atau type checker yang relevan sesuai aturan repository.
2. Pastikan diagnostic awal sudah ditangani pada sumbernya.
3. Pastikan rule, severity, ignore/exclude, dan perintah pemeriksaan tidak dilemahkan untuk menyembunyikan masalah.
   Audit seluruh diff untuk menemukan directive suppression baru atau yang diperluas, serta perubahan konfigurasi yang mengurangi cakupan pemeriksaan. Pastikan setiap pengecualian memiliki persetujuan eksplisit yang mendahului perubahan.
4. Periksa hasil pemeriksaan baru dan pastikan tidak ada regresi yang diperkenalkan.
5. Jika pemeriksaan tidak dapat dijalankan, laporkan hambatan dan jangan mengklaim pemeriksaan berhasil.
6. Sertakan referensi path file dan nomor baris sebagai teks biasa (bukan tautan Markdown) sesuai bagian **Standar Referensi File dan Nomor Baris** di bawah.

Laporan minimal harus menjelaskan:

- Rule ID dan pesan diagnostic yang ditangani.
- Akar masalah.
- Perbaikan pada kode.
- File konfigurasi linter yang diperiksa dan apakah ada perubahan.
- Hasil pemeriksaan ulang.
- Diagnostic yang belum terselesaikan beserta alasan.

## Standar Referensi File dan Nomor Baris

Setiap kali memberikan penjelasan yang berkaitan dengan source code, AI wajib menyebutkan path file dan nomor baris yang tepat sebagai teks biasa (bukan tautan Markdown yang dapat diklik), agar pengguna dapat menemukan lokasi kode tanpa bergantung pada resolusi tautan yang tidak andal di lingkungan cloudshell/preview editor.

### 1. Format Referensi Wajib

Gunakan teks biasa dengan format berikut:

`path/relatif/file.ext:nomor_baris`

Contoh bentuk yang harus digunakan dalam jawaban:

`modules/wifi/android/WifiScannerModule.kt:128`

`src/services/wifi-scanner.ts:45`

Contoh sintaks generik:

`contoh/file.tsx:50`

Teks yang terlihat boleh berupa nama file dan nomor baris, nama fungsi, atau deskripsi singkat. Wajib menyertakan path file yang benar diikuti tanda titik dua dan nomor baris.

Dilarang menggunakan tautan Markdown `[label](path/file:baris)` untuk referensi lokasi source code, karena resolusi tautan di cloudshell/preview editor tidak andal dan dapat mengarah ke path yang salah.

### 2. Aturan Wajib

1. Tampilkan path dan nomor baris sebagai teks biasa (boleh dalam inline code) untuk setiap referensi lokasi source code.
2. Jangan gunakan tautan Markdown yang dapat diklik untuk referensi lokasi source code.
3. Gunakan path relatif terhadap root repository atau direktori kerja sesi Kilo yang benar-benar menjadi konteks pekerjaan.
4. Ambil nomor baris dari isi file aktual menggunakan pembacaan file atau alat yang menampilkan nomor baris. Jangan menebak atau mengandalkan ingatan.
5. Pastikan referensi mengikuti pola `path/file.ext:nomor_baris`, bukan hanya nama file.
6. Tampilkan referensi tepat di dekat temuan atau penjelasan yang didukungnya.
7. Jika pembahasan melibatkan beberapa file, buat referensi terpisah untuk setiap file dan jelaskan peran masing-masing.
8. Jika file berubah setelah dianalisis, baca ulang atau periksa ulang nomor baris sebelum mengirim jawaban.
9. Jika nomor baris tidak dapat diverifikasi, jangan membuat referensi dengan nomor perkiraan. Sebutkan path yang diketahui dan jelaskan bahwa nomor baris belum dapat dipastikan.
10. Jangan membuat referensi dari path tebakan. Pastikan file benar-benar ada di repository/workspace yang sedang dianalisis.
11. Untuk file dengan path yang mengandung spasi atau karakter khusus, pastikan format tidak merusak referensi. Bila tidak yakin, gunakan referensi path yang dapat diresolusikan dan jelaskan keterbatasannya.

### 3. Penelusuran Alur Antarfile

Jika menjelaskan alur yang melibatkan beberapa lapisan, sertakan referensi pada setiap bagian yang relevan. Contoh:

- Pemicu UI: `src/app/index.tsx:45`
- Pemanggil service: `src/services/wifi-scanner.ts:20`
- Implementasi native: `modules/wifi/android/WifiScannerModule.kt:128`

Jangan menyimpulkan hubungan pemanggilan hanya berdasarkan nama file. Baca implementasi dan pastikan alur tersebut benar-benar terhubung.

### 4. Format Rentang Baris

Jika penjelasan mencakup beberapa baris, tampilkan rentang pada label referensi, tetapi arahkan ke baris awal yang telah diverifikasi. Contoh:

`modules/wifi/android/WifiScannerModule.kt:128–145`

Dengan demikian, buka file pada baris awal bagian yang dibahas. Jangan menganggap referensi akan memilih seluruh rentang kecuali editor memang mendukungnya.

### 5. Jika Referensi Tidak Bisa Dibuka

- Periksa apakah path relatif dihitung dari root repository/direktori sesi yang benar.
- Pada workspace multi-repository, pastikan path mengarah ke repository yang sedang dikerjakan, bukan root workspace induk yang berbeda.
- Pastikan file tersebut benar-benar tersedia dan tidak berada di luar cakupan workspace.
- Jika path relatif tidak dapat diresolusikan atau ambigu, periksa direktori kerja sesi. Gunakan path absolut hanya jika diperlukan dan sesuai dukungan editor.
- Jangan menyatakan referensi pasti dapat dibuka apabila path belum berhasil diresolusikan.
- Tetap berikan alasan kegagalan dan jangan mengganti nomor baris terverifikasi dengan perkiraan.

## Checklist Sebelum Bekerja

- [ ] Folder `.agents/` pada repository/workspace aktif sudah diperiksa; seluruh aturan yang tersedia sudah dibaca, atau keterbatasannya sudah dicatat.
- [ ] Baca semua aturan yang ada.
- [ ] Konteks proyek sudah dipahami sebelum melakukan pekerjaan.
