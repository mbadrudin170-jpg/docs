# docs

Repository ini adalah pusat dokumentasi dan konfigurasi kerja AI agent/Kilo Code untuk proyek-proyek pengembangan. Repository menyimpan aturan, indeks skill, instruksi kerja, command, prompt, konfigurasi editor, skrip pembantu, dan referensi teknis.

Repository ini **bukan source code aplikasi**. Repository proyek dapat menggunakannya sebagai Git submodule dan menghubungkan konfigurasi yang diperlukan melalui symlink.

## Tujuan

- Menjaga cara kerja AI agent tetap konsisten lintas repository.
- Menyimpan aturan global dan indeks untuk menemukan skill yang relevan.
- Menyediakan prosedur kerja berulang melalui skill.
- Menyediakan command dan prompt untuk tugas Kilo Code.
- Menyimpan skrip pembantu workspace dan referensi teknis Flutter serta React Native Expo.

## Mulai menggunakan

Saat mulai bekerja pada repository yang menggunakan konfigurasi ini:

1. Pastikan root workspace dan repository aktif.
2. Periksa keberadaan folder `.agents/` pada root workspace dan lokasi induk yang relevan.
3. Baca `README.md`, `AGENTS.md`, dan `MEMORI.md` pada repository aktif jika tersedia.
4. Baca seluruh aturan yang berlaku di `.agents/rules/`.
5. Baca seluruh entri pada indeks global dan indeks teknologi yang berlaku; evaluasi setiap skill termasuk yang mendukung secara tidak langsung, lalu baca penuh semua file `SKILL.md` yang terbukti relevan.
6. Baca file command di `.kilo2/commands/` sebelum menjalankan command terkait.
7. Periksa `.kilo/kilo.jsonc` dan `.kilo2/kilo2.json` untuk memahami konfigurasi Kilo Code.

Jangan memuat seluruh isi skill secara membabi buta. Namun, **seluruh entri dalam indeks yang berlaku wajib dievaluasi satu per satu** sebelum memilih. Jangan berhenti setelah menemukan satu skill atau hanya mencocokkan kata kunci secara persis. Muat semua skill yang menangani unit pekerjaan utama maupun aspek pendukung yang benar-benar terlibat; jika relevansinya masih masuk akal tetapi belum pasti, periksa isi `SKILL.md` sebelum mengeluarkannya dari kandidat.

## Struktur repository

| Path                         | Fungsi                                                                                                                           |
| ---------------------------- | -------------------------------------------------------------------------------------------------------------------------------- |
| `AGENTS.md`                  | Instruksi utama bagi AI agent saat bekerja pada repository ini.                                                                  |
| `MEMORI.md`                  | Memori dan keputusan yang berkaitan dengan konteks repository ini. Jangan menganggap isinya otomatis berlaku untuk semua proyek. |
| `.agents/rules/`             | Aturan kerja global dan aturan pendukung.                                                                                        |
| `.agents/rules/skill_index/` | Indeks skill global, Flutter, dan React Native Expo.                                                                             |
| `.agents/skills/`            | Skill global di `.agents/skills/global/`; skill Flutter dan React Native Expo terhubung dari `skills/flutter/` dan `skills/react_expo/`. |
| `.clinerules/`               | Salinan sinkronisasi rules dan workflows untuk Cline, dihasilkan oleh `script/buat_clinerules.sh` dari sumber kanonik; jangan mengedit salinan ini sebagai sumber utama. |
| `.cline/`                    | Salinan sinkronisasi skills untuk Cline, dihasilkan oleh `script/buat_clinerules.sh` dari sumber kanonik; jangan mengedit salinan ini sebagai sumber utama. |
| `.kilo2/commands/`           | Command Kilo Code untuk pekerjaan berulang.                                                                                      |
| `.kilo2/kilo2.json`          | Konfigurasi Kilo Code.                                                                                                           |
| `.kilo/prompts/`             | Prompt yang dapat digunakan dalam alur kerja Kilo Code.                                                                          |
| `.kilo/kilo.jsonc`           | Konfigurasi Kilo Code.                                                                                                           |
| `skills/`                    | Materi skill berdasarkan teknologi: Flutter di `skills/flutter/` dan React Native Expo di `skills/react_expo/`.                  |
| `plugins/khusus/`            | Sumber kanonik skill khusus plugin ChatGPT Khusus dan manifest pemetaan sinkronisasi; terpisah dari skill Kilo Code.              |
| `script/`                    | Skrip pembantu workspace, konfigurasi, pencarian, dan pengelolaan repository.                                                    |
| `flutter/`                   | Konfigurasi analisis dan referensi teknis Flutter/Dart.                                                                          |
| `react_expo/`                | Konfigurasi dan referensi teknis React/React Native/Expo.                                                                        |
| `snippets/`                  | Snippet editor untuk Flutter dan React Native Expo (`snippets/flutter.code-snippets`, `snippets/react-expo.code-snippets`).     |
| `.vscode/`                   | Pengaturan editor, rekomendasi extension, dan snippet.                                                                           |
| `keybinding.json`            | Konfigurasi keybinding editor.                                                                                                   |

## Aturan penting

Beberapa aturan yang perlu diperhatikan:

- **Pemuatan skill:** jika mekanisme pemuatan skill gagal, baca file `SKILL.md` secara langsung sebelum menyatakan skill tidak tersedia.
- **Integritas linter:** perbaiki akar masalah pada kode. Jangan menonaktifkan rule, memperluas ignore, atau menambahkan suppression tanpa persetujuan eksplisit.
- **Build Android:** jangan menjalankan build aplikasi secara lokal atau memicu workflow GitHub Actions. Build dimulai sendiri oleh pengguna melalui halaman GitHub Actions.
- **Referensi repository:** ketika mengerjakan proyek, periksa folder `referensi_github/` pada repository aktif sesuai aturan yang berlaku.

Baca isi aturan sebelum melakukan pekerjaan; ringkasan ini bukan pengganti instruksi lengkap.

## Skill dan indeks

Indeks skill berada di:

- [Skill global](.agents/rules/skill_index/global_md.md)
- [Skill Flutter](.agents/rules/skill_index/flutter.md)
- [Skill React Native Expo](.agents/rules/skill_index/react_expo.md)

Indeks menjelaskan kapan skill digunakan dan lokasi file `SKILL.md`. Setiap entri harus dievaluasi pada setiap permintaan repository yang sesuai, sedangkan isi skill dimuat penuh untuk seluruh skill yang terbukti relevan. Jika inventaris atau metadata skill berubah, sinkronkan indeks sesuai panduan pemeliharaan skill.

## Command dan skrip

- `.kilo2/commands/` berisi command Kilo Code. Baca file command terkait sebelum menggunakannya.
- `script/` berisi skrip pembantu, antara lain pembuatan symlink, pembersihan konfigurasi Flutter/Expo, pencarian paket/dokumentasi, dan pengelolaan repository.
- `script/build_apk` merupakan helper terkait workflow APK pada proyek yang mengintegrasikannya. Patuhi aturan build proyek aktif; README ini tidak memberi izin untuk memicu workflow atau melakukan build lokal.

Periksa bantuan atau isi skrip sebelum menjalankannya, terutama skrip yang mengubah file, konfigurasi, atau Git repository.

## Integrasi dengan repository proyek

Repository proyek dapat menambahkan repository ini sebagai submodule pada folder `docs/`. Contoh konfigurasi submodule:

```ini
[submodule "docs"]
    path = docs
    url = https://github.com/mbadrudin170-jpg/docs.git
    branch = main
```

Lokasi symlink dan cara integrasi dapat berbeda antarproyek. Periksa konfigurasi serta skrip integrasi pada repository yang sedang dikerjakan; jangan mengasumsikan semua proyek memiliki struktur yang sama.

## Pemeliharaan dokumentasi

Saat memperbarui repository ini:

1. Pastikan perubahan sesuai cakupan: aturan global, skill teknologi, command, prompt, atau dokumentasi.
2. Hindari memasukkan keputusan khusus satu aplikasi ke aturan atau skill global.
3. Perbarui indeks ketika skill ditambah atau diubah.
4. Pastikan tautan dan path yang disebutkan memang tersedia.
5. Pisahkan instruksi yang berlaku umum dari contoh khusus suatu proyek.
6. Jangan mencantumkan secret, token, password, atau data sensitif.

README ini berfungsi sebagai peta repository. Detail prosedur tetap berada di file aturan, skill, command, dan dokumentasi masing-masing.
