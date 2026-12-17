---
name: panduan-pembuatan-aturan
description: Gunakan saat membuat, memperbarui, meninjau, atau menata aturan AI agent di AGENTS.md atau folder rules.
---

# Panduan Pembuatan Aturan

## Tujuan dan klasifikasi

Aturan harus jelas, dapat dijalankan, diverifikasi, tidak bertentangan, dan ditempatkan pada cakupan paling sempit yang tepat. Aturan wajib dibaca setiap pekerjaan dalam cakupannya; prosedur topik tertentu menjadi skill, penjelasan menjadi dokumentasi, dan konteks/keputusan proyek menjadi MEMORI.md.

Cakupan:
- **Global:** berlaku lintas repository/teknologi.
- **Teknologi:** berlaku pada bahasa, framework, SDK, platform, atau tooling tertentu.
- **Proyek:** bergantung pada struktur, arsitektur, dependency, versi, atau workflow satu repository.

Jangan menggeneralisasi aturan proyek tanpa syarat penerapan yang terbukti. Uji: apakah agent wajib mengetahui perintah ini setiap saat, bahkan sebelum topiknya muncul? Jika tidak, jangan jadikan rule.

## Prinsip penulisan

1. Satu kewajiban utama per aturan; gabungkan hanya urutan yang saling bergantung.
2. Gunakan kata kerja operasional dan kriteria yang dapat diperiksa.
3. Jelaskan pemicu/objek, tindakan, hasil yang diharapkan, dan apa yang dilaporkan jika gagal.
4. Gunakan kata absolut hanya untuk ketentuan keras dengan cakupan jelas; sertakan pengecualian sah bila perlu.
5. Cari aturan lama sebelum menambah; perbarui aturan yang sama dan hindari duplikasi.
6. Jangan mengarang struktur, kemampuan tool, kondisi, atau workflow.
7. Jangan bertentangan dengan instruksi pengguna, keselamatan, atau aturan prioritas lebih tinggi.

## Struktur

Gunakan bagian yang diperlukan saja: judul, tujuan, cakupan, aturan, pengecualian, dan verifikasi. Jangan menambah heading hanya untuk memenuhi template.

## Konflik dan verifikasi

Periksa aturan induk dan aturan lebih spesifik. Jangan menyalin aturan global ke file proyek kecuali perlu memperjelas penerapan. Jika konflik setingkat tidak dapat diselesaikan berdasarkan cakupan, laporkan dan usulkan perubahan minimal; jangan memilih diam-diam. Jangan menghapus aturan mirip sebelum memastikan cakupan dan alasannya sama. Setiap rule harus punya verifikasi yang mungkin dilakukan dan tidak mewajibkan command/tool yang tidak tersedia atau dilarang. Jika verifikasi gagal, laporkan keterbatasan tanpa klaim berhasil.

## Alur pembuatan/pembaruan

1. Pahami perilaku yang ingin dijaga atau dicegah.
2. Baca README, AGENTS.md, aturan, konfigurasi, dan struktur repository.
3. Cari aturan yang ada, duplikasi, konflik, dan pemilik topik.
4. Terapkan uji wajib-dibaca; topik kondisional sebaiknya skill/dokumentasi/memori.
5. Tetapkan cakupan dan lokasi yang benar-benar dibaca agent.
6. Tulis tindakan, pemicu, batasan, pengecualian, hasil, dan verifikasi secara jelas.
7. Tetapkan satu pemilik untuk setiap kewajiban; file lain cukup merujuk.
8. Perbarui secara minimal; pertahankan konten lama yang masih benar.
9. Perbarui referensi dan registrasi Kilo.
10. Rule baru wajib didaftarkan pada AGENTS.md root repository; jangan menjadikan file baru sebagai pengganti.
11. Sinkronkan semua mirror: .agents/rules/ ke .clinerules/rules/ (termasuk indeks); .kilo2/commands/ ke .kilo/commands/ dan .clinerules/workflows/; .agents/skills/ ke .cline/skills/. .cline hanya untuk mirror skill. Jika terminal repository tersedia, jalankan docs/script/buat_clinerules.sh untuk rules/workflows/skills, lalu sinkronkan .kilo/commands/ terpisah. Jika tidak tersedia, salin manual seluruh file sumber yang berubah ke tujuan yang sesuai. Verifikasi setiap pasangan.
12. Baca ulang hasil, periksa format, cakupan, konflik, duplikasi, dan bukti sinkronisasi.
13. Laporkan file, cakupan, alasan, hasil verifikasi, dan hambatan.

## Penempatan dan pembaruan

Untuk rule baru, baca AGENTS.md, tambahkan pada bagian yang tepat, dan pastikan tercantum sekali tanpa konflik. Untuk rule lama, baca file target dan aturan terkait secara penuh; ubah hanya yang perlu, hapus hanya bila usang/duplikat/digantikan, serta perbarui referensi bila path/nama berubah. Jangan mengubah source code, konfigurasi, skill, atau memori di luar permintaan.

## Pemicu

Gunakan saat membuat/memperbarui/meninjau aturan di AGENTS.md atau .agents/rules/, menentukan apakah instruksi sebaiknya rule atau skill, memilih cakupan, memeriksa konflik/duplikasi, atau memindahkan materi antara rules, skills, dokumentasi, dan memori.

## Jangan dilakukan

Jangan mengubah rules tanpa memahami pemuatannya; menganggap semua proyek memiliki struktur sama; menyamakan .agents/ dengan .agents.md; membuat aturan global untuk kebutuhan satu proyek; menambah aturan tanpa bukti; menaruh tutorial panjang dalam rules; menghapus konflik tanpa audit; mengubah file di luar cakupan; atau commit/push tanpa permintaan.

## Aturan wajib

- Gunakan Bahasa Indonesia.
- Baca instruksi agent dan aturan terkait sebelum mengubah rules.
- Tentukan root repository, cakupan, dan lokasi.
- Setiap rule punya tujuan, pemicu/kondisi, tindakan, dan verifikasi.
- Pertahankan isi lama yang masih valid; ubah seminimal mungkin.
- Sinkronkan referensi, indeks, dan seluruh mirror yang berlaku.
- Jangan mengklaim verifikasi yang tidak dilakukan.
- Jangan commit/push tanpa instruksi eksplisit.
