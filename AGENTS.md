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

## Checklist Sebelum Bekerja

- [ ] File `.agents.md` pada root workspace aktif sudah dicari dan dibaca, atau ketidaktersediaannya sudah dicatat.
- [ ] Baca semua aturan yang ada.
- [ ] Konteks proyek sudah dipahami sebelum melakukan pekerjaan.
