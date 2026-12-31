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
3. Baca target utuh. Baca sumber terkait bila diperlukan.
4. Muat skill `pemadatan-informasi` dan ikuti seluruh ketentuannya.
5. Pahami tujuan, pembaca, fungsi bagian, dan tingkat rincian.
6. Petakkan maksud, fakta, syarat, batasan, larangan, pengecualian, urutan, contoh, istilah, path, perintah, tautan, kriteria verifikasi.
7. Identifikasi pengulangan dan kalimat bertele-tele. Padatkan tanpa mengubah cakupan, ketegasan, atau hubungan antar-informasi.
8. Pertahankan struktur yang berguna. Gabungkan butir hanya jika maksud dan kondisi sama.
9. Cek konflik hanya pada `docs/AGENTS.md`, `.agents/rules/`, `.agents/skills/`, `.kilo2/commands/`. Catat daftar konflik; laporkan setelah selesai.
10. Bandingkan hasil dengan sumber. Pastikan tidak ada informasi penting hilang dan tidak ada aturan/asumsi/fakta/keputusan baru.
11. Jika ada ambiguitas yang dapat mengubah makna, hentikan dan diskusikan dengan pengguna.
12. Setelah diizinkan, baca ulang hasil dan periksa diff. Laporkan bagian yang dipadatkan, hal yang dipertahankan, dan verifikasi.
13. tetap pertahankan keterbacaan dan tidak membuat pembaca bingung, ambigu dan tidak sesuai dengan apa yang akan di harapkan pengguna.
14. cek konflik jika ada yang konflik antar file atau dalam satu file terdapat aturan yang konflik tandai dan di akhir pekerjaan beritahu pengguna untuk keputusan nya bagaimana.
15. untuk skill dan commands perbaiki juga bagian description agar sesuai dengan isi nya,
16. cek juga konflik antar file, jika anada sedang mengerjakan pemadataan pada suatu file cek juga apakah ada yang konflik salah satu aturan  dengan file file lain, misal nya di file command, kill atau aturan yang ada.
## Batasan

- Jangan mengubah substansi demi mempersingkat.
- Jangan menghapus syarat, pengecualian, larangan, peringatan, langkah verifikasi.
- Jangan menghapus contoh, tabel, referensi, path, atau perintah yang masih dibutuhkan.
- Jangan mengubah tingkat ketegasan instruksi.
- Jangan memperluas ruang lingkup ke file/bagian lain yang tidak diminta.
- Jangan mengklaim penghematan token tanpa pengukuran.
- Jangan commit, push, atau tindakan eksternal tanpa izin eksplisit.
