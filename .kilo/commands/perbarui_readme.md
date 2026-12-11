---
description: Perbarui README agar akurat, relevan, dan sesuai kondisi repository
agent: code
---

# Perbarui README

## Tujuan

Memeriksa dan memperbarui file README berdasarkan kondisi repository, perubahan kode, konfigurasi, dokumentasi, serta keputusan proyek yang benar-benar tersedia.

Command ini khusus untuk dokumentasi README. Jangan menggunakannya untuk menambahkan pengetahuan ke skill, mengubah indeks skill, atau memperbarui aturan AI.

## 1. Tentukan Repository dan README Target

Sebelum mengubah file:

1. Identifikasi root workspace dan repository aktif.
2. Periksa status Git dan branch aktif tanpa mengubah branch.
3. Baca instruksi repository yang berlaku, termasuk `AGENTS.md`, `MEMORI.md`, dan aturan di direktori `.agents/rules/` jika tersedia.
4. Tentukan README yang relevan dengan pekerjaan:
   - README root repository untuk gambaran dan panduan utama repository.
   - README direktori atau modul untuk dokumentasi direktori atau modul tersebut.
   - README proyek/subproyek untuk dokumentasi proyek yang sedang dikerjakan.
5. Jika pengguna menyebutkan path README secara eksplisit, prioritaskan file tersebut.
6. Jika target masih ambigu dan ada beberapa README yang sama-sama relevan, tanyakan satu klarifikasi sebelum mengubah file.

Jangan mengasumsikan semua repository memiliki struktur atau satu README yang sama.

## 2. Pahami Kondisi Aktual Repository

Baca README target secara keseluruhan, lalu periksa sumber kebenaran yang berkaitan dengan isinya, misalnya:

- Struktur direktori dan file yang benar-benar tersedia.
- Source code, entry point, modul, dan arsitektur yang relevan.
- Manifest dan konfigurasi proyek.
- Daftar dependensi serta versi yang digunakan.
- Skrip, command, dan workflow yang memang tersedia.
- Dokumentasi teknis dan instruksi proyek.
- Perubahan Git yang relevan dengan pembaruan README.

Gunakan pemeriksaan repository untuk memverifikasi informasi. Jangan menyimpulkan fitur hanya dari nama file, nama package, komentar, atau rencana yang belum diimplementasikan.

Jika README menjelaskan proyek tertentu, fokuskan pemeriksaan pada bagian repository yang diperlukan untuk memvalidasi penjelasan tersebut. Hindari membaca seluruh source code tanpa alasan.

## 3. Audit Isi README

Periksa setiap bagian README untuk menemukan:

- Informasi yang sudah usang atau tidak sesuai kondisi aktual.
- Path, nama file, command, konfigurasi, dan tautan yang salah.
- Fitur atau kemampuan yang diklaim tetapi belum tersedia.
- Fitur atau perubahan penting yang belum didokumentasikan.
- Petunjuk instalasi, konfigurasi, penggunaan, dan pengembangan yang tidak lagi berlaku.
- Bagian yang berulang, tidak jelas, atau tidak relevan.
- Ketidaksesuaian antara contoh dokumentasi dan implementasi.
- Informasi yang seharusnya dipindahkan ke dokumentasi khusus karena terlalu rinci untuk README.

Bedakan kondisi yang sudah diterapkan, sedang dikerjakan, direncanakan, dan belum diketahui. Jangan menyajikan rencana sebagai fitur yang sudah tersedia.

## 4. Verifikasi Informasi

Sebelum menulis:

1. Cocokkan klaim README dengan source code dan konfigurasi aktual.
2. Periksa nama direktori, file, command, dan script secara langsung.
3. Verifikasi versi dari manifest atau lockfile yang relevan.
4. Pastikan contoh perintah sesuai dengan script dan tool yang tersedia.
5. Pastikan tautan internal mengarah ke path yang benar.
6. Gunakan dokumentasi resmi untuk informasi eksternal yang tidak dapat dipastikan dari repository.
7. Tandai ketidakpastian; jangan mengarang informasi untuk melengkapi README.

Prioritaskan kondisi repository sebagai sumber kebenaran untuk detail implementasi proyek.

## 5. Perbarui README

Perbaiki README target secara langsung dan menyeluruh sesuai kebutuhan.

Panduan penulisan:

- Pertahankan tujuan dan identitas repository.
- Gunakan bahasa yang konsisten dengan README yang ada atau preferensi pengguna.
- Susun informasi agar pembaca dapat memahami proyek dan mulai menggunakannya.
- Dahulukan informasi yang paling dibutuhkan pembaca.
- Tulis instruksi secara konkret dan dapat dijalankan.
- Sertakan contoh hanya jika sudah diverifikasi.
- Gunakan heading, daftar, tabel, dan blok kode seperlunya.
- Hindari penjelasan yang berulang, klaim promosi, dan uraian yang tidak membantu pembaca.
- Pertahankan informasi valid yang masih relevan.
- Hapus atau koreksi informasi lama yang terbukti salah.
- Jangan memasukkan detail implementasi berlebihan yang lebih tepat berada di dokumentasi khusus.
- Jangan menambahkan badge, statistik, atau status yang tidak dapat diverifikasi.

Jangan mengganti seluruh README hanya demi mengubah gaya penulisan. Lakukan perubahan sekecil mungkin selama hasilnya sudah akurat dan jelas.

## 6. Batasan Perubahan

Command ini hanya bertujuan memperbarui dokumentasi README.

- Ubah README target saja, kecuali pengguna secara eksplisit meminta README lain.
- Jangan mengubah source code aplikasi.
- Jangan mengubah konfigurasi, manifest, workflow, atau script.
- Jangan mengubah `SKILL.md`, indeks skill, rules, command lain, atau prompt.
- Jangan membuat skill atau dokumentasi baru sebagai pengganti isi README.
- Jangan mengubah file hanya untuk menyesuaikan README; dokumentasikan kondisi aktual yang ada.
- Jangan menghapus informasi yang masih valid tanpa alasan.
- Jangan menimpa perubahan pengguna yang belum disimpan.
- Jangan melakukan commit, push, merge, rebase, atau perpindahan branch.
- Jangan menjalankan build atau workflow otomatis.

Jika pembaruan README membutuhkan perubahan pada file lain, jelaskan kebutuhan tersebut dan tunggu instruksi pengguna.

## 7. Verifikasi Setelah Perubahan

Setelah mengedit README:

1. Baca ulang seluruh README yang diperbarui.
2. Cocokkan kembali setiap path, nama file, command, versi, dan tautan yang disebutkan.
3. Pastikan instruksi penggunaan tidak bertentangan dengan konfigurasi aktual.
4. Pastikan klaim fitur sesuai implementasi.
5. Periksa format Markdown dan struktur heading.
6. Periksa diff untuk memastikan hanya README target yang berubah.
7. Pastikan perubahan lain yang sudah ada sebelumnya tetap terjaga.

Jangan menyatakan verifikasi berhasil jika pemeriksaan terkait belum dilakukan.

## Laporan Akhir

Sampaikan laporan singkat dengan bagian berikut:

**README target**
- Path README yang diperbarui.
- Repository dan branch yang digunakan.

**Hasil audit**
- Masalah atau informasi usang yang ditemukan.
- Sumber repository yang digunakan untuk verifikasi.

**Perubahan**
- Bagian yang ditambahkan, dikoreksi, dipindahkan, atau dihapus.
- Alasan perubahan utama.

**Verifikasi**
- Hasil pemeriksaan path, command, tautan, dan klaim.
- Ringkasan file yang berubah.

**Status**
- Berhasil: README telah diperbarui dan diverifikasi.
- Sebagian: README diperbarui, tetapi ada informasi yang belum dapat diverifikasi.
- Tidak ada perubahan: README sudah sesuai atau informasi belum cukup untuk memperbaruinya.
