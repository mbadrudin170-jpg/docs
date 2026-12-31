---
description: Padatkan teks atau dokumentasi dengan menjaga seluruh informasi penting
agent: code
---

# Padatkan Informasi

## Tujuan

Memadatkan teks agar lebih ringkas dan mudah dipahami tanpa mengubah maksud atau menghilangkan informasi penting.

## Langkah kerja

1. Baca `AGENTS.md` dan patuhi semua perintah untuk sesi ini dan wajib baca skill yang relevan.
2. Tanyakan file target kepada pengguna; jangan memadatkan tanpa pilihan.
3. Baca target utuh. Baca sumber terkait bila perlu.
4. Muat skill `pemadatan-informasi` dan ikuti seluruh ketentuannya.
5. Pahami tujuan, pembaca, fungsi bagian, dan tingkat rincian; petakkan maksud, fakta, syarat, batasan, larangan, pengecualian, urutan, contoh, istilah, path, perintah, tautan, kriteria verifikasi.
6. Identifikasi pengulangan dan kalimat bertele-tele. Padatkan tanpa mengubah cakupan, ketegasan, atau hubungan antar-informasi. Pertahankan struktur yang berguna; gabungkan butir hanya jika maksud dan kondisi sama.
7. Cek konflik pada `docs/AGENTS.md`, `.agents/rules/`, `.agents/skills/`, `.kilo2/commands/` (antara file atau dalam satu file). Catat daftar konflik, tandai aturan yang konflik, dan berikan keputusan kepada pengguna setelah selesai.
8. Bandingkan hasil dengan sumber. Pastikan tidak ada informasi penting hilang dan tidak ada aturan/asumsi/fakta/keputusan baru. Jika ada ambiguitas yang dapat mengubah makna, hentikan dan diskusikan dengan pengguna.
9. Setelah diizinkan, baca ulang hasil dan periksa diff. Laporkan bagian yang dipadatkan, yang dipertahankan, dan verifikasi. Pertahankan keterbacaan; hindari kebingungan, ambigu, dan ketidakcocokan dengan ekspektasi pengguna.
10. Untuk skill dan commands, perbaiki bagian description agar sesuai dengan isi. Jika command, baca skill mengenai pembuatan command agar sesuai dengan aturan yang berlaku; begitu pula dengan file skill dan aturan.
11. sekalian susun agar isifile nya itu mudah di rawat dan di baca.
12. jika user memilih folder maka semua file di folder itu yang harus di padatkan.
13. sekalian perbarui bagian `description` nya juga untuk file file target tersebut.

## Batasan

- Jangan mengubah substansi demi mempersingkat.q
- Jangan menghapus syarat, pengecualian, larangan, peringatan, langkah verifikasi.
- Jangan menghapus contoh, tabel, referensi, path, atau perintah yang masih dibutuhkan.
- Jangan mengubah tingkat ketegasan instruksi.
- Jangan memperluas ruang lingkup ke file/bagian lain yang tidak diminta.
- Jangan mengklaim penghematan token tanpa pengukuran.
- Jangan commit, push, atau tindakan eksternal tanpa izin eksplisit.
