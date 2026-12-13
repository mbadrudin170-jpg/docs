---
name: skill-index
description: Gunakan saat perlu membuat, memperbarui, atau memeriksa daftar skill wajib di .agents/rules/skill_index, termasuk pendaftaran skill baru, penyesuaikan dengan folder skill, dan sinkronisasi saat skill digunakan.
---

# Skill Index

## Tujuan

Menstandarkan pendaftaran dan pengelolaan semua skill wajib di `.agents/rules/skill_index/`, dengan membagi skill berdasarkan folder skill (flutter, global, react_expo) serta builtin.

## File yang dikelola

- `.agents/rules/skill_index/flutter.md` — skill berbasis Flutter.
- `.agents/rules/skill_index/global_md.md` — skill global (termasuk builtin).
- `.agents/rules/skill_index/react_expo.md` — skill berbasis React Native Expo.

## Format entri skill

Setiap entri wajib menyertakan nama, deskripsi, dan path:

```
- \`nama-skill\` — deskripsi singkat — `.agents/skills/<folder>/<nama-skill>/SKILL.md`
```

Untuk builtin:

```
- \`kilo-config\` — builtin — Guide for Kilo configuration
```

Deskripsi diambil dari frontmatter `description` di file `SKILL.md` skill tersebut.

## Langkah pendaftaran skill baru

1. Buat file skill di `.agents/skills/<folder>/<nama-skill>/SKILL.md` (mis. `global/skill_index/SKILL.md`).
2. Pastikan frontmatter `SKILL.md` memiliki `name` dan `description`.
3. Buka file `.agents/rules/skill_index/<folder>.md` yang sesuai.
4. Tambahkan entri skill baru dengan format: \`nama-skill\` — deskripsi — path.
5. Jika skill baru adalah builtin, tambahkan ke `global_md.md` dengan keterangan `builtin`.
6. Simpan file.
7. Setiap kali pendaftaran atau audit mengubah skill atau entri indeksnya, wajib menjalankan `docs/script/buat_clinerules.sh` sebelum pekerjaan dinyatakan selesai agar salinan datar di `.cline/skills` dan salinan di `.clinerules/rules` (termasuk `skill_index/`) selaras penuh dengan sumber kanoniknya, lalu verifikasi hasilnya.

## Audit Kelengkapan Inventaris Skill

Gunakan prosedur ini saat pengguna meminta audit indeks, atau saat menambah, menghapus, memindahkan, mengganti nama, maupun memperbarui metadata skill.

1. Identifikasi lokasi sumber skill yang benar-benar digunakan oleh repository. Periksa apakah .agents/skills/ atau subfolder teknologinya berupa symlink; ikuti targetnya dan inventarisasi direktori sumber yang sebenarnya.
2. Temukan seluruh file bernama SKILL.md pada kelompok global, flutter, dan react_expo yang tersedia. Jangan menganggap struktur folder tertentu tanpa memeriksa repository.
3. Bandingkan inventaris file dengan seluruh indeks:
   - Setiap SKILL.md harus memiliki tepat satu entri pada indeks kelompok yang benar.
   - Setiap entri harus menunjuk ke file yang benar-benar ada.
   - Nilai name dan description harus sesuai dengan frontmatter file sumber.
   - Tidak boleh ada nama, path, atau pendaftaran ganda.
   - Skill builtin harus dibedakan dari skill yang memiliki file lokal.
4. Laporkan file skill yang belum terdaftar, entri yang menunjuk ke file hilang, metadata yang tidak cocok, serta duplikasi. Jangan menganggap inventaris lengkap jika symlink target atau direktori sumber gagal diakses.
5. Perbaiki hanya ketidaksesuaian yang diminta atau termasuk ruang lingkup tugas, lalu periksa ulang hubungan satu-ke-satu antara file skill dan indeks.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia.
2. Setiap skill yang terdaftar wajib ada di `.agents/rules/skill_index` sesuai folder skillnya.
3. Perbarui indeks ketika skill ditambah, dihapus, dipindahkan, diganti nama, atau metadata `name`/`description`-nya berubah. Penggunaan skill secara normal tidak mengharuskan perubahan indeks.
4. Jangan membuat file `kustom.md` di luar `skill_index`; gunakan struktur yang ada.
5. Sesuaikan daftar skill dengan tipe repo (expo atau flutter).
6. **AI wajib secara otomatis memuat (load) skill yang relevan dengan topik pekerjaan tanpa menunggu pengguna meminta.** Jika ada skill yang cocok dengan topik, muat terlebih dahulu sebelum bekerja. Jangan meminta pengguna untuk menyebutkan nama skill.
7. **Dilarang menyalin dan menempel deskripsi dari skill lain.** Setiap entri skill di skill_index harus memiliki deskripsi sendiri yang diambil dari frontmatter `description` di file `SKILL.md` milik skill tersebut. Jangan menyalin deskripsi dari skill lain, jangan duplikasi deskripsi, dan jangan buat deskripsi yang sama untuk beberapa skill berbeda.
8. Setiap kali mengubah skill atau entri `skill_index`, wajib menjalankan `docs/script/buat_clinerules.sh` sebelum pekerjaan dinyatakan selesai, lalu verifikasi salinan di `.cline/skills` dan `.clinerules/rules` selaras penuh dengan sumber kanoniknya.

## Pemicu penggunaan

- Pengguna meminta pendaftaran skill baru.
- Pengguna ingin memeriksa apakah semua skill wajib sudah terdaftar.
- Ada penambahan, perubahan, atau penghapusan skill.
- AI mendeteksi topik pekerjaan yang cocok dengan salah satu skill terdaftar.

## Yang tidak dilakukan

- Jangan buat file kustom di luar `.agents/rules/skill_index/`.
- Jangan menambahkan skill yang tidak ada file `SKILL.md`-nya di `.agents/skills/`.
