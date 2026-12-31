---
description: Padatkan teks atau dokumentasi dengan menjaga seluruh informasi penting
agent: code
---

# Padatkan Informasi

## Tujuan

Memadatkan teks agar lebih ringkas dan mudah dipahami tanpa mengubah maksud atau menghilangkan informasi penting.

## Langkah kerja

1. Baca `AGENTS.md` dan patuhi semua perintah untuk sesi ini.
2. Tanyakan file target kepada pengguna; jangan memadatkan tanpa pilihan.
3. Baca target utuh. Baca sumber terkait bila perlu.
4. Muat skill `pemadatan-informasi` dan ikuti seluruh ketentuannya.
5. Pahami tujuan, pembaca, fungsi bagian, dan tingkat rincian.
6. Petakkan maksud, fakta, syarat, batasan, larangan, pengecualian, urutan, contoh, istilah, path, perintah, tautan, kriteria verifikasi.
7. Identifikasi pengulangan dan kalimat bertele-tele. Padatkan tanpa mengubah cakupan, ketegasan, atau hubungan antar-informasi.
8. Pertahankan struktur yang berguna. Gabungkan butir hanya jika maksud dan kondisi sama.
9. Cek konflik pada `docs/AGENTS.md`, `.agents/rules/`, `.agents/skills/`, `.kilo2/commands/` (antara file atau dalam satu file). Catat daftar konflik, tandai aturan yang konflik, dan berikan keputusan kepada pengguna setelah selesai.
10. Bandingkan hasil dengan sumber. Pastikan tidak ada informasi penting hilang dan tidak ada aturan/asumsi/fakta/keputusan baru.
11. Jika ada ambiguitas yang dapat mengubah makna, hentikan dan diskusikan dengan pengguna.
12. Setelah diizinkan, baca ulang hasil dan periksa diff. Laporkan bagian yang dipadatkan, yang dipertahankan, dan verifikasi.
13. Pertahankan keterbacaan; hindari kebingungan, ambigu, dan ketidakcocokan dengan ekspektasi pengguna.
14. Untuk skill dan commands, perbaiki bagian description agar sesuai dengan isi.

## Batasan

- Jangan mengubah substansi demi mempersingkat.
- Jangan menghapus syarat, pengecualian, larangan, peringatan, langkah verifikasi.
- Jangan menghapus contoh, tabel, referensi, path, atau perintah yang masih dibutuhkan.
- Jangan mengubah tingkat ketegasan instruksi.
- Jangan memperluas ruang lingkup ke file/bagian lain yang tidak diminta.
- Jangan mengklaim penghematan token tanpa pengukuran.
- Jangan commit, push, atau tindakan eksternal tanpa izin eksplisit.
