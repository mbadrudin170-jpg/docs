---
description: Padatkan teks atau dokumentasi dengan menjaga seluruh informasi penting
agent: code
---

# Padatkan Informasi

## Tujuan

Memadatkan teks yang diminta pengguna agar lebih ringkas dan mudah dipahami tanpa mengubah maksud atau menghilangkan informasi penting.

## Langkah kerja
jika belum pernah baca file AGENTS.md baca terlebih dahulu file itu dan kerjakan dulu semua perintah di file AGENTS.md dan jangan lupa patuhi semua aturan yang ada di file itu untuk sesi ini.
1. Tanyakan kepada pengguna file mana yang akan dipadatkan (semua command, semua skill, semua aturan, semua command/skill/aturan, atau hanya satu file). Jika pengguna memilih satu file, minta path file-nya. Jangan padatkan file tanpa pilihan pengguna.
2. Baca target secara utuh. Jika pemadatan bergantung pada aturan, keputusan, referensi, atau file lain, baca sumber terkait sebelum mengubah teks.
3. Muat skill `pemadatan-informasi` dan ikuti seluruh ketentuannya.
4. Pahami tujuan teks, pembaca, fungsi setiap bagian, dan tingkat rincian yang dibutuhkan. Gunakan batas kata/karakter/token jika pengguna menyebutkannya; jika tidak, jangan membuat target angka sendiri.
5. Petakan maksud, fakta, syarat, batasan, larangan, pengecualian, urutan, contoh, istilah, path, perintah, tautan, dan kriteria verifikasi yang harus dipertahankan.
6. Identifikasi pengulangan dan kalimat bertele-tele. Padatkan hanya bagian yang dapat diringkas tanpa mengubah cakupan, ketegasan, atau hubungan antar-informasi.
7. Pertahankan struktur yang membantu penggunaan. Gabungkan butir hanya jika benar-benar memiliki maksud dan kondisi yang sama.
8. Selama pemadatan, cek konflik hanya pada file `docs/AGENTS.md`, `.agents/rules/`, `.agents/skills/`, dan `.kilo2/commands/`. Jangan cek file lain. Jika ditemukan konflik, skip file tersebut dan lanjut ke file lain; catat daftar konflik. Setelah semua file selesai, laporkan file yang dikonflik beserta alasannya dan saran perbaikannya.
9. Bandingkan versi hasil dengan sumber. Pastikan tidak ada informasi penting yang hilang dan tidak ada aturan, asumsi, fakta, atau keputusan baru yang ditambahkan.
10. Jika target memiliki ambiguitas yang dapat mengubah makna, hentikan bagian tersebut dan diskusikan dengan pengguna, bukan menebak.
11. Setelah perubahan diizinkan, baca ulang file hasil dan periksa diff. Laporkan bagian yang dipadatkan, hal penting yang dipertahankan, serta verifikasi yang dilakukan.

## Batasan

- Jangan mengubah substansi hanya demi mempersingkat teks.
- Jangan menghapus syarat, pengecualian, larangan, peringatan, atau langkah verifikasi.
- Jangan menghapus contoh, tabel, referensi, path, atau perintah yang masih dibutuhkan.
- Jangan mengubah tingkat ketegasan instruksi.
- Jangan memperluas ruang lingkup ke file atau bagian lain yang tidak diminta.
- Jangan mengklaim penghematan token tanpa pengukuran.
- Jangan melakukan commit, push, atau tindakan eksternal kecuali diminta secara eksplisit.
