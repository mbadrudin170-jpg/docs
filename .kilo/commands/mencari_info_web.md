---
description: Wajib mencari informasi di web, membaca sumber dengan webfetch, lalu menyusun jawaban berbasis bukti.
---

# Mencari Informasi di Web

## Tujuan

Gunakan command ini ketika pengguna meminta informasi terbaru, dokumentasi, referensi, perbandingan, penyebab error, troubleshooting, atau solusi teknis.

**Aturan utama: jangan menjawab berdasarkan ingatan sebelum mencoba tool `websearch`. Setelah menemukan URL, baca sumbernya dengan `webfetch`.**

## Langkah wajib

### 1. Jalankan pencarian web terlebih dahulu

- Ambil topik dari argumen command. Jika argumen kosong, gunakan topik pada pesan pengguna terakhir yang relevan.
- Susun 2–4 query spesifik. Untuk error, sertakan pesan error persis; untuk teknologi, sertakan nama API/package dan versi jika diketahui.
- **Panggil tool bernama `websearch` sekarang.** Jangan hanya menulis rencana pencarian, jangan meminta pengguna mencari sendiri, dan jangan mengganti pencarian dengan jawaban dari pengetahuan model.
- Jika hasil pertama kurang relevan, ubah kata kunci dan lakukan pencarian tambahan.

### 2. Baca halaman hasil pencarian

- Pilih 2–5 URL paling relevan; utamakan dokumentasi resmi, changelog/release notes, repository resmi, issue/PR maintainer, dan standar resmi.
- **Panggil tool `webfetch` untuk setiap URL penting** dan baca isi halaman yang dikembalikan.
- Jangan menyimpulkan isi halaman hanya dari judul atau snippet `websearch`.
- Jika halaman gagal dibaca, laporkan kegagalannya. Jangan mengaku sudah membaca halaman tersebut.
- Bila sumber mengarah ke dokumentasi versi tertentu, issue, PR, atau perubahan penting, fetch URL lanjutannya.

### 3. Cocokkan dengan konteks proyek

Jika pertanyaan terkait repository:
- Periksa branch aktif; jika tidak ada branch `master`, gunakan `main`.
- Baca aturan proyek dan file yang relevan sebelum merekomendasikan perubahan.
- Periksa versi aktual dari manifest/lockfile, konfigurasi, log, dan implementasi terkait.
- Untuk submodule, gunakan SHA yang dipatok repository induk, bukan HEAD terbaru submodule.
- Cocokkan solusi web dengan versi dan platform yang benar-benar dipakai proyek.
- Jangan membaca atau mengirim `.env`, token, password, private key, atau data pribadi ke web.

Jika pertanyaan tidak terkait repository, jangan memaksakan pemeriksaan kode.

### 4. Troubleshooting

Untuk bug atau error:
1. Ringkas gejala dan perilaku yang diharapkan.
2. Cari pesan error persis melalui `websearch`.
3. Baca dokumentasi/API dan issue/PR relevan melalui `webfetch`.
4. Periksa versi, status issue, komentar maintainer, changelog, dan versi yang memperbaiki masalah jika ada.
5. Bandingkan bukti eksternal dengan kode, konfigurasi, permission, dan log proyek.
6. Pisahkan temuan menjadi **terkonfirmasi**, **sangat mungkin**, **hipotesis**, atau **belum diketahui**.
7. Berikan solusi yang cocok dengan versi proyek serta langkah untuk membuktikan bahwa solusi berhasil.

Jangan menyebut suatu masalah sebagai akar penyebab terkonfirmasi jika belum didukung bukti.

### 5. Pastikan informasi benar-benar terbaru

- Periksa tanggal publikasi/pembaruan, tanggal rilis/kejadian, versi, dan status berlaku.
- Untuk topik yang cepat berubah, cari rilis atau informasi terbaru dan bandingkan dengan dokumentasi versi proyek.
- Jangan menganggap halaman berlabel `latest` otomatis cocok dengan versi proyek.
- Jika tidak menemukan informasi terbaru, katakan secara terbuka; jangan mengarang tanggal atau perkembangan.

## Jika websearch/webfetch tidak berjalan

Jangan diam-diam melewati pencarian dan jangan memberikan jawaban seolah riset sudah dilakukan.

1. Pastikan tool `websearch` dan `webfetch` tersedia pada daftar tool/model aktif.
2. Jika tool meminta izin, berhenti dan minta pengguna menyetujui permintaan izin di Kilo Code. Jangan menganggap tool gagal hanya karena masih menunggu persetujuan.
3. Dokumentasi Kilo menyebut `websearch` tersedia otomatis untuk Kilo provider. Untuk provider lain, aktifkan Web Search melalui Settings → Web Tools → Web Search → Enable for All Providers, atau atur `"web_search": true` pada `kilo.jsonc` sesuai dokumentasi versi yang digunakan.
4. Jika tool tidak tersedia atau tetap gagal, tampilkan nama tool dan pesan error yang sebenarnya, lalu jelaskan pengaturan yang perlu diperiksa. Jangan mengganti `websearch` dengan `browser_open`; `browser_open` ditujukan untuk preview aplikasi lokal.
5. Jangan mengklaim telah mencari atau membaca web jika tool tidak berhasil dipanggil.

## Format jawaban

Mulai dengan jawaban inti, lalu jelaskan bukti dan implikasinya. Sertakan:
- Fakta yang ditemukan dan tanggal/versi jika relevan.
- Analisis atau penyebab beserta tingkat kepastiannya.
- Rekomendasi dan batasan/risikonya.
- Langkah verifikasi atau pengujian.
- Tautan langsung ke sumber yang benar-benar dibaca dengan `webfetch`.

Gunakan tautan dekat dengan klaim yang didukung. Bedakan dokumentasi resmi, issue komunitas, dan pendapat. Jika sumber bertentangan, jelaskan perbedaan versi/tanggal dan alasan memilih sumber tertentu.

## Batas tindakan

Command ini untuk riset dan rekomendasi. Jangan mengubah kode, dependency, konfigurasi, rules, skills, command, atau memori; jangan commit/push; jangan menjalankan build lokal atau memicu GitHub Actions. Lakukan perubahan hanya jika pengguna meminta secara terpisah.

## Referensi resmi Kilo

- Tool dan ketersediaan websearch/webfetch: https://kilo.ai/docs/automate/tools
- Workflow/slash command dan lokasi `.kilo/commands/`: https://kilo.ai/docs/customize/workflows

## Checklist

- [ ] Tool `websearch` benar-benar dipanggil.
- [ ] URL penting dibaca dengan `webfetch`.
- [ ] Sumber, versi, dan tanggal diperiksa.
- [ ] Temuan web dicocokkan dengan konteks proyek jika relevan.
- [ ] Fakta dipisahkan dari hipotesis.
- [ ] Tautan hanya diberikan untuk halaman yang benar-benar dibaca.
- [ ] Kegagalan/izin tool dilaporkan secara jujur.
