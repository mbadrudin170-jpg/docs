---
name: panduan-pembuatan-skill
description: Gunakan saat membuat, memperbarui, meninjau file SKILL.md atau memutuskan apakah pengetahuan perlu skill baru atau cukup masuk ke skill yang sudah ada, agar format, nama, struktur, cakupan, dan kepemilikan topik skill konsisten.
---

# Panduan Pembuatan Skill

## Tujuan

Menjamin setiap skill yang dibuat memiliki format, nama, dan struktur yang konsisten, sehingga mudah ditemukan, dimuat, dan digunakan sesuai topik pekerjaan.

## Lokasi file skill

Setiap skill ditempatkan di:

```
.agents/skills/<folder>/<nama-skill>/SKILL.md
```

Folder `<folder>` harus salah satu dari:
- `flutter` — skill khusus Flutter
- `global` — skill yang berlaku untuk semua tipe repo
- `react_expo` — skill khusus React Native Expo

## Cakupan Skill

Cakupan skill ditentukan oleh foldernya dan berlaku untuk semua repository pada cakupan itu, bukan untuk satu repository tertentu:

- Folder `global` berlaku untuk semua tipe repo, lintas framework (Flutter, Expo, dan lain-lain). Skill global tidak boleh menyebut nama API, properti komponen, atau pola kode khusus satu framework sebagai norma.
- Folder `flutter` berlaku untuk semua repo Flutter. Folder `react_expo` berlaku untuk semua repo React Native Expo.
- Nama repository, path berkas layar, nama basis data, nama paket, atau nilai konfigurasi khusus satu repo tidak boleh ditulis sebagai norma wajib. Bila nilai tersebut perlu dicantumkan sebagai bukti, tulis sebagai contoh terpasang yang dilabeli jelas, dan tuliskan pola umumnya secara terpisah tanpa nilai repo tersebut.
- Pola yang sama pada domain berbeda tetap satu skill: misalnya pola menampilkan daftar musik pada satu repo adalah contoh penerapan skill yang sama untuk repo lain yang juga menampilkan musik, bukan skill khusus repo asal contohnya.
- Sebelum menyimpan skill baru atau pembaruan, periksa ulang kalimat yang mengunci satu repo (mis. "pada repository X kondisinya adalah...") dan ubah menjadi pola umum ditambah contoh opsional yang dilabeli.

## Kapan membuat skill baru dan kapan memperbarui yang ada

Sebelum membuat skill baru, tentukan pemilik topiknya lewat urutan berikut:

1. Periksa seluruh indeks skill dan nilai description pada frontmatter setiap skill yang relevan, termasuk skill pasangan global dan teknologi pendampingnya serta skill area pendukung yang cakupannya beririsan.
2. Bila satu skill sudah memiliki topik itu, perbarui skill tersebut pada bagian yang sesuai. Jangan membuat skill baru yang isinya mengulang kewajiban atau prosedur milik skill lain, dan jangan memindahkan kepemilikan topik tanpa memperbarui indeks serta rujukan terkait.
3. Bila pengetahuan hanya tersebar sebagai fragmen pada skill area masing-masing dan masalahnya berada pada satu area, perbaiki pada skill area pemiliknya. Penyebaran itu bukan alasan membuat skill umum berisi kumpulan trik yang mengulang isi skill area.
4. Skill baru hanya layak bila kebutuhan itu berulang, mempunyai pemicu yang berbeda dari skill yang ada, dan mempunyai metode bersama yang belum dimiliki skill mana pun, misalnya metode pengukuran dan penentuan hambatan sebelum perbaikan diserahkan kepada skill area. Bila syarat itu belum terpenuhi atau masih berupa satu kejadian, laporkan usulan beserta alasannya kepada pengguna terlebih dahulu, bukan membuat skill baru secara otomatis.
5. Pastikan nama skill baru belum dipakai skill lain pada kategori mana pun, karena salinan datar untuk alat lain menggabungkan semua kategori ke satu folder tujuan sehingga dua nama yang sama akan saling menimpa.
6. Untuk keputusan aturan atau skill, ikuti uji wajib dibaca setiap saat pada skill panduan-pembuatan-aturan; jangan menyalin teks kewajibannya ke skill ini karena skill tersebut adalah pemilik topiknya.

## Aturan nama skill

Nama skill (nilai `name` di frontmatter dan nama folder) harus:
- Hanya huruf kecil (`a-z`)
- Hanya angka (`0-9`)
- Hanya tanda hubung (`-`) sebagai pemisah kata
- Tidak boleh mengandung underscore (`_`), spasi, atau huruf besar

Contoh yang benar: `skill-index`, `pencari-paket`, `setup-tabs-expo-router`

## Format frontmatter

Setiap file `SKILL.md` harus diawali dengan frontmatter YAML:

```yaml
---
name: nama-skill
description: Deskripsi singkat satu kalimat tentang kapan skill ini digunakan.
---
```

## Struktur wajib file SKILL.md

Setiap skill harus mencakup section-section berikut (dalam bahasa Indonesia):

1. `# <Judul Skill>` — judul sesuai nama skill
2. `## Tujuan` — tujuan singkat penggunaan skill
3. `## Format yang dipakai` (opsional) — format file atau pola yang dihasilkan
4. `## Pola` (opsional) — contoh kode/pola yang dipakai
5. `## Langkah` — langkah-langkah penggunaan skill
6. `## Pemicu penggunaan` — kondisi kapan skill ini dipanggil
7. `## Yang tidak dilakukan` — hal yang dilarang dalam skill ini
8. `## Aturan wajib` — aturan keras yang harus dipatuhi

## Pendaftaran ke skill_index

Setiap skill baru wajib didaftarkan di `.agents/rules/skill_index/<folder>.md` sesuai foldernya:

- Flutter → `.agents/rules/skill_index/flutter.md`
- Global → `.agents/rules/skill_index/global_md.md`
- React Native Expo → `.agents/rules/skill_index/react_expo.md`

Format entri:

```
- `nama-skill` — `.agents/skills/<folder>/<nama-skill>/SKILL.md`
```

Untuk builtin (mis. `kilo-config`), tambahkan keterangan `builtin`.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill.
2. Nama skill hanya boleh huruf kecil, angka, dan tanda hubung (tanpa underscore).
3. Setiap skill wajib memiliki file `SKILL.md` dengan frontmatter `name` dan `description`.
4. Setiap skill baru wajib terdaftar di `.agents/rules/skill_index` sesuai foldernya.
5. Setiap kali menggunakan skill, wajib memuat/membaca file `SKILL.md`-nya terlebih dahulu.
6. Jangan membuat file kustom di luar `.agents/rules/skill_index/`.
7. Setiap kali membuat, memperbarui, menghapus, memindahkan, mengganti nama, atau mengubah metadata skill (termasuk sinkronisasi entri di `skill_index`), wajib menjalankan `docs/script/buat_clinerules.sh` sebelum pekerjaan dinyatakan selesai agar salinan datar di `.cline/skills` dan salinan rules di `.clinerules/rules` selaras penuh dengan sumber kanoniknya, lalu verifikasi hasilnya (jumlah file dan isi salinan sama dengan sumber). Jangan mengedit salinan di `.cline/skills/` sebagai sumber utama.
8. Cakupan skill mengikuti foldernya: `global` untuk semua tipe repo lintas framework, `flutter` untuk semua repo Flutter, dan `react_expo` untuk semua repo React Native Expo. Skill tidak boleh dikhususkan untuk satu repository; nama repository, path berkas layar, nama basis data, nama paket, atau nilai konfigurasi khusus satu repo hanya boleh muncul sebagai contoh terpasang yang dilabeli jelas, didampingi pola umum yang tidak memuat nilai repo tersebut.
9. Sebelum membuat skill baru, periksa kepemilikan topik pada seluruh indeks dan frontmatter skill yang relevan, termasuk pasangan global dan teknologi serta skill area pendukung. Bila topik sudah ada pemiliknya, perbarui pemiliknya dan jangan membuat skill baru yang menumpang tindih.

## Pemicu penggunaan

- Pengguna ingin membuat skill baru.
- Pengguna ingin memperbarui skill yang sudah ada.
- Perlu memutuskan apakah pengetahuan baru memerlukan skill baru atau cukup masuk ke skill yang sudah ada.
- Perlu meninjau apakah skill sudah konsisten dengan standar ini.

## Yang tidak dilakukan

- Jangan gunakan underscore atau huruf besar dalam nama skill.
- Jangan buat skill tanpa file `SKILL.md`.
- Jangan lupa mendaftarkan skill baru ke `skill_index`.
- Jangan membuat skill baru bila topiknya sudah dimiliki skill yang ada, termasuk pasangan skill global dan teknologi pendampingnya atau skill area pendukungnya; perbarui skill pemiliknya.
- Jangan membuat file `kustom.md` di luar struktur `skill_index`.
- Jangan mengunci skill pada satu repository dengan menuliskan nama repository, path berkas layar, nama basis data, nama paket, atau nilai konfigurasi repo tertentu sebagai norma wajib.
