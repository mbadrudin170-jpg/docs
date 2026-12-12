---
description: Tinjau dan hapus riwayat eksekusi GitHub Actions pada repository aktif secara terkontrol.
agent: code
---

# Bersihkan Riwayat Workflow

Bersihkan riwayat eksekusi (run) GitHub Actions pada repository aktif. Satu run adalah satu kali workflow dijalankan.

Argumen opsional: `$ARGUMENTS`.

## Bentuk pemanggilan

- `/bersihkan-riwayat-workflow` — verifikasi repository, ambil daftar workflow dari GitHub, lalu tampilkan menu pilihan workflow menggunakan tool `question`. Setelah workflow dipilih, tampilkan maksimal 100 run terbaru dari workflow tersebut.
- `/bersihkan-riwayat-workflow gagal` — tampilkan menu pilihan workflow terlebih dahulu, lalu batasi kandidat pada run selesai yang gagal, dibatalkan, timeout, atau mengalami kegagalan saat startup.
- `/bersihkan-riwayat-workflow semua` — tampilkan menu pilihan workflow terlebih dahulu, lalu tinjau seluruh run selesai dari workflow yang dipilih.
- `/bersihkan-riwayat-workflow workflow=android-debug.yml` — gunakan argumen untuk menyaring pilihan workflow berdasarkan nama atau file, tetapi tetap tampilkan pilihan yang cocok melalui tool `question`.
- `/bersihkan-riwayat-workflow sebelum=2026-01-01` — tampilkan menu pilihan workflow terlebih dahulu, lalu batasi run yang dibuat sebelum tanggal tersebut.
- Filter dapat digabung, misalnya `gagal workflow=android-debug.yml sebelum=2026-01-01`.

Argumen hanya menyaring workflow atau daftar kandidat. Argumen `semua`, `gagal`, dan `workflow=...` bukan persetujuan untuk menghapus. Pilihan workflow juga bukan persetujuan penghapusan; persetujuan final tetap wajib diberikan setelah ID run ditampilkan.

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

### 3. Pilih workflow dengan tool question

Sebelum mengambil riwayat run, tampilkan menu pemilihan workflow. Pengguna harus menentukan workflow yang riwayatnya ingin ditinjau.

1. Ambil daftar workflow dari GitHub dengan pagination:

   `gh api --paginate "repos/OWNER/REPO/actions/workflows?per_page=100" --jq '.workflows[] | {id, name, path, state, html_url}'`

2. Ganti `OWNER/REPO` dengan repository yang telah diverifikasi pada tahap 1. Jangan memakai nama workflow yang ditebak atau hanya ditemukan dari nama file lokal.
3. Jika argumen `workflow=...` diberikan, saring daftar berdasarkan nama atau path workflow. Cocokkan secara tepat terlebih dahulu. Jika hasilnya ambigu, tampilkan seluruh kecocokan. Jangan memilih salah satu secara otomatis.
4. Jika tidak ada workflow yang cocok, berhenti dan laporkan bahwa workflow tidak ditemukan. Jika GitHub gagal mengembalikan daftar workflow secara lengkap, jangan tampilkan pilihan seolah-olah daftar tersebut lengkap.
5. Gunakan tool `question` milik Kilo Code untuk menampilkan pilihan dinamis dari hasil GitHub. Jangan memakai tool lama `ask_followup_question`, pertanyaan teks biasa, atau meminta pengguna mengetik nama workflow sebagai pengganti menu pilihan.
6. Isi menu dengan satu opsi untuk setiap workflow yang benar-benar dikembalikan GitHub. Label opsi harus menyertakan nama workflow dan path file, misalnya `Build APK Debug — .github/workflows/android-debug.yml`. Sertakan ID workflow pada informasi pendamping agar pilihan dapat dipetakan secara pasti ke ID.
7. Tambahkan dua opsi khusus:
   - `Semua workflow` — berarti riwayat dari semua workflow yang terdaftar pada repository aktif.
   - `Batal` — menghentikan command tanpa mengambil daftar run atau menghapus apa pun.
8. Ajukan satu pilihan workflow. Pilihan bawaan harus kosong; jangan memilih workflow pertama secara otomatis. Jelaskan bahwa pemilihan ini hanya menentukan cakupan pemeriksaan, bukan menyetujui penghapusan.
9. Jika tool `question` tidak tersedia, gagal dipanggil, atau hasil jawaban tidak dapat dipetakan ke salah satu opsi yang ditampilkan, berhenti tanpa menghapus. Jangan mengganti menu interaktif dengan tebakan.
10. Simpan pilihan sebagai ID workflow yang berasal dari hasil GitHub. Untuk opsi `Semua workflow`, tandai cakupan sebagai seluruh workflow; jangan mengubahnya menjadi satu ID tertentu.

### 4. Ambil daftar run sesuai workflow yang dipilih

1. Jika satu workflow dipilih, ambil run hanya dari endpoint workflow tersebut:

   `gh api --paginate "repos/OWNER/REPO/actions/workflows/WORKFLOW_ID/runs?per_page=100" --jq '.workflow_runs[] | {id, name, display_title, status, conclusion, created_at, head_branch, event, html_url, workflow_id}'`

2. Ganti `WORKFLOW_ID` dengan ID dari opsi yang dipilih melalui tool `question`. Jangan menggunakan endpoint daftar run repository secara umum untuk pilihan satu workflow.
3. Jika opsi `Semua workflow` dipilih, gunakan endpoint daftar run repository:

   `gh api --paginate --jq '.workflow_runs[] | {id, name, display_title, status, conclusion, created_at, head_branch, event, html_url, workflow_id}' "repos/OWNER/REPO/actions/runs?per_page=100"`

4. Tanpa argumen filter, tampilkan maksimal 100 run terbaru dalam cakupan workflow yang dipilih. Jika pengguna memberi argumen `semua`, ambil seluruh halaman riwayat yang tersedia.
5. Terapkan filter argumen setelah data diambil:
   - `gagal`: hanya run berstatus `completed` dengan kesimpulan `failure`, `cancelled`, `timed_out`, atau `startup_failure`.
   - `sebelum=YYYY-MM-DD`: pilih run dengan waktu pembuatan sebelum tanggal tersebut. Validasi format tanggal dan zona waktunya; jangan mengubah tanggal secara diam-diam.
   - `semua`: semua run berstatus `completed` dalam cakupan workflow yang dipilih.
   - Jika argumen tidak cocok dengan format yang didukung, jelaskan dan jangan menebak filter.
6. Jika pagination gagal atau hasil terpotong, tampilkan batas cakupan yang berhasil diambil. Jangan menyebutnya seluruh riwayat.
7. Jangan memasukkan run dari workflow lain ketika pengguna memilih satu workflow, meskipun nama run atau judulnya mirip.

### 5. Susun daftar kandidat

1. Hanya masukkan run dengan status `completed` sebagai kandidat penghapusan.
2. Jangan masukkan run yang statusnya tidak diketahui atau berubah ketika diperiksa ulang.
3. Tampilkan tabel berisi:

   | ID | Workflow | Judul run | Status | Kesimpulan | Dibuat | Branch | Tautan |
   |---:|---|---|---|---|---|---|---|

4. Tampilkan repository target, workflow yang dipilih (nama, path, dan ID) atau keterangan semua workflow, filter yang diterapkan, jumlah kandidat, jumlah run yang dilewati, serta alasan run dilewati.
5. Jika tidak ada kandidat, berhenti. Jangan memanggil endpoint penghapusan.
6. Jika kandidat lebih dari 50, pecah menjadi kelompok maksimal 50 run. Setiap kelompok harus mendapat persetujuan terpisah.

### 6. Minta persetujuan sebelum menghapus

Tampilkan ringkasan yang menyebutkan secara eksplisit:

- Identitas repository `OWNER/REPO`.
- Workflow yang dipilih: nama workflow, path file, dan ID workflow. Jika opsi `Semua workflow` dipilih, tuliskan bahwa cakupan mencakup seluruh workflow pada repository.
- Jumlah run yang akan dihapus pada kelompok saat ini.
- Semua ID run yang akan dihapus.
- Filter yang digunakan.
- Peringatan bahwa tindakan ini menghapus riwayat run dan tidak dapat dibatalkan melalui command ini.

Lalu minta pengguna mengetik konfirmasi persis `HAPUS <jumlah> RUN` untuk kelompok tersebut. Contoh: `HAPUS 12 RUN`.

Jika pengguna menjawab selain konfirmasi persis tersebut, membatalkan, mengganti filter, atau tidak memberi persetujuan, jangan menghapus. Jika cakupan berubah, ambil ulang daftar run dan minta persetujuan baru.

### 7. Hapus hanya ID yang disetujui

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

### 8. Verifikasi dan laporkan

1. Periksa ulang setiap ID yang berhasil dihapus. Respons `404` saat mengambil detail run dapat menjadi bukti run sudah tidak tersedia; bedakan dari error autentikasi, rate limit, dan gangguan jaringan.
2. Laporkan jumlah berhasil, gagal, dilewati, dan belum terverifikasi.
3. Cantumkan ID serta tautan run yang gagal atau belum dapat diverifikasi.
4. Jika masih ada kelompok berikutnya, tampilkan kelompok berikut dan minta persetujuan baru sebelum melanjutkan.
5. Jangan mengklaim seluruh riwayat bersih jika hanya sebagian halaman atau sebagian kelompok yang diproses.

## Penanganan kegagalan

- **Repository tidak cocok:** hentikan proses dan laporkan identitas remote serta identitas GitHub yang berbeda tanpa mengubah target.
- **Daftar workflow tidak tersedia atau tool question gagal:** hentikan proses tanpa menghapus. Jangan memilih workflow pertama atau mengganti menu dengan tebakan.
- **Akun tidak terautentikasi:** berhenti; jangan meminta token rahasia.
- **Izin tidak cukup:** berhenti; jelaskan bahwa penghapusan memerlukan akses tulis repository dan izin Actions yang sesuai.
- **Run aktif atau status tidak jelas:** lewati; jangan membatalkan run untuk membuatnya dapat dihapus.
- **Rate limit, API error, atau jaringan gagal:** hentikan batch dan laporkan ID yang sudah berhasil serta yang belum diproses.
- **Run tidak ditemukan saat verifikasi:** periksa apakah respons benar-benar `404`; jangan menyamakan semua kegagalan permintaan dengan run yang sudah terhapus.

## Verifikasi akhir

Sebelum menyelesaikan command, pastikan:

- [ ] Repository target sudah diverifikasi.
- [ ] Daftar workflow berasal dari GitHub dan workflow dipilih melalui tool `question`.
- [ ] Nama, path, dan ID workflow yang dipilih cocok dengan hasil GitHub.
- [ ] Daftar run hanya berasal dari workflow yang dipilih atau seluruh workflow bila opsi itu dipilih.
- [ ] Ringkasan konfirmasi memuat workflow yang dipilih beserta ID-nya.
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
