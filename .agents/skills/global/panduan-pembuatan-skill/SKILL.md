---
name: panduan-pembuatan-skill
description: Gunakan saat membuat, memperbarui, meninjau file SKILL.md atau memutuskan apakah pengetahuan perlu skill baru atau cukup masuk ke skill yang sudah ada.
---

# Panduan Pembuatan Skill

## Tujuan
Menjamin skill memiliki format, nama, dan struktur konsisten agar mudah ditemukan, dimuat, dan digunakan sesuai topik.

## Lokasi file skill
Setiap skill ditempatkan di `.agents/skills/<folder>/<nama-skill>/SKILL.md`.
Folder `<folder>` harus salah satu: `flutter`, `global`, atau `react_expo`.

## Cakupan Skill
- `global`: semua tipe repo, lintas framework. Dilarang menyebut API/komponen khusus framework sebagai norma.
- `flutter`: semua repo Flutter.
- `react_expo`: semua repo React Native Expo.
- Nilai repo (nama path basis data paket konfigurasi) hanya boleh contoh terpasang, dilabeli jelas, dengan pola umum tanpa nilai repo.

## Kapan membuat skill baru dan kapan memperbarui yang ada
1. Periksa seluruh indeks dan description frontmatter skill relevan (global + teknologi pendamping + skill area pendukung).
2. Jika skill ada, perbarui skill tersebut. Jangan mengulang kewajiban atau memindahkan kepemilikan topik tanpa update indeks rujukan.
3. Jika pengetahuan tersebar fragment per skill area, perbaiki di skill area pemilik. Bukan alasan buat skill umum mengulang isi area.
4. Skill baru layak bila kebutuhan berulang, pemicu berbeda dari skill ada, dan punya metode bersama belum dimiliki skill mana pun. Bila syarat belum terpenuhi, laporkus ke pengguna jangan buat otomatis.
5. Pastikan nama skill baru belum dipakai skill lain pada kategori apa pun (salinan datar gabung kategori jadi satu folder, nama sama menimpa).
6. Ikuti uji wajib tiap saat di skill panduan-pembuatan-aturan; jangan menyalin teks kewajibannya ke skill ini.

## Aturan nama skill
Hanya huruf kecil `a-z`, angka `0-9`, dan tanda hubung `-` sebagai pemisah. Boleh: `skill-index`, `pencari-paket`, `setup-tabs-expo-router`. Dilarang underscore `_`, spasi, huruf besar.

## Format frontmatter
Setiap file `SKILL.md` harus diawali frontmatter YAML:
```yaml
---
name: nama-skill
description: Deskripsi singkat satu kalimat tentang kapan skill ini digunakan.
---
```

## Struktur wajib file SKILL.md
Setiap skill harus mencakup (bahasa Indonesia):
1. `# <Judul Skill>` — judul sesuai nama skill
2. `## Tujuan` — tujuan singkat penggunaan skill
3. `## Format yang dipakai` (opsional) — format file atau pola hasil
4. `## Pola` (opsional) — contoh kode/pola
5. `## Langkah` — langkah-langkah penggunaan skill
6. `## Pemicu penggunaan` — kondisi kapan skill dipanggil
7. `## Yang tidak dilakukan` — hal dilarang dalam skill
8. `## Aturan wajib` — aturan keras harus dipatuhi

## Pendaftaran ke skill_index
Setiap skill baru wajib didaftarkan di `.agents/rules/skill_index/<folder>.md` sesuai folder:
- Flutter → `flutter.md`
- Global → `global_md.md`
- React Native Expo → `react_expo.md`

Format entri: `- `nama-skill` — .agents/skills/<folder>/<nama-skill>/SKILL.md`
Untuk builtin (mis. `kilo-config`), tambahkan keterangan `builtin`.

## Aturan wajib
1. Selalu gunakan bahasa Indonesia.
2. Nama skill hanya boleh huruf kecil, angka, tanda hubung (tanpa underscore).
3. Setiap skill wajib punya file `SKILL.md` dengan frontmatter `name` dan `description`.
4. Setiap skill baru wajib terdaftar di `.agents/rules/skill_index` sesuai folder.
5. Setiap kali menggunakan skill, wajib memuat/membaca file `SKILL.md`-nya terlebih dahulu.
6. Jangan membuat file kustom di luar `.agents/rules/skill_index/`.
7. Setiap kali membuat, memperbarui, menghapus, memindahkan, mengganti nama, atau mengubah metadata skill (termasuk sinkronisasi `skill_index`), wajib menjalankan `docs/script/buat_clinerules.sh` sebelum pekerjaan selesai agar salinan datar `.cline/skills` dan `.clinerules/rules` selaras penuh dengan sumber kanoniknya, lalu verifikasi hasilnya (jumlah file dan isi salinan sama dengan sumber). Jangan edit salinan di `.cline/skills/` sebagai sumber utama.
8. Cakupan skill mengikuti folder: `global` untuk semua tipe repo lintas framework, `flutter` untuk semua repo Flutter, `react_expo` untuk semua repo React Native Expo. Skill dilarang dikhususkan untuk satu repo; nilai repo hanya boleh contoh terpasang dilabeli jelas, didampingi pola umum tanpa nilai repo.
9. Sebelum membuat skill baru, periksa kepemilikan topik pada seluruh indeks dan frontmatter skill relevan (termasuk pasangan global dan teknologi pendamping, skill area pendukung). Bila topik sudah ada pemiliknya, perbarui pemiliknya dan jangan buat skill baru yang menumpang tindih.

## Pemicu penggunaan
- Pengguna ingin membuat skill baru.
- Pengguna ingin memperbarui skill yang sudah ada.
- Perlu memutuskan apakah pengetahuan baru memerlukan skill baru atau cukup masuk ke skill yang sudah ada.
- Perlu meninjau apakah skill sudah konsisten dengan standar ini.

## Yang tidak dilakukan
- Jangan gunakan underscore atau huruf besar dalam nama skill.
- Jangan buat skill tanpa file `SKILL.md`.
- Jangan lupa mendaftarkan skill baru ke `skill_index`.
- Jangan membuat skill baru bila topiknya sudah dimiliki skill yang ada (termasuk pasangan global dan teknologi pendamping, skill area pendukung); perbarui skill pemiliknya.
- Jangan membuat file `kustom.md` di luar struktur `skill_index`.
- Jangan mengunci skill pada satu repository dengan menuliskan nilai repo tertentu sebagai norma wajib.