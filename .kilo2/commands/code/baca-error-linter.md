---
description: Membaca dan menganalisis error dari workflow GitHub Actions khusus linter.
---

# Baca Error Workflow Linter

Baca dan analisis error dari workflow GitHub Actions yang menjalankan linter atau pemeriksaan statis. Command ini hanya untuk diagnosis; jangan mengubah kode.

## 1. Tentukan target

1. Identifikasi repository aktif dari workspace dan remote Git, bukan dari asumsi nama repository.
2. Gunakan branch aktif untuk memahami konteks lokal. Untuk repository tanpa branch `master`, gunakan `main sebagai branch utama.
3. Temukan workflow yang menjalankan pemeriksaan linter di `.github/workflows/`.
4. Jika pengguna memberikan URL run, nomor run, atau commit SHA, prioritaskan target tersebut.
5. Jika target tidak diberikan, cari workflow run linter terbaru yang gagal. Jangan mengambil run yang tidak relevan.

## 2. Ambil log CI

Gunakan integrasi GitHub atau GitHub CLI yang tersedia pada sesi:

1. Ambil metadata workflow run: nama workflow, run ID, branch, commit SHA, waktu, dan status.
2. Ambil daftar seluruh job beserta statusnya.
3. Untuk setiap job gagal, baca log lengkap dan identifikasi langkah pertama yang gagal serta diagnostic aslinya.
4. Periksa apakah langkah berikutnya dilewati akibat kegagalan sebelumnya.
5. Bedakan error, warning, pembatalan, dan kegagalan infrastruktur.
6. Jika log atau akses GitHub tidak tersedia, sebutkan keterbatasannya. Jangan mengarang hasil.

Jangan menyimpulkan penyebab hanya dari status merah atau ringkasan job. Gunakan pesan log yang sebenarnya.

## 3. Cocokkan dengan source code yang benar

1. Checkout atau baca file pada commit SHA yang tercatat dalam workflow run. Jangan langsung memakai HEAD terbaru karena baris kode mungkin sudah berubah.
2. Catat setiap diagnostic: tool, job, langkah, file, nomor baris, rule ID, severity, dan pesan asli.
3. Baca konteks kode di sekitar baris tersebut.
4. Telusuri import, tipe, fungsi, pemanggil, konfigurasi, serta dependency yang relevan sampai penyebabnya dapat dijelaskan.
5. Periksa versi tool dan konfigurasi linter yang digunakan oleh run tersebut.
6. Gunakan dokumentasi resmi bila penjelasan bergantung pada aturan atau API tertentu.
7. Jika source code pada commit run tidak dapat diakses, jangan gunakan kode branch terbaru sebagai bukti pengganti. Laporkan keterbatasan itu.

## 4. Kategorikan hasil

Kelompokkan diagnostic berdasarkan pemeriksa yang benar-benar dijalankan:

- ESLint: pelanggaran aturan JavaScript/TypeScript/TSX.
- TypeScript: kesalahan pemeriksaan tipe.
- Detekt: diagnostic kualitas kode Kotlin.
- ktlint: format dan konvensi Kotlin.
- Android Lint: diagnostic Android.
- CI/workflow: kegagalan konfigurasi, instalasi dependency, cache, runner, atau infrastruktur.

Untuk setiap job, jelaskan apakah pemeriksaan selesai, gagal, atau tidak sempat dijalankan. Jangan menganggap pemeriksaan yang dilewati sebagai lulus.

## 5. Format laporan

### Informasi Run

- Repository dan workflow:
- Run ID dan URL:
- Branch:
- Commit SHA:
- Status keseluruhan:

### Ringkasan Job

Tampilkan setiap job, status, langkah gagal, dan pemeriksaan yang dilewati.

### Detail Diagnostic

Untuk setiap diagnostic, tuliskan:

- Tool dan rule ID:
- File dan nomor baris:
- Pesan asli dari log:
- Potongan kode terkait:
- Akar masalah berdasarkan source pada commit run:
- Dampak teknis:
- Rekomendasi perbaikan:

Kelompokkan diagnostic yang memiliki akar masalah sama, tetapi tetap catat seluruh lokasi yang dilaporkan.

### Kesimpulan dan Prioritas

Urutkan penyebab berdasarkan dampak dan ketergantungan. Bedakan masalah kode dari masalah workflow atau infrastruktur.

## 6. Batasan tindakan

- Mode baca dan analisis saja.
- Jangan mengedit source code, konfigurasi linter, atau workflow.
- Jangan menjalankan perbaikan otomatis.
- Jangan membuat commit, push, atau memicu workflow.
- Jangan menonaktifkan rule, menurunkan severity, menambah ignore, atau menambahkan suppression.
- Jangan mengklaim TypeScript, ktlint, atau Android Lint lulus jika langkahnya tidak dijalankan.
- Jangan mengklaim hasil pemeriksaan ulang jika tidak ada run baru yang membuktikannya.
- Setelah laporan selesai, tunggu instruksi pengguna sebelum melakukan perubahan.
