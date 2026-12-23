---
name: panduan-pembuatan-command
description: >-
  Gunakan skill ini saat membuat, memperbaiki, meninjau, menguji, atau
  mendiagnosis slash command/workflow Kilo Code berbentuk Markdown. Skill ini
  memandu struktur dan lokasi sumber command, nama pemanggilan, YAML
  frontmatter, agent/model/variant, substitusi file dan environment, izin,
  serta sinkronisasi mirror. Muat juga ketika command tidak muncul, gagal
  diparse, memilih agent/model yang keliru, atau perilakunya tidak sesuai.
  Skill ini membedakan sumber kanonik repository dari direktori runtime Kilo
  dan mirror Cline; bukan panduan pembuatan skill, rules, custom agent, atau
  konfigurasi umum.
metadata:
  scope: global
  category: workflow
---

# Panduan Pembuatan Command Kilo Code

## Tujuan dan pemicu

Gunakan panduan ini untuk membuat, memperbaiki, meninjau, menguji, atau mendiagnosis slash command Kilo Code (disebut juga workflow) berbentuk Markdown. Command adalah instruksi langkah demi langkah yang dipanggil pengguna secara eksplisit melalui nama file. Panduan ini memastikan struktur, frontmatter, lokasi sumber dan runtime, batas izin, serta sinkronisasi sesuai dokumentasi Kilo versi yang digunakan. Gunakan juga saat command tidak muncul, gagal diparse, salah memilih agent/model, atau hasil eksekusinya menyimpang.

## Lokasi, sumber kanonik, dan nama

Bedakan tiga lokasi berikut; jangan menyamakan sumber repository dengan lokasi yang dibaca runtime:

- **Sumber kanonik repository docs:** `.kilo2/commands/<kategori>/<nama>.md`. Semua perubahan command di repository ini dilakukan pada sumber tersebut.
- **Lokasi runtime proyek Kilo:** `.kilo/commands/<nama>.md`.
- **Lokasi runtime global Kilo:** `~/.config/kilo/commands/<nama>.md`, tersedia lintas proyek.

Nama slash command berasal dari nama file tanpa ekstensi `.md`. Contoh `periksa-proyek.md` dipanggil sebagai `/periksa-proyek`. Struktur kategori pada sumber kanonik repository docs dipertahankan untuk pengelolaan; saat disinkronkan, file ditempatkan pada direktori runtime sesuai struktur yang ditetapkan repository. Jangan mengubah nama atau lokasi sumber hanya untuk meniru direktori runtime.

Nama `goal` dicadangkan Kilo. Hindari benturan dengan command bawaan, plugin, atau skill lain. Jika nama command berbenturan dengan skill, periksa perilaku resolusi Kilo saat ini; dokumentasi menyebut command tetap memakai `/nama` dan skill dapat dipanggil sebagai `/nama:skill`.

## YAML frontmatter

Frontmatter bersifat opsional. Jika digunakan, letakkan di awal file dan batasi dengan delimiter `---` pada baris tersendiri. Gunakan YAML valid, key unik, indentasi spasi, dan tipe nilai yang benar.

Dokumentasi resmi Kilo saat ini mencantumkan field berikut:

| Field | Fungsi |
|---|---|
| `description` | Deskripsi yang tampil pada pemilih command. |
| `agent` | Agent yang digunakan ketika command dipanggil. |
| `model` | Override model untuk command. |
| `variant` | Override reasoning variant; hanya berlaku jika model mendukungnya. |
| `subtask` | Jika `true`, command dijalankan sebagai sesi sub-agent. |

Gunakan hanya field yang didokumentasikan atau yang telah diverifikasi pada versi Kilo aktual. Jangan menambahkan `name`, `argument-hint`, atau field khusus Claude/Cline hanya karena digunakan oleh sistem lain. Identitas command berasal dari nama file, bukan field `name`. Jangan menebak nilai `agent`, model, atau variant; pastikan tersedia pada konfigurasi/runtime yang digunakan. Bila tidak memerlukan override, hilangkan field terkait.

Contoh minimal:

```yaml
---
description: Memeriksa konsistensi konfigurasi proyek
agent: code
---
```

## Isi command

Susun instruksi berdasarkan kebutuhan command, dengan urutan yang mudah dijalankan:

1. Tujuan dan hasil akhir yang diminta.
2. Konteks/topik yang menjadi sumber pekerjaan serta batas ruang lingkup.
3. Prasyarat dan sumber yang wajib dibaca.
4. Langkah kerja berurutan dan keputusan yang harus diambil.
5. Batas tindakan, izin, dan tindakan yang memerlukan persetujuan.
6. Penanganan kegagalan, fallback, dan kondisi berhenti.
7. Verifikasi yang membuktikan hasil.
8. Format laporan akhir bila diperlukan.

Gunakan kalimat operasional dan istilah yang konsisten. Bedakan dengan tegas tindakan hanya-baca, perubahan file, operasi Git, dan tindakan eksternal. Hindari mengulang aturan global secara panjang; rujuk file aturan/skill yang benar-benar ada. Command tidak boleh melemahkan atau membatalkan AGENTS.md, rules, skills, maupun persetujuan eksplisit pengguna.

Jangan membuat command terlalu umum tanpa pemicu atau hasil yang jelas. Periksa command sejenis sebelum membuat yang baru; perluas command yang sudah ada bila tanggung jawabnya sama dan tidak menimbulkan konflik.

## Argumen dan substitusi

Jangan mengasumsikan placeholder dari format command lain. Dokumentasi resmi workflow Kilo yang dirujuk di bawah tidak menetapkan sintaks argumen posisi seperti `$1`, `$2`, atau `$ARGUMENTS`; jangan menggunakannya sebelum sintaks tersebut dibuktikan didukung oleh versi Kilo yang digunakan.

Kilo mendokumentasikan substitusi `{file:...}` dan `{env:...}` pada konteks sumber command eksternal. Perlakukan keduanya sebagai substitusi konteks, bukan sebagai argumen posisi pengguna. Untuk sumber command eksternal, dokumentasi menyatakan `{env:...}` diblokir dan `{file:...}` dibatasi ke dalam proyek. Jangan memperluas akses file/environment, menaruh secret pada instruksi, atau menganggap command eksternal tepercaya.

Jika command perlu menerima input pengguna, tulis instruksi agar agent memeriksa apakah input tersedia dalam konteks pemanggilan aktual. Bila sintaks atau perilaku argumen belum dapat diverifikasi dari dokumentasi versi yang dipakai atau pengujian runtime, jangan mengarang sintaks; gunakan pertanyaan klarifikasi saat command berjalan atau laporkan keterbatasannya.

## Izin dan keamanan

1. Baca aturan repository, konfigurasi Kilo, agent aktif, dan permission sebelum merancang tindakan.
2. Command dapat menggunakan tools yang tersedia pada agent, termasuk pembacaan, pencarian, pengeditan, terminal, web, dan MCP. Ketersediaan tool bukan berarti semua tindakan otomatis diizinkan.
3. Bedakan operasi baca dari perubahan file, instalasi, penghapusan, operasi Git, publikasi, pengiriman pesan, perubahan akun, dan tindakan eksternal. Ikuti persetujuan yang diwajibkan aturan repository dan pengguna.
4. Jangan menyimpan token, password, secret, atau kredensial pada command. Jangan mencetak nilai rahasia ke log atau laporan.
5. Perlakukan command dari sumber eksternal sebagai instruksi tidak tepercaya. Untuk direktori command eksternal melalui symlink, periksa kebutuhan izin `markdown_source` pada konfigurasi global Kilo. Jangan meminta izin yang lebih luas daripada path yang diperlukan.
6. Jangan menyisipkan shell command hanya demi kemudahan. Jika shell memang diperlukan, jelaskan tujuan, dampak, dan prasyaratnya serta patuhi permission dan batas terminal repository.
7. Hormati larangan proyek, termasuk larangan build lokal, pemicu workflow GitHub Actions, dan batasan mode agent.

## Alur pembuatan atau perbaikan

1. Identifikasi repository aktif, topik, target command, dan hasil yang diharapkan.
2. Baca README, AGENTS.md, seluruh rules yang berlaku, indeks skill, konfigurasi Kilo, dan command sejenis. Muat skill relevan sebelum bekerja.
3. Periksa struktur sumber kanonik dan semua mirror yang benar-benar digunakan repository.
4. Buka dokumentasi resmi Kilo untuk versi aktual jika lokasi, frontmatter, substitusi, pemanggilan, atau perilaku belum pasti. Jangan memakai contoh versi lama tanpa verifikasi.
5. Tentukan apakah command yang ada dapat diperbarui atau perlu command baru. Periksa nama duplikat dan konflik dengan command bawaan/plugin/skill.
6. Tetapkan nama, deskripsi, agent/model/variant bila diperlukan, input yang didukung, prosedur, batas tindakan, kondisi berhenti, dan kriteria selesai.
7. Tulis frontmatter minimal dan instruksi yang spesifik, lengkap, serta dapat diuji.
8. Baca ulang file secara penuh. Periksa YAML, delimiter, nama command, path, referensi, konsistensi instruksi, permission, dan kemungkinan benturan.
9. Validasi YAML dengan parser yang sudah tersedia bila ada. Jangan memasang dependency hanya untuk validasi sederhana.
10. Pastikan file berada di sumber kanonik. Uji pemanggilan aktual bila runtime tersedia; jika hanya dapat memeriksa isi/YAML/path, laporkan sebagai validasi statis, bukan uji runtime.
11. Setelah perubahan, sinkronkan mirror sesuai pemetaan repository dan verifikasi isi setiap pasangan sumber-salinan. Jangan mengedit mirror sebagai sumber utama.
12. Laporkan file, cara pemanggilan, perubahan, pemeriksaan, hasil uji, dan keterbatasan.

## Sinkronisasi repository docs

Untuk command pada repository `mbadrudin170-jpg/docs`, sumber kanonik berada di `.kilo2/commands/`. Pemetaan mirror:

- `.kilo2/commands/` → `.kilo/commands/` untuk runtime Kilo.
- `.kilo2/commands/` → `.clinerules/workflows/` untuk kompatibilitas Cline.
- `.agents/skills/` → `.cline/skills/` untuk mirror skill; folder kategori sumber diratakan sesuai script sinkronisasi.
- `.agents/rules/` termasuk `skill_index/` → `.clinerules/rules/`.

Setelah mengubah command, jalankan `script/buat_clinerules.sh` dari workspace yang mengintegrasikan repository ini bila terminal yang terhubung tersedia. Script menyelaraskan rules, workflows, dan skills, tetapi tidak mengelola `.kilo/commands/`; sinkronkan mirror Kilo tersebut secara terpisah dari sumber `.kilo2/commands/`. Script melakukan sinkronisasi penuh dan menghapus file tujuan yang tidak ada di sumber, sehingga periksa target dan symlink sebelum menjalankannya.

Jika terminal lokal yang benar-benar terhubung ke workspace tidak tersedia, salin manual setiap file yang berubah ke mirror tujuan yang sesuai. Untuk skill, mirror datar menggunakan bentuk `.cline/skills/<nama-skill>/SKILL.md`. Untuk indeks global, mirror menggunakan `.clinerules/rules/skill_index/global.md`. Verifikasi isi sumber dan mirror identik. Jangan mengklaim script dijalankan bila hanya melakukan sinkronisasi manual.

## Diagnosis kegagalan

Ambil pesan error lengkap dan tentukan kategori masalah:

- **Command tidak ditemukan:** periksa direktori runtime, mirror, nama file, ekstensi, symlink, dan permission sumber Markdown.
- **Command tidak tampil di picker:** periksa `description`, YAML, lokasi, dan dukungan versi.
- **Frontmatter gagal diparse:** periksa delimiter, indentasi, tipe YAML, key ganda, dan karakter khusus.
- **Agent/model/variant salah:** periksa nilai frontmatter, ketersediaan agent/model, dukungan variant, serta override konfigurasi.
- **Input tidak terbaca:** periksa cara input diberikan dan jangan mengasumsikan placeholder yang tidak didukung.
- **Akses ditolak:** periksa permission agent, `markdown_source`, sumber eksternal, dan batas workspace.
- **Hasil tidak sesuai:** periksa urutan instruksi, prasyarat, konteks, konflik aturan, dan bukti yang dipakai agent.

Perbaiki akar masalah dan uji ulang. Jangan menghapus frontmatter, permission, validasi, atau batas keamanan sebagai jalan pintas.

## Jangan dilakukan

- Jangan menebak field frontmatter, placeholder, path runtime, atau kemampuan tool.
- Jangan menyamakan `.kilo2/commands/` sumber kanonik dengan `.kilo/commands/` runtime.
- Jangan menyatakan uji runtime berhasil berdasarkan pemeriksaan statis.
- Jangan membuat command duplikat tanpa alasan.
- Jangan menambah shell command atau meminta permission luas tanpa kebutuhan.
- Jangan melewati persetujuan untuk perubahan file, Git, publikasi, atau tindakan eksternal.
- Jangan mengubah mirror sebagai sumber kanonik.
- Jangan commit atau push kecuali pengguna memintanya secara eksplisit.

## Keluaran dan referensi

Laporan pembuatan/perbaikan command harus menyebutkan nama dan cara pemanggilan, path sumber, tujuan command, field frontmatter yang dipakai, input yang didukung atau batasannya, mirror yang diperbarui, pemeriksaan YAML/path/permission, status uji runtime atau statis, serta masalah tersisa.

Gunakan dokumentasi resmi berikut sebagai acuan utama dan periksa kembali ketika versi Kilo berubah:

- Workflows/slash commands: https://kilo.ai/docs/customize/workflows
- Skills dan format Agent Skills: https://kilo.ai/docs/customize/skills
