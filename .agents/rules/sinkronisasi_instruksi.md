# Sinkronisasi Instruksi dan Mirror

## Tujuan

Menetapkan satu prosedur sinkronisasi untuk mirror rules, skills, dan commands dari sumber kanonik repository docs.

## Sumber dan pemetaan

Ubah hanya sumber kanonik berikut:

- `.agents/rules/` → `.clinerules/rules/`, termasuk `skill_index/`.
- `.agents/skills/` → `.cline/skills/`.
- `.kilo2/commands/` → `.kilo/commands/` dan `.clinerules/workflows/`.

`.cline/` hanya untuk mirror skill. Jangan menaruh rules atau commands di dalamnya. Script sinkronisasi menangani rules, workflows, dan skills; `.kilo/commands/` tetap memerlukan sinkronisasi terpisah sesuai mekanisme resmi repository jika mekanisme tersebut tersedia.

## Prosedur wajib

1. Selesaikan perubahan pada sumber kanonik terlebih dahulu.
2. Pastikan workspace dan terminal benar-benar terhubung ke checkout repository `docs` yang sedang dikerjakan.
3. Dari root workspace yang mengintegrasikan repository docs, jalankan:

   ```bash
   bash docs/script/buat_clinerules.sh
   ```

   Jika terminal berada langsung di root repository `docs`, gunakan:

   ```bash
   bash script/buat_clinerules.sh
   ```

4. Periksa hasil script dan verifikasi setiap pasangan sumber-mirror yang terdampak, termasuk struktur direktori serta jumlah dan isi file.
5. Sinkronkan `.kilo/commands/` hanya melalui mekanisme resmi terpisah yang memang tersedia dan terdokumentasi. Jangan menganggap script di atas mengelola direktori tersebut.

## Jika terminal tidak tersedia

Berikan perintah yang tepat kepada pengguna untuk dijalankan pada terminal lokalnya. Jangan menyalin, membuat, atau mengedit mirror secara manual sebagai pengganti script.

## Jika script gagal atau tidak ditemukan

- Laporkan path script, perintah yang dicoba, dan pesan kegagalan yang tersedia.
- Jangan membuat ulang script, mengubah mekanisme sinkronisasi, atau menggunakan penyalinan manual tanpa permintaan eksplisit pengguna.
- Nyatakan sinkronisasi belum selesai dan jangan mengklaim pekerjaan instruksi telah lengkap.
- Lanjutkan hanya pada bagian yang tidak bergantung pada mirror; jelaskan bahwa penyelesaian keseluruhan masih tertahan.

## Larangan dan kriteria selesai

- Jangan mengedit file mirror secara langsung.
- Jangan mengganti prosedur script dengan `cp`, `rsync`, atau penyalinan manual.
- Jangan menganggap script berhasil hanya karena perintah telah dipanggil; periksa exit status dan hasilnya.
- Sinkronisasi hanya dinyatakan selesai setelah semua mirror yang relevan diverifikasi terhadap sumber kanonik.
