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

Setiap kali memberikan penjelasan yang berkaitan dengan source code, AI wajib menunjukkan lokasi file beserta nomor baris yang tepat agar pengguna dapat membuka kode terkait tanpa mencari secara manual.

### 1. Format Referensi

Gunakan format referensi file berikut:

`path/relatif/terhadap/root/file.ext:nomor_baris`

Contoh:

- `src/app/index.tsx:45`
- `modules/wifi/android/WifiScannerModule.kt:128`
- `src/services/wifi-scanner.ts:45-58`

Tulis referensi sebagai inline code dengan path dan nomor baris dalam satu rentang. Kilo Code dapat mengenali referensi seperti `src/api.py:42` sebagai tautan yang dapat diklik dan membuka file pada baris terkait apabila path dapat diresolusikan oleh workspace/sesi aktif.

### 2. Aturan Wajib

1. Sertakan path file dan nomor baris ketika menunjukkan temuan analisis, kesalahan, implementasi aktual, alur pemanggilan, atau rekomendasi perubahan kode.
2. Gunakan path relatif terhadap root repository yang sedang dianalisis atau direktori sesi aktif Kilo.
3. Ambil nomor baris dari isi file aktual menggunakan pembacaan file atau alat yang menampilkan nomor baris. Jangan menebak atau mengandalkan ingatan.
4. Untuk rentang kode, gunakan format `path/file.ext:baris_awal-bar is_akhir` tanpa spasi pada nilai rentang, misalnya `src/app/index.tsx:20-35`.
5. Jika pembahasan melibatkan beberapa file, tampilkan referensi setiap file secara terpisah dan jelaskan peran masing-masing.
6. Letakkan referensi tepat di dekat temuan atau penjelasan yang didukungnya, bukan hanya mengumpulkannya di akhir jawaban.
7. Jika file berubah setelah dianalisis, baca ulang atau periksa ulang nomor baris sebelum mengirim jawaban.
8. Jika nomor baris tidak dapat diverifikasi, sebutkan path yang diketahui dan jelaskan bahwa nomor baris belum dapat dipastikan.
9. Jangan hanya menyebut nama file, nama folder, class, atau fungsi jika lokasi implementasinya dapat ditemukan.
10. Jangan membuat tautan Markdown dengan URL/path yang dikarang. Gunakan format referensi file Kilo yang sebenarnya dan pastikan path menunjuk ke file dalam workspace aktif.

### 3. Penelusuran Alur Antarfile

Jika menjelaskan sebuah alur yang melibatkan beberapa lapisan, sertakan lokasi pada setiap bagian yang relevan, misalnya:

- Pemicu UI: `src/app/index.tsx:45-62`
- Pemanggil service: `src/services/wifi-scanner.ts:20-38`
- Implementasi native: `modules/wifi/android/WifiScannerModule.kt:128-145`

Jangan menyimpulkan hubungan pemanggilan hanya berdasarkan nama file. Baca implementasi dan pastikan alur tersebut benar-benar terhubung.

### 4. Contoh Format Jawaban

**Temuan: Pemanggilan native module tidak mencapai implementasi yang diharapkan.**

Lokasi pemanggil:
`src/services/wifi-scanner.ts:45-58`

Lokasi implementasi native:
`modules/wifi/android/WifiScannerModule.kt:128-145`

**Penjelasan:**

Jelaskan bukti pada kedua lokasi dan hubungan pemanggilannya.

**Solusi:**

Jelaskan bagian yang perlu diperbaiki beserta path dan baris yang tepat. Bedakan lokasi penyebab dengan lokasi yang hanya terdampak.

### 5. Jika Referensi Tidak Bisa Dibuka

- Pastikan path relatif dihitung dari root repository/direktori sesi yang benar.
- Pada workspace multi-repository, pastikan path mengarah ke repository yang sedang dikerjakan, bukan root workspace induk yang berbeda.
- Jika path relatif tidak dapat diresolusikan atau ambigu, periksa direktori kerja sesi dan gunakan path absolut sebagai alternatif hanya jika diperlukan.
- Jangan menyatakan tautan pasti dapat dibuka apabila path belum berhasil diresolusikan.
- Tetap sertakan path dan nomor baris yang telah diverifikasi agar pengguna dapat menyalin atau menelusurinya.

## Checklist Sebelum Bekerja

- [ ] File `.agents.md` pada root workspace aktif sudah dicari dan dibaca, atau ketidaktersediaannya sudah dicatat.
- [ ] Baca semua aturan yang ada.
- [ ] Konteks proyek sudah dipahami sebelum melakukan pekerjaan.
