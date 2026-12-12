---
description: Tinjau dan hapus riwayat eksekusi GitHub Actions pada repository aktif secara terkontrol.
agent: code
---

# Bersihkan Riwayat Workflow

Bersihkan riwayat eksekusi (run) GitHub Actions pada repository aktif. Satu run adalah satu kali workflow dijalankan.

Argumen opsional: `$ARGUMENTS`.

## Bentuk pemanggilan

- `/bersihkan-riwayat-workflow` — tampilkan ringkasan 100 run terbaru dan minta pengguna menentukan cakupan.
- `/bersihkan-riwayat-workflow gagal` — pilih run selesai yang gagal, dibatalkan, timeout, atau mengalami kegagalan saat startup.
- `/bersihkan-riwayat-workflow semua` — tinjau seluruh run yang selesai dari semua halaman riwayat.
- `/bersihkan-riwayat-workflow workflow=android-debug.yml` — batasi ke nama atau file workflow yang disebut.
- `/bersihkan-riwayat-workflow sebelum=2026-01-01` — batasi run yang dibuat sebelum tanggal tersebut.
- Filter dapat digabung, misalnya `gagal workflow=android-debug.yml sebelum=2026-01-01`.

Argumen hanya menentukan daftar kandidat. Argumen `semua` atau `gagal` bukan persetujuan untuk menghapus.

## Batas keamanan

1. Hanya kelola run pada repository aktif, kecuali pengguna menyebut repository lain secara eksplisit.
2. Jangan mengubah file workflow, konfigurasi GitHub Actions, branch, commit, release, cache, atau repository lain.
3. Jangan memulai, mengulang, membatalkan, atau memicu workflow. Command ini hanya mengelola riwayat run yang sudah ada.
4. Jangan menghapus run dengan status selain `completed`, termasuk `queued`, `waiting`, `pending`, `requested`, dan `in_progress`, meskipun run tersebut sudah lama.
5. Jangan menghapus apa pun sebelum menampilkan kandidat dan memperoleh persetujuan eksplisit untuk repository serta daftar ID yang tepat.
6. Jangan menafsirkan pemanggilan command, argumen `semua`, atau persetujuan untuk tugas lain sebagai izin penghapusan.
7. Jangan mencetak token, secret, atau kredensial. Gunakan autentikasi tersimpan GitHub CLI; jangan meminta pengguna menempelkan token ke percakapan atau terminal.
8. Jika repository, autentikasi, izin, atau status run tidak dapat diverifikasi, berhenti tanpa menghapus.

## Prosedur

### 1. Pastikan repository target

1. Periksa root repository dengan `git rev-parse --show-toplevel`.
2. Periksa remote dengan `git remote get-url origin`.
3. Verifikasi identitas repository melalui `gh repo view --json nameWithOwner,url`.
4. Pastikan identitas dari GitHub cocok dengan remote repository aktif. Jangan menebak owner atau nama repository dari nama folder.
5. Jika pengguna menyebut repository lain, gunakan repository tersebut hanya setelah identitas dan aksesnya terverifikasi.
6. Jika direktori bukan repository Git, remote tidak tersedia, atau target tidak jelas, minta pengguna menentukan repository. Jangan memilih repository berdasarkan riwayat sesi.

### 2. Pastikan GitHub CLI siap

1. Periksa `gh --version`.
2. Periksa autentikasi dengan `gh auth status`.
3. Jika GitHub CLI tidak tersedia atau belum terautentikasi, berhenti dan laporkan hambatannya. Jangan memasang tool, mengubah konfigurasi autentikasi, atau meminta token secara otomatis.
4. Pastikan akun memiliki akses baca untuk melihat run. Penghapusan memerlukan akses tulis repository dan izin GitHub Actions yang sesuai.

### 3. Ambil daftar run

1. Tanpa argumen, ambil maksimal 100 run terbaru untuk ringkasan awal:

   `gh api "repos/OWNER/REPO/actions/runs?per_page=100" --jq '.workflow_runs[] | {id, name, display_title, status, conclusion, created_at, head_branch, event, html_url}'`

2. Jika pengguna menentukan `semua`, `gagal`, filter tanggal, atau cakupan yang membutuhkan riwayat penuh, gunakan endpoint daftar run dengan pagination:

   `gh api --paginate --jq '.workflow_runs[] | {id, name, display_title, status, conclusion, created_at, head_branch, event, html_url}' "repos/OWNER/REPO/actions/runs?per_page=100"`

3. Ganti `OWNER/REPO` dengan identitas yang sudah diverifikasi. Jangan menulis token ke argumen perintah.
4. Terapkan filter argumen setelah data diambil:
   - `gagal`: hanya run berstatus `completed` dengan kesimpulan `failure`, `cancelled`, `timed_out`, atau `startup_failure`.
   - `workflow=...`: cocokkan nama workflow atau nama file workflow. Jika ada beberapa kecocokan yang ambigu, tampilkan dan minta pengguna memilih.
   - `sebelum=YYYY-MM-DD`: pilih run dengan waktu pembuatan sebelum tanggal tersebut. Validasi format tanggal dan zona waktunya; jangan mengubah tanggal secara diam-diam.
   - `semua`: semua run berstatus `completed` yang ditemukan dari seluruh halaman.
   - Jika argumen tidak cocok dengan format yang didukung, jelaskan dan jangan menebak filter.
5. Jika API pagination gagal atau hasil terpotong, tampilkan batas cakupan yang berhasil diambil. Jangan menyebutnya seluruh riwayat.

### 4. Susun daftar kandidat

1. Hanya masukkan run dengan status `completed` sebagai kandidat penghapusan.
2. Jangan masukkan run yang statusnya tidak diketahui atau berubah ketika diperiksa ulang.
3. Tampilkan tabel berisi:

   | ID | Workflow | Judul run | Status | Kesimpulan | Dibuat | Branch | Tautan |
   |---:|---|---|---|---|---|---|---|

4. Tampilkan repository target, filter yang diterapkan, jumlah kandidat, jumlah run yang dilewati, serta alasan run dilewati.
5. Jika tidak ada kandidat, berhenti. Jangan memanggil endpoint penghapusan.
6. Jika kandidat lebih dari 50, pecah menjadi kelompok maksimal 50 run. Setiap kelompok harus mendapat persetujuan terpisah.

### 5. Minta persetujuan sebelum menghapus

Tampilkan ringkasan yang menyebutkan secara eksplisit:

- Identitas repository `OWNER/REPO`.
- Jumlah run yang akan dihapus pada kelompok saat ini.
- Semua ID run yang akan dihapus.
- Filter yang digunakan.
- Peringatan bahwa tindakan ini menghapus riwayat run dan tidak dapat dibatalkan melalui command ini.

Lalu minta pengguna mengetik konfirmasi persis `HAPUS <jumlah> RUN` untuk kelompok tersebut. Contoh: `HAPUS 12 RUN`.

Jika pengguna menjawab selain konfirmasi persis tersebut, membatalkan, mengganti filter, atau tidak memberi persetujuan, jangan menghapus. Jika cakupan berubah, ambil ulang daftar run dan minta persetujuan baru.

### 6. Hapus hanya ID yang disetujui

Setelah konfirmasi yang tepat diterima:

1. Periksa ulang setiap ID melalui endpoint detail run:

   `gh api "repos/OWNER/REPO/actions/runs/RUN_ID" --jq '{id, status, conclusion, created_at, html_url}'`

2. Pastikan ID masih berada pada repository target, statusnya tetap `completed`, dan ID tersebut termasuk daftar yang disetujui.
3. Jika satu run tidak lagi memenuhi syarat, lewati run tersebut dan catat alasannya.
4. Hapus satu per satu hanya menggunakan ID yang sudah disetujui:

   `gh api --include --method DELETE "repos/OWNER/REPO/actions/runs/RUN_ID"`

5. Periksa kode keluar setiap pemanggilan. Respons HTTP `204` berarti penghapusan run berhasil. Jika satu penghapusan gagal, hentikan batch; jangan melanjutkan secara membabi buta.
6. Jangan menggunakan perintah yang menghapus seluruh repository, semua artefak, cache, atau seluruh workflow.
7. Jangan menggunakan `gh workflow run`, API `workflow_dispatch`, atau perintah rerun dalam proses pembersihan.

### 7. Verifikasi dan laporkan

1. Periksa ulang setiap ID yang berhasil dihapus. Respons `404` saat mengambil detail run dapat menjadi bukti run sudah tidak tersedia; bedakan dari error autentikasi, rate limit, dan gangguan jaringan.
2. Laporkan jumlah berhasil, gagal, dilewati, dan belum terverifikasi.
3. Cantumkan ID serta tautan run yang gagal atau belum dapat diverifikasi.
4. Jika masih ada kelompok berikutnya, tampilkan kelompok berikut dan minta persetujuan baru sebelum melanjutkan.
5. Jangan mengklaim seluruh riwayat bersih jika hanya sebagian halaman atau sebagian kelompok yang diproses.

## Penanganan kegagalan

- **Repository tidak cocok:** hentikan proses dan laporkan identitas remote serta identitas GitHub yang berbeda tanpa mengubah target.
- **Akun tidak terautentikasi:** berhenti; jangan meminta token rahasia.
- **Izin tidak cukup:** berhenti; jelaskan bahwa penghapusan memerlukan akses tulis repository dan izin Actions yang sesuai.
- **Run aktif atau status tidak jelas:** lewati; jangan membatalkan run untuk membuatnya dapat dihapus.
- **Rate limit, API error, atau jaringan gagal:** hentikan batch dan laporkan ID yang sudah berhasil serta yang belum diproses.
- **Run tidak ditemukan saat verifikasi:** periksa apakah respons benar-benar `404`; jangan menyamakan semua kegagalan permintaan dengan run yang sudah terhapus.

## Verifikasi akhir

Sebelum menyelesaikan command, pastikan:

- [ ] Repository target sudah diverifikasi.
- [ ] Daftar run dan filter berasal dari GitHub, bukan tebakan.
- [ ] Run yang tidak berstatus `completed` tidak dihapus.
- [ ] Daftar ID dan jumlah yang akan dihapus sudah ditampilkan.
- [ ] Persetujuan eksplisit cocok dengan repository dan jumlah run yang tepat.
- [ ] Setiap ID diperiksa ulang sebelum dihapus.
- [ ] Hasil setiap penghapusan dicatat dan diverifikasi.
- [ ] Tidak ada workflow yang dipicu, diulang, atau dibatalkan.
- [ ] Tidak ada file workflow, branch, commit, atau konfigurasi repository yang diubah.

## Referensi resmi

- GitHub CLI — permintaan API, pagination, dan kode respons: https://cli.github.com/manual/gh_api
- GitHub CLI — menghapus run: https://cli.github.com/manual/gh_run_delete
- GitHub Docs — syarat dan langkah menghapus run: https://docs.github.com/en/actions/how-tos/manage-workflow-runs/delete-a-workflow-run
- GitHub REST API — daftar dan penghapusan workflow run: https://docs.github.com/en/rest/actions/workflow-runs
