# AGENTS.md

## Aturan Wajib

1. Selalu gunakan bahasa Indonesia karena saya tidak bisa berbahasa Inggris.
2. Sebelum bekerja, baca `README.md` di root untuk mengetahui konteks proyek.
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
12. Setiap kali menghapus, menambah, mengganti nama, atau memindahkan file/folder, wajib menjalankan `rg` terlebih dahulu untuk mengecek file mana yang merujuk ke file/folder tersebut. Jika `rg` gagal atau tidak terpasang, wajib memuat skill `ripgrep` (`.agents/skills/global/ripgrep/SKILL.md`) dan gunakan fallback `grep` / `grep -r`. Perbarui semua referensi agar tetap sinkron.
13. Selalu muat atau baca skill yang sesuai dengan topik. Di dalam skill terdapat panduan agar pekerjaan dan komunikasi tetap selaras dengan keinginan saya.
14. Semua skill yang terdaftar wajib ditambahkan ke `.agents/rules/skill_index`, disesuaikan dengan folder skill-nya.
15. Setiap kali memperbaiki skill, wajib memperbarui juga file skill yang ada di folder `.agents/rules/skill_index`.
16. baca fil file yang ada di folder `referensi_github` sebagai referensi untuk meningkat kan proyek ini.

## Checklist Sebelum Bekerja

- [ ] Baca semua aturan yang ada.
- [ ] Tanyakan pekerjaan kepada saya.
