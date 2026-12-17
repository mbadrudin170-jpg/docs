---
name: struktur-pohon
description: Gunakan saat membuat, menampilkan, atau memperbarui dokumentasi struktur folder berbentuk pohon, terutama untuk navigasi repository referensi dengan tautan relatif yang dapat dibuka dan keterangan ringkas. Skill ini mencakup pemilihan root, kedalaman, folder yang dikecualikan, serta pembuatan output HTML preformatted dari Python. Muat saat pengguna meminta pohon folder atau dokumentasi navigasi direktori. Skill ini tidak digunakan untuk mengubah kode aplikasi.
---

# Struktur Pohon

## Tujuan dan format

Membuat dokumentasi pohon folder yang mudah dinavigasi. Gunakan HTML pre agar tautan anchor dapat diklik; Markdown code fence tidak membuat tautan aktif. Tampilkan folder saja secara default, maksimal tiga tingkat kecuali pengguna meminta lain. Tambahkan file hanya bila diminta. Keterangan singkat ditempatkan sejajar di samping folder.

## Langkah

1. Tentukan root folder dan lokasi file Markdown yang akan menampung pohon.
2. Tentukan prefix path relatif yang benar untuk tautan.
3. Siapkan komentar/keterangan untuk folder yang memang perlu dijelaskan.
4. Hasilkan pohon dengan skrip Python atau alat yang tersedia; urutkan nama, tampilkan konektor ├──/└──, dan escape nama HTML.
5. Kecualikan folder noise seperti node_modules, .git, dan .bundle.
6. Periksa kedalaman, tautan relatif, keterangan, dan hasil HTML sebelum menyimpan.
7. Jika file diminta, sertakan file dengan tampilan berbeda dan tanpa tautan folder yang keliru.

## Pemicu

Gunakan saat pengguna meminta struktur/pohon folder, dokumentasi navigasi, atau tautan ke direktori referensi.

## Jangan dilakukan

Jangan mengubah source code aplikasi; keluaran skill ini adalah dokumentasi. Jangan memasukkan node_modules, .git, atau .bundle kecuali diminta. Jangan membuat tautan relatif tanpa memastikan basisnya.

## Aturan wajib

- Gunakan Bahasa Indonesia.
- Pastikan tautan relatif dihitung dari file Markdown yang benar.
- Jaga kedalaman maksimal tiga level kecuali ada kebutuhan.
- Verifikasi hasil sebelum menyatakan selesai.
