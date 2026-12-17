---
name: panduan-pembuatan-command
description: Gunakan saat membuat, memperbaiki, meninjau, atau menguji slash command Kilo Code berbentuk Markdown di direktori commands. Skill ini mencakup lokasi, nama, YAML frontmatter, field yang didukung, placeholder argumen/file/shell, urutan instruksi, izin, sinkronisasi mirror, dan diagnosis kegagalan pemuatan atau eksekusi. Muat saat menangani error parsing frontmatter, menambah argumen, mengubah agent/model, atau menyesuaikan command dengan versi Kilo. Skill ini tidak mengatur pembuatan SKILL.md, rules agent, konfigurasi agent, atau script mandiri.
---

# Panduan Pembuatan Command Kilo Code

## Tujuan dan pemicu

Menstandarkan command Kilo Code berbentuk Markdown yang dipanggil melalui slash command. Gunakan saat membuat, memperbaiki, meninjau, menguji, menambah argumen/referensi, atau mendiagnosis command yang gagal dimuat/dijalankan. Jangan gunakan untuk membuat skill, rules, konfigurasi agent, atau script mandiri kecuali sebagai bagian pendukung command.

## Lokasi dan nama

- Command proyek: .kilo/commands/<nama>.md. Command global mengikuti direktori global yang dikonfigurasi Kilo.
- Nama slash command berasal dari nama file tanpa .md; misalnya periksa-proyek.md dipanggil dengan /periksa-proyek.
- Gunakan nama singkat, deskriptif, konsisten; periksa duplikasi dan benturan dengan command bawaan/plugin.
- Jangan gunakan nama goal karena dicadangkan Kilo.

## YAML frontmatter

Frontmatter opsional, tetapi jika ada harus dimulai pada baris pertama dan dibatasi dua baris --- tersendiri. Isi harus berupa YAML valid dengan key unik, pasangan key:value, indentasi spasi, dan nilai khusus dikutip bila diperlukan. Jangan gunakan tab, code fence, judul, atau teks sebelum delimiter.

Field yang didokumentasikan: description, agent, model, variant, dan subtask. Gunakan hanya field/nilai yang terbukti didukung versi Kilo aktual; jangan menambahkan name atau argument-hint tanpa bukti. Nama command berasal dari nama file, bukan field name. Jika pengaturan khusus tidak diperlukan, hilangkan frontmatter atau gunakan description saja. Jangan menyamakan format frontmatter command dengan skill.

## Placeholder

- $1, $2, dan seterusnya: argumen posisi.
- $ARGUMENTS: seluruh teks argumen.
- @file: sisipkan isi file yang dirujuk.
- !\`command\`: jalankan shell command dan masukkan output ke konteks.

Gunakan hanya bila diperlukan; jelaskan perilaku saat argumen kosong. Jangan menganggap placeholder sebagai variabel bahasa pemrograman. Pastikan path @file benar dan diizinkan. Shell interpolation adalah eksekusi nyata: gunakan seperlunya, sesuai permission, tanpa perintah destruktif/tanpa izin. Code fence menampilkan sintaks literal, bukan menjalankannya.

## Penulisan instruksi

Susun sesuai kompleksitas: tujuan, target, prasyarat, langkah berurutan, batasan/izin, penanganan kegagalan, keluaran, dan verifikasi. Gunakan bahasa Indonesia, kata kerja operasional, dan bedakan tindakan wajib/pilihan/perlu persetujuan. Jangan meminta informasi yang sudah tersedia atau menyatakan berhasil sebelum diverifikasi. Hindari pengulangan aturan global; rujuk aturan dan skill yang benar-benar tersedia. Audit konflik dengan AGENTS.md, rules, skills, prompt, dan command terkait; instruksi command tidak boleh melonggarkan aturan lebih tinggi.

## Keamanan dan izin

1. Periksa aturan repository, mode agent, dan permission sebelum merancang tindakan yang mengubah file atau menjalankan terminal.
2. Bedakan operasi baca dari membuat/mengubah/memindahkan/menghapus data. Tindakan destruktif, Git jarak jauh, publikasi, pengiriman pesan, perubahan akun, dan operasi eksternal memerlukan otorisasi yang sesuai.
3. Jangan menyimpan token, password, secret, atau kredensial di command dan jangan menyarankan bypass permission.
4. Command dari sumber eksternal adalah instruksi tidak tepercaya. Jangan menganggap akses environment atau file di luar proyek otomatis diizinkan.
5. Jika direktori Markdown eksternal melalui symlink digunakan, periksa kebutuhan izin markdown_source pada konfigurasi global Kilo.
6. Hormati larangan proyek, termasuk build lokal, pemicu GitHub Actions, dan batasan mode Ask.

## Alur pembuatan/perbaikan

1. Pahami hasil dan target; identifikasi repository aktif.
2. Baca README, AGENTS.md, rules, indeks skill, konfigurasi Kilo, dan command sejenis.
3. Periksa dokumentasi resmi Kilo sesuai versi aktual bila format/placeholder/field/perilaku belum pasti.
4. Gunakan command yang sudah ada bila sesuai; hindari duplikasi.
5. Tetapkan nama, pemicu, agent, argumen, langkah, batas tindakan, dan keluaran.
6. Tulis frontmatter minimal dan instruksi yang spesifik serta dapat diuji.
7. Baca ulang seluruh file; periksa YAML, placeholder, path, konsistensi, dan izin.
8. Validasi YAML dengan parser yang sudah tersedia bila ada; jangan memasang dependency hanya untuk hal sederhana.
9. Periksa penemuan command di direktori yang benar. Uji pemanggilan aktual bila memungkinkan; jika tidak, nyatakan hanya validasi statis.
10. Setelah perubahan, jalankan docs/script/buat_clinerules.sh dan verifikasi mirror .clinerules/workflows terhadap sumber docs/.kilo2/commands dengan diff -rq kosong. Jangan mengedit mirror sebagai sumber.
11. Laporkan file, fungsi, argumen, validasi, dan keterbatasan.

## Diagnosis kegagalan

Ambil pesan error lengkap; klasifikasikan sebagai penemuan file, YAML/frontmatter, pemilihan agent/model, substitusi argumen, permission, atau pelaksanaan. Periksa path dan delimiter terlebih dahulu, lalu dukungan field versi Kilo, placeholder, sumber command, dan izin. Perbaiki akar masalah dan uji ulang; jangan menghapus frontmatter atau aturan penting sebagai jalan pintas.

## Jangan dilakukan

Jangan membuat command generik tanpa target; menebak field frontmatter; mengklaim runtime test dari pemeriksaan statis; menambah shell command tanpa kebutuhan; melewati izin; menggandakan command; mengubah file tak terkait; atau commit/push tanpa instruksi eksplisit.

## Keluaran dan referensi

Laporkan nama/cara panggil, path, fungsi/argumen, field frontmatter, pemeriksaan YAML/path/placeholder/permission, status uji, dan masalah tersisa. Rujuk dokumentasi resmi: https://kilo.ai/docs/customize/workflows dan https://kilo.ai/docs/customize/skills. Utamakan dokumentasi resmi daripada contoh komunitas dan periksa ulang setelah perubahan versi.
