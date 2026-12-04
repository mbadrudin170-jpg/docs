# Docs — Pusat Dokumentasi dan Konfigurasi Pengembangan

Repository ini menyimpan dokumentasi, konfigurasi AI agent/Kilo Code, aturan kerja, skill yang dapat digunakan kembali, perintah, skrip pembantu, serta kumpulan referensi teknis untuk proyek-proyek pengembangan.

Repository ini **bukan source code aplikasi utama**. Isinya digunakan bersama repository proyek lain melalui konfigurasi dan symlink. Karena digunakan lintas proyek, aturan serta skill global harus tetap dinamis dan tidak boleh mengasumsikan satu framework atau kategori aplikasi tertentu.

Teknologi yang saat ini memiliki materi khusus antara lain Flutter/Dart dan React Native Expo. Materi global tetap dapat digunakan untuk teknologi dan kategori proyek lain.

## Tujuan Repository

- Menyediakan instruksi kerja yang konsisten bagi AI agent dan Kilo Code.
- Menyimpan aturan dan indeks skill global maupun khusus teknologi.
- Menyediakan command Kilo untuk pekerjaan yang berulang.
- Menyimpan skill dengan prosedur dan pengetahuan yang dapat digunakan kembali.
- Menyediakan skrip untuk membantu pengelolaan workspace, pencarian paket/dokumentasi, dan pengelolaan referensi repository.
- Menyimpan konfigurasi editor serta hasil riset teknis.

## Alur Penggunaan

1. Baca README ini untuk memahami isi repository.
2. Baca AGENTS.md sebelum mengerjakan repository proyek yang menggunakan konfigurasi ini.
3. Baca MEMORI.md jika konteks proyek tersebut relevan dengan pekerjaan.
4. Pilih indeks skill yang sesuai di .agents/rules/skill_index/ berdasarkan teknologi dan topik pekerjaan.
5. Baca isi SKILL.md yang relevan sebelum menjalankan tugas.
6. Baca file command di .kilo/commands/ sebelum menggunakan command terkait.
7. Periksa .kilo/kilo.jsonc untuk mengetahui instruksi dan lokasi skill yang didaftarkan ke Kilo Code.

Jangan menganggap seluruh skill harus dimuat untuk setiap tugas. Pilih skill berdasarkan topik pekerjaan, lalu ikuti instruksi skill tersebut.

## Struktur Repository

| Path                                        | Fungsi                                                                                                                                                          |
| ------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| AGENTS.md                                   | Instruksi dasar agent saat bekerja pada proyek yang menggunakan konfigurasi ini.                                                                                |
| MEMORI.md                                   | Memori proyek yang berisi keputusan, konvensi, batasan, konfigurasi, bug penting, dan referensi. Konteksnya perlu diperiksa sebelum digunakan pada proyek lain. |
| .agents/rules/pemuatan_skill.md             | Aturan global fallback pembacaan skill ketika tool pemuatan mengalami kegagalan.                                                                                |
| .agents/rules/build_hanya_github_actions.md | Aturan global: Kilo tidak boleh build lokal atau memicu workflow; build dijalankan manual oleh pengguna melalui GitHub Actions.                                 |
| .agents/rules/integritas_linter.md | Aturan global: perbaiki akar masalah linter dan larang suppression tanpa persetujuan eksplisit. |
| .agents/rules/skill_index/ | Indeks skill global dan indeks berdasarkan teknologi. |
| .agents/skills/                             | Jalur skill yang digunakan agent/Kilo; direktori ini menggunakan symlink menuju folder skills.                                                                  |
| skills/                                     | Lokasi sumber file skill. Skill dikelompokkan berdasarkan cakupan global atau teknologi.                                                                        |
| .kilo/commands/                             | Kumpulan command Kilo dalam format Markdown.                                                                                                                    |
| .kilo/kilo.jsonc                            | Konfigurasi Kilo Code, termasuk instruksi awal, daftar lokasi skill, dan pengaturan agent.                                                                      |
| script/                                     | Skrip pembantu untuk workspace, pembersihan konfigurasi/cache, pencarian, dan pengelolaan referensi.                                                            |
| .vscode/                                    | Pengaturan editor, extension recommendations, launch configuration, dan snippet.                                                                                |
| flutter/                                    | Konfigurasi analisis Flutter serta hasil riset paket Flutter.                                                                                                   |
| react_expo/                                 | Konfigurasi ESLint serta hasil pencarian dokumentasi dan paket JavaScript/React/Expo.                                                                           |
| musik/                                      | Catatan dan referensi teknis terkait proyek atau fitur musik.                                                                                                   |
| .prettierrc                                 | Konfigurasi format Prettier.                                                                                                                                    |
| keybinding.json                             | Kumpulan konfigurasi keybinding editor.                                                                                                                         |
| .gitignore                                  | Aturan file yang tidak disertakan ke Git.                                                                                                                       |

## Aturan dan Indeks Skill

Aturan .agents/rules/pemuatan_skill.md mengatur fallback global: jika tool `skill` gagal, agent tetap wajib mencoba membaca `SKILL.md` secara langsung melalui `Read` atau metode pembacaan file lain sebelum menyatakan skill tidak dapat diakses. File ini didaftarkan pada `.kilo/kilo.jsonc` agar dimuat sejak awal sesi.

Aturan `.agents/rules/build_hanya_github_actions.md` melarang Kilo menjalankan build lokal maupun memicu workflow GitHub Actions. Hanya pengguna yang menjalankan build secara manual melalui halaman GitHub Actions.\n\nFolder .agents/rules/skill_index/ berisi daftar skill yang perlu dipilih berdasarkan konteks:

| File          | Cakupan                            |
| ------------- | ---------------------------------- |
| global_md.md  | Skill lintas proyek dan teknologi. |
| flutter.md    | Skill terkait Flutter/Dart.        |
| react_expo.md | Skill terkait React Native Expo.   |

Indeks hanya membantu menemukan skill. Instruksi lengkap berada di file SKILL.md pada folder skills/.

### Skill Global

Lokasi sumber: skills/global/

| Skill                      | Kegunaan                                                                                                                      |
| -------------------------- | ----------------------------------------------------------------------------------------------------------------------------- |
| git-submodule              | Pengelolaan dan pemeriksaan Git submodule.                                                                                    |
| memori                     | Pengelolaan memori proyek.                                                                                                    |
| panduan-pembuatan-aturan   | Panduan menyusun aturan AI agent yang jelas, dapat diuji, konsisten, aman, dan sesuai cakupan global, teknologi, atau proyek. |
| panduan-pembuatan-skill    | Standar pembuatan dan pemeliharaan skill.                                                                                     |
| panduan-pembuatan-command | Panduan membuat, memperbaiki, meninjau, dan menguji command Kilo Code beserta YAML frontmatter, argumen, serta keamanannya.   |
| pembuatan-snippet          | Pembuatan dan pemeliharaan snippet editor.                                                                                    |
| pencari-paket              | Pencarian dan analisis paket/dependensi.                                                                                      |
| pengelolaan-dependensi     | Pengelolaan dependency lintas ekosistem, termasuk pubspec Flutter dan package.json Expo.                                      |
| penyiapan-workflow-android | Penyiapan dan analisis workflow build Android.                                                                                |
| ripgrep                    | Panduan pencarian file dan teks dengan ripgrep serta fallback.                                                                |
| skill-index                | Pemeliharaan indeks skill.                                                                                                    |
| struktur-pohon             | Pembuatan dan pembaruan struktur folder berbentuk pohon.                                                                      |

### Skill Flutter/Dart

Lokasi sumber: skills/flutter/

| Skill                      | Kegunaan                                      |
| -------------------------- | --------------------------------------------- |
| data-dummy                 | Pola data dummy/mock pada proyek Flutter.     |
| urutan-metode-siklus-hidup | Penataan method lifecycle pada State Flutter. |

### Skill React Native Expo

Lokasi sumber: skills/react_expo/

| Skill                  | Kegunaan                                                   |
| ---------------------- | ---------------------------------------------------------- |
| musik-artwork          | Ekstraksi dan pengelolaan artwork musik pada Android/Expo. |
| penanganan-data-null-expo | Panduan menangani null, undefined, data kosong, dan respons tidak valid pada aplikasi React Native Expo. |
| setup-tabs-expo-router | Konfigurasi navigasi tab dengan Expo Router.               |
| setup-tema-expo        | Pengaturan tema dan sinkronisasi tampilan sistem.          |

Skill baru harus ditempatkan sesuai cakupannya. Perbarui indeks skill yang sesuai ketika menambah atau mengubah daftar skill. Jangan memasukkan pengetahuan khusus proyek ke skill global.

## Command Kilo

Command tersedia di .kilo/commands/. Baca isi file sebelum menjalankannya karena setiap command memiliki ruang lingkup, prasyarat, dan batasan masing-masing.

| File                           | Tujuan berdasarkan nama command                                                           |
| ------------------------------ | ----------------------------------------------------------------------------------------- |
| evaluasi_size_ruang_kerja.md   | Evaluasi ukuran ruang kerja.                                                              |
| mencari_refrensi_github.md     | Mencari dan mengklasifikasikan repository GitHub sebagai referensi proyek.                |
| mode_belajar.md                | Mengaktifkan panduan atau perilaku mode belajar.                                          |
| muat_skill.md                  | Memuat skill yang relevan dengan topik pekerjaan.                                         |
| perbarui_readme.md             | Command untuk pembaruan README; pastikan isi file sesuai dengan tujuan sebelum digunakan. |
| rapikan_file_md.md             | Merapikan file Markdown.                                                                  |
| tambah_log.md                  | Menambahkan catatan log.                                                                  |
| tambah_pengetahuan_ke_skill.md | Menambahkan pengetahuan terverifikasi ke skill yang tepat.                                |

Command yang bersifat global wajib mengidentifikasi konteks proyek terlebih dahulu. Jangan mengunci pencarian atau prosedur pada Flutter, Expo, bahasa, atau kategori tertentu kecuali memang menjadi kebutuhan tugas.

## Skrip Pembantu

Semua skrip berada di script/. Periksa bantuan dan opsi skrip sebelum menjalankannya, terutama skrip yang menghapus file atau cache.

| File                             | Fungsi                                                                                      |
| -------------------------------- | ------------------------------------------------------------------------------------------- |
| buat_symlink.sh                  | Membuat symlink konfigurasi dari folder docs ke root workspace atau membuat symlink kustom. |
| bersihkan_konfigurasi_expo.sh    | Membersihkan konfigurasi/cache React Native dan Expo di HOME.                               |
| bersihkan_konfigurasi_flutter.sh | Membersihkan konfigurasi/cache Flutter dan Dart di HOME.                                    |
| full_clean.sh                    | Membersihkan artefak dan file regenerable proyek Expo.                                      |
| build_apk                        | Memicu workflow build APK melalui GitHub Actions, memantau proses, dan mengunduh artefak.   |
| pencari_dokumen_expo.sh          | Membuat tautan pencarian dokumentasi resmi Expo berdasarkan kata kunci.                     |
| pencari_paket_flutter.sh         | Mencari paket pada ekosistem Flutter/pub.dev.                                               |
| pencari_paket_npm.sh             | Mencari paket pada registry npm.                                                            |
| pencari_paket_react.sh           | Membantu pencarian referensi/paket pada ekosistem React.                                    |
| salin_isi_file_folder.sh         | Mengumpulkan isi file atau folder terpilih ke dokumen Markdown.                             |
| unduh-repo-github.sh             | Mengunduh dan mengekstrak repository GitHub ke folder referensi.                            |

Sebelum menjalankan skrip pembersihan, gunakan opsi dry-run atau list jika tersedia untuk memeriksa target. Jangan menjalankan pembersihan hanya berdasarkan nama skrip tanpa memahami direktori dan file yang akan terdampak.

## Materi Referensi dan Konfigurasi Teknologi

| Path                             | Isi                                               |
| -------------------------------- | ------------------------------------------------- |
| flutter/analysis_options.yaml    | Aturan analisis/lint Flutter.                     |
| flutter/hasil_paket.md           | Hasil riset paket Flutter.                        |
| react_expo/eslint.config.js      | Konfigurasi ESLint untuk materi React/Expo.       |
| react_expo/hasil_dokumen_expo.md | Kumpulan tautan hasil pencarian dokumentasi Expo. |
| react_expo/hasil_paket_npm.md    | Hasil riset paket npm.                            |
| react_expo/hasil_paket_react.md  | Hasil riset paket atau referensi React.           |
| musik/musik.md                   | Catatan dan referensi teknis terkait musik.       |

Dokumen hasil riset dapat berukuran besar. Cari bagian yang relevan sebelum membaca atau menyalin seluruh isinya.

## Integrasi Kilo Code dan Workspace

Konfigurasi utama Kilo berada di .kilo/kilo.jsonc. Saat ini konfigurasi tersebut mendaftarkan:

- Instruksi: aturan fallback pemuatan skill, aturan build hanya oleh pengguna melalui GitHub Actions, MEMORI.md, README.md, dan indeks skill global, Flutter, serta React Native Expo.
- Lokasi skill: .agents/skills/flutter, .agents/skills/react_expo, dan .agents/skills/global.
- Pengaturan agent, retensi konteks, watcher, dan fitur Kilo lainnya.

Skrip buat_symlink.sh menyediakan symlink standar dari folder docs ke root workspace, termasuk konfigurasi agent, Kilo, editor, Prettier, dan bash aliases. Jalankan dari struktur workspace yang benar dan periksa opsi --dry-run sebelum menimpa konfigurasi yang sudah ada.

### Catatan Konsistensi Skill

File skill yang sebenarnya disimpan di folder skills/. Jalur .agents/skills/ digunakan sebagai jalur akses agent/Kilo.

Pada pemeriksaan repository saat README ini diperbarui, .agents/skills/ memiliki symlink untuk global dan react_expo, tetapi belum terlihat memiliki symlink flutter. Sementara itu, .kilo/kilo.jsonc sudah mendaftarkan .agents/skills/flutter. Pastikan symlink tersebut tersedia di workspace agar skill Flutter dapat ditemukan melalui jalur yang dikonfigurasi. Catatan ini menjelaskan kondisi repository saat pemeriksaan dan perlu diperbarui jika struktur berubah.

## Prinsip Pemeliharaan

- Gunakan bahasa Indonesia untuk dokumentasi dan komunikasi proyek.
- Pastikan aturan serta skill global tetap berlaku lintas framework dan kategori proyek.
- Verifikasi struktur, konfigurasi, versi, dan implementasi sebelum menulis dokumentasi.
- Bedakan materi global, materi khusus teknologi, dan pengetahuan khusus proyek.
- Jangan menduplikasi pengetahuan yang sudah ada pada skill atau dokumen referensi.
- Perbarui README jika struktur folder, command, skill, skrip, atau fungsi repository berubah.
- Jangan mencantumkan fitur, file, atau kemampuan yang belum ada dan belum diverifikasi.

## Pemeliharaan

Saat menambahkan file atau folder penting, perbarui bagian struktur repository yang relevan. Saat menambah atau mengubah skill, sinkronkan indeks skill yang sesuai. Saat mengubah command atau skrip, pastikan keterangan dan batasan penggunaannya tetap akurat.
