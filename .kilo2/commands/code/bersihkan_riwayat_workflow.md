---
description: Tinjau dan hapus riwayat eksekusi GitHub Actions pada repository aktif secara terkontrol.
agent: code
---

# Bersihkan Riwayat Workflow

Bersihkan riwayat eksekusi (run) GitHub Actions pada repository aktif. Satu run adalah satu kali workflow dijalankan.

Argumen opsional: `$ARGUMENTS`.

## Bentuk pemanggilan

- `/bersihkan-riwayat-workflow` — pilih satu atau beberapa workflow, lalu pilih jenis hasil run melalui pertanyaan kedua.
- `/bersihkan-riwayat-workflow riwayat=lengkap` — gunakan seluruh riwayat yang masih tersedia untuk workflow terpilih.
- `/bersihkan-riwayat-workflow workflow=android-debug.yml` — saring pilihan workflow berdasarkan nama atau file; beberapa workflow yang cocok tetap dapat dipilih sekaligus.
- `/bersihkan-riwayat-workflow sebelum=2026-01-01` — batasi kandidat pada run yang dibuat sebelum tanggal tersebut.
- Filter dapat digabung, misalnya `workflow=android-debug.yml riwayat=lengkap sebelum=2026-01-01`.

Argumen `riwayat=lengkap` hanya mengatur kedalaman riwayat yang diperiksa, bukan jenis hasil run. Satu atau beberapa jenis hasil dipilih melalui pertanyaan kedua: `Gagal`, `Sukses`, `Dibatalkan`, atau `Semua`. Jika `Semua` dipilih, opsi itu harus dipilih sendirian. Argumen lama `gagal` dan `semua` tidak lagi dipakai sebagai filter; jangan menafsirkannya sebagai jawaban pertanyaan kedua. Pemilihan workflow maupun jenis hasil bukan persetujuan penghapusan. Persetujuan final tetap wajib diberikan setelah daftar ID run ditampilkan.

## Batas keamanan

1. Hanya kelola run pada repository aktif, kecuali pengguna menyebut repository lain secara eksplisit.
2. Jangan mengubah file workflow, konfigurasi GitHub Actions, branch, commit, release, cache, atau repository lain.
3. Jangan memulai, mengulang, membatalkan, atau memicu workflow. Command ini hanya mengelola riwayat run yang sudah ada.
4. Jangan menghapus run dengan status selain `completed`, termasuk `queued`, `waiting`, `pending`, `requested`, dan `in_progress`, meskipun run tersebut sudah lama.
5. Jangan menghapus apa pun sebelum menampilkan kandidat dan memperoleh persetujuan eksplisit untuk repository serta daftar ID yang tepat.
6. Jangan menafsirkan pemanggilan command, jawaban `Semua` pada pertanyaan workflow atau jenis hasil, maupun persetujuan untuk tugas lain sebagai izin penghapusan.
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

### 3. Pilih satu atau beberapa workflow dengan tool question

Sebelum mengambil riwayat run, tampilkan satu menu pilihan jamak. Pengguna harus dapat memilih satu workflow, beberapa workflow, atau semua workflow dari daftar yang tersedia.

1. Ambil daftar workflow dari GitHub dengan pagination:

   `gh api --paginate "repos/OWNER/REPO/actions/workflows?per_page=100" --jq '.workflows[] | {id, name, path, state, html_url}'`

2. Ganti `OWNER/REPO` dengan repository yang telah diverifikasi pada tahap 1. Jangan memakai nama workflow yang ditebak atau hanya ditemukan dari nama file lokal.
3. Jika argumen `workflow=...` diberikan, saring daftar berdasarkan nama atau path workflow. Cocokkan secara tepat terlebih dahulu. Jika ada beberapa kecocokan, tampilkan semuanya agar pengguna dapat memilih beberapa opsi. Jangan memilih otomatis.
4. Jika tidak ada workflow yang cocok, berhenti dan laporkan bahwa workflow tidak ditemukan. Jika GitHub gagal mengembalikan daftar workflow secara lengkap, jangan tampilkan pilihan seolah-olah daftar tersebut lengkap.
5. Buat satu opsi untuk setiap workflow yang benar-benar dikembalikan GitHub. Setiap label harus unik; gunakan nama workflow beserta nama file workflow jika diperlukan. Letakkan path lengkap dan ID workflow pada deskripsi opsi agar pilihan dapat dipetakan tanpa ambigu.
6. Tambahkan dua opsi khusus:
   - `Semua workflow` — memilih seluruh workflow dari daftar GitHub pada repository aktif. Opsi ini harus dipilih sendirian dan tidak boleh digabung dengan opsi workflow tertentu.
   - `Batal` — menghentikan command tanpa mengambil riwayat run atau menghapus apa pun. Opsi ini juga harus dipilih sendirian.
7. Panggil tool `question` dengan satu pertanyaan dan properti `multiple: true`. Gunakan bentuk input berikut; ganti contoh opsi dengan seluruh daftar workflow hasil GitHub:

   ```json
   {
     "questions": [
       {
         "question": "Workflow mana yang riwayatnya ingin dibersihkan? Anda dapat memilih lebih dari satu.",
         "header": "Pilih workflow",
         "options": [
           {
             "label": "Build APK Debug [android-debug.yml]",
             "description": "Path: .github/workflows/android-debug.yml | Workflow ID: 123456"
           },
           {
             "label": "Lint Kotlin [lint-kotlin.yml]",
             "description": "Path: .github/workflows/lint-kotlin.yml | Workflow ID: 789012"
           },
           {
             "label": "Semua workflow",
             "description": "Pilih sendirian untuk memilih seluruh workflow yang terdaftar."
           },
           {
             "label": "Batal",
             "description": "Hentikan command tanpa perubahan."
           }
         ],
         "multiple": true
       }
     ]
   }
   ```

8. Tool `question` mengembalikan pilihan dalam `answers`, berupa array label. Baca seluruh label dari jawaban pertanyaan pertama, lalu cocokkan setiap label secara persis dengan opsi yang dikirim. Jangan mengandalkan urutan opsi atau menebak ID dari teks jawaban.
9. Perlakukan hasil pilihan sebagai berikut:
   - Satu atau beberapa label workflow: petakan semuanya ke ID workflow masing-masing dan simpan daftar ID terpilih.
   - Hanya label `Semua workflow`: petakan seluruh workflow yang dikembalikan GitHub ke daftar ID terpilih.
   - Hanya label `Batal`, jawaban kosong, atau pertanyaan ditolak: hentikan command.
   - Label `Semua workflow` digabung dengan opsi lain, atau `Batal` digabung dengan opsi lain: anggap pilihan tidak valid dan hentikan command. Jangan menebak maksud pengguna.
   - Label yang tidak ada pada opsi yang dikirim: hentikan command tanpa mengambil riwayat atau menghapus apa pun.
10. Jika tool `question` tidak tersedia, gagal dipanggil, atau hasil jawaban tidak dapat dipetakan, berhenti tanpa menghapus. Jangan mengganti menu multi-pilihan dengan pertanyaan teks biasa atau pemilihan otomatis.
11. Tampilkan ringkasan workflow terpilih berupa nama, path, dan ID sebelum mengambil riwayat run. Tegaskan bahwa pemilihan ini hanya menentukan cakupan pemeriksaan, bukan menyetujui penghapusan.

### 4. Pilih satu atau beberapa jenis hasil run dengan question kedua

Setelah pengguna selesai memilih workflow dan jawaban pertama berhasil dipetakan ke daftar ID workflow, ajukan pertanyaan kedua melalui pemanggilan tool `question` yang terpisah. Jangan menggabungkan pertanyaan kedua dalam pemanggilan pertama; pertanyaan kedua hanya boleh muncul setelah pilihan workflow pertama diketahui.

1. Tampilkan satu pertanyaan pilihan jamak dengan empat opsi berikut:

   ```json
   {
     "questions": [
       {
         "question": "Riwayat dengan hasil apa saja yang ingin dihapus? Anda dapat memilih lebih dari satu.",
         "header": "Pilih hasil",
         "options": [
           {
             "label": "Gagal",
             "description": "Run selesai dengan kesimpulan failure, timed_out, atau startup_failure."
           },
           {
             "label": "Sukses",
             "description": "Run selesai dengan kesimpulan success."
           },
           {
             "label": "Dibatalkan",
             "description": "Run selesai dengan kesimpulan cancelled."
           },
           {
             "label": "Semua",
             "description": "Semua run yang sudah selesai, apa pun kesimpulannya."
           }
         ],
         "multiple": true
       }
     ]
   }
   ```

2. Properti `multiple: true` wajib digunakan agar pengguna dapat memilih satu atau beberapa jenis hasil yang berlaku untuk seluruh workflow terpilih.
3. Tool `question` mengembalikan jawaban dalam `answers`; ambil seluruh label pada array jawaban pertanyaan pertama dari pemanggilan kedua. Pastikan minimal satu label dipilih, setiap label berbeda, dan seluruh label sama persis dengan opsi di atas.
4. Simpan seluruh jenis hasil yang dipilih sebagai kumpulan filter untuk seluruh workflow terpilih. Jangan meminta jenis hasil berbeda untuk setiap workflow.
5. Terapkan gabungan seluruh pilihan berdasarkan field `status` dan `conclusion` dari GitHub. Run yang cocok dengan minimal satu kategori terpilih menjadi kandidat (logika OR):
   - `Gagal`: hanya run dengan `status=completed` dan `conclusion` berupa `failure`, `timed_out`, atau `startup_failure`.
   - `Sukses`: hanya run dengan `status=completed` dan `conclusion=success`.
   - `Dibatalkan`: hanya run dengan `status=completed` dan `conclusion=cancelled`.
   - `Semua`: setiap run dengan `status=completed`, apa pun nilai `conclusion`-nya, termasuk `action_required`, `neutral`, `skipped`, `stale`, atau kesimpulan lain yang dikembalikan GitHub. Jika dipilih, opsi ini harus menjadi satu-satunya pilihan.
6. Jangan menganggap `action_required`, `neutral`, `skipped`, atau `stale` sebagai `Gagal`; nilai tersebut hanya ikut terpilih jika pengguna memilih `Semua`.
7. Apa pun kombinasi jenis hasil yang dipilih, jangan pernah memasukkan run yang statusnya bukan `completed`. Run `queued`, `waiting`, `pending`, `requested`, atau `in_progress` tetap dikecualikan, termasuk ketika pengguna memilih `Semua`.
8. Jika jawaban kosong, memuat label duplikat, mengandung label yang tidak cocok dengan opsi, atau pertanyaan ditolak, hentikan command tanpa mengambil atau menghapus run. Jangan memilih opsi pertama sebagai pengganti. Jika `Semua` dipilih bersama opsi lain, hentikan command karena pilihan tersebut redundan; `Semua` harus dipilih sendirian.
9. Jika tool `question` tidak tersedia atau gagal dipanggil, hentikan command tanpa menghapus apa pun. Jangan mengganti pilihan interaktif dengan pertanyaan teks biasa atau tebakan.
10. Tampilkan ringkasan workflow terpilih beserta seluruh jenis hasil yang dipilih sebelum mengambil daftar run. Tegaskan bahwa kedua pilihan ini hanya menentukan cakupan pemeriksaan, bukan memberi izin penghapusan.

### 5. Ambil daftar run dari setiap workflow yang dipilih

1. Untuk setiap ID workflow yang terpilih, ambil seluruh halaman run dari endpoint workflow tersebut:

   `gh api --paginate "repos/OWNER/REPO/actions/workflows/WORKFLOW_ID/runs?per_page=100" --jq '.workflow_runs[] | {id, name, display_title, status, conclusion, created_at, head_branch, event, html_url, workflow_id}'`

2. Ganti `WORKFLOW_ID` dengan setiap ID yang berasal dari jawaban pertanyaan pertama. Jalankan pengambilan untuk setiap workflow terpilih; jangan menggunakan endpoint daftar run repository secara umum untuk menggantikan pilihan jamak.
3. Jika opsi `Semua workflow` dipilih pada pertanyaan pertama, lakukan pengambilan yang sama untuk setiap ID workflow yang dikembalikan GitHub. Jangan memasukkan run dari workflow lain.
4. Secara default, ambil maksimal 100 run terbaru untuk setiap workflow terpilih sebelum menerapkan filter jenis hasil. Jika pengguna memberi argumen `riwayat=lengkap`, ambil seluruh halaman riwayat yang masih tersedia untuk setiap workflow terpilih.
5. Gabungkan hasil seluruh workflow terpilih ke satu daftar. Pertahankan `workflow_id` pada setiap run, kaitkan dengan nama dan path workflow yang sesuai, lalu hilangkan duplikasi berdasarkan ID run jika ada.
6. Terapkan filter dengan urutan berikut:
   - Pertama, sisihkan semua run yang `status`-nya bukan `completed`.
   - Kedua, terapkan seluruh jenis hasil yang dipilih pada pertanyaan kedua sesuai pemetaan di bagian 4.
   - Ketiga, jika argumen `sebelum=YYYY-MM-DD` diberikan, pilih hanya run dengan waktu pembuatan sebelum tanggal tersebut. Validasi format tanggal dan zona waktunya; jangan mengubah tanggal secara diam-diam.
7. Argumen `riwayat=lengkap` berarti mengambil seluruh halaman riwayat untuk setiap workflow terpilih, tetapi tidak mengubah filter jenis hasil. Jika argumen tidak cocok dengan format yang didukung, jelaskan dan jangan menebak.
8. Jika pagination salah satu workflow gagal atau hasilnya terpotong, jangan mengklaim daftar gabungan sudah lengkap. Laporkan workflow yang berhasil dan gagal diambil; jangan menghapus sampai cakupan yang akan dihapus dapat dijelaskan dengan pasti.
9. Jangan memasukkan run dari workflow yang tidak dipilih, meskipun nama run atau judulnya mirip.

### 6. Susun daftar kandidat

1. Hanya masukkan run dengan status `completed` sebagai kandidat penghapusan.
2. Jangan masukkan run yang statusnya tidak diketahui atau berubah ketika diperiksa ulang.
3. Tampilkan tabel berisi:

   |  ID | Workflow | Workflow ID | Judul run | Status | Kesimpulan | Dibuat | Branch | Tautan |
   | --: | -------- | ----------: | --------- | ------ | ---------- | ------ | ------ | ------ |

4. Tampilkan repository target, seluruh workflow yang dipilih (nama, path, dan ID), seluruh jenis hasil yang dipilih pada pertanyaan kedua, filter tanggal/riwayat yang diterapkan, jumlah kandidat per workflow dan total, jumlah run yang dilewati, serta alasan run dilewati.
5. Jika tidak ada kandidat, berhenti. Jangan memanggil endpoint penghapusan.
6. Jika kandidat lebih dari 50, pecah menjadi kelompok maksimal 50 run. Setiap kelompok harus mendapat persetujuan terpisah.

### 7. Minta persetujuan sebelum menghapus

Tampilkan ringkasan yang menyebutkan secara eksplisit:

- Identitas repository `OWNER/REPO`.
- Seluruh workflow yang dipilih: nama workflow, path file, dan ID setiap workflow. Jika opsi `Semua workflow` dipilih, tampilkan seluruh workflow yang tercakup.
- Jumlah run yang akan dihapus pada kelompok saat ini.
- Semua ID run yang akan dihapus, dikelompokkan berdasarkan workflow.
- Jenis hasil yang dipilih pada pertanyaan kedua dan seluruh filter tambahan yang digunakan.
- Peringatan bahwa tindakan ini menghapus riwayat run dan tidak dapat dibatalkan melalui command ini.

Lalu minta pengguna mengetik konfirmasi persis `HAPUS <jumlah> RUN` untuk kelompok tersebut. Contoh: `HAPUS 12 RUN`.

Jika pengguna menjawab selain konfirmasi persis tersebut, membatalkan, mengganti filter, atau tidak memberi persetujuan, jangan menghapus. Jika cakupan berubah, ambil ulang daftar run dan minta persetujuan baru.

### 8. Hapus hanya ID yang disetujui

Setelah konfirmasi yang tepat diterima:

1. Periksa ulang setiap ID melalui endpoint detail run:

   `gh api "repos/OWNER/REPO/actions/runs/RUN_ID" --jq '{id, status, conclusion, created_at, html_url}'`

2. Pastikan ID masih berada pada repository target, `workflow_id` masih termasuk ID workflow yang dipilih, statusnya tetap `completed`, kesimpulannya masih cocok dengan minimal satu kategori yang dipilih pada pertanyaan kedua, atau memenuhi cakupan `Semua` jika opsi tersebut dipilih, dan ID tersebut termasuk daftar run yang disetujui untuk workflow tersebut.
3. Jika satu run tidak lagi memenuhi syarat, lewati run tersebut dan catat alasannya.
4. Hapus satu per satu hanya menggunakan ID yang sudah disetujui:

   `gh api --include --method DELETE "repos/OWNER/REPO/actions/runs/RUN_ID"`

5. Periksa kode keluar setiap pemanggilan. Respons HTTP `204` berarti penghapusan run berhasil. Jika satu penghapusan gagal, hentikan batch; jangan melanjutkan secara membabi buta.
6. Jangan menggunakan perintah yang menghapus seluruh repository, semua artefak, cache, atau seluruh workflow.
7. Jangan menggunakan `gh workflow run`, API `workflow_dispatch`, atau perintah rerun dalam proses pembersihan.

### 9. Verifikasi dan laporkan

1. Periksa ulang setiap ID yang berhasil dihapus. Respons `404` saat mengambil detail run dapat menjadi bukti run sudah tidak tersedia; bedakan dari error autentikasi, rate limit, dan gangguan jaringan.
2. Laporkan jumlah berhasil, gagal, dilewati, dan belum terverifikasi.
3. Cantumkan ID serta tautan run yang gagal atau belum dapat diverifikasi.
4. Jika masih ada kelompok berikutnya, tampilkan kelompok berikut dan minta persetujuan baru sebelum melanjutkan.
5. Jangan mengklaim seluruh riwayat bersih jika hanya sebagian halaman atau sebagian kelompok yang diproses.

## Penanganan kegagalan

- **Repository tidak cocok:** hentikan proses dan laporkan identitas remote serta identitas GitHub yang berbeda tanpa mengubah target.
- **Daftar workflow tidak tersedia atau tool question gagal:** hentikan proses tanpa menghapus. Jangan memilih workflow pertama atau mengganti menu dengan tebakan.
- **Pilihan multi-workflow tidak valid:** jika `Semua workflow` atau `Batal` digabung dengan opsi lain, atau ada jawaban yang tidak cocok dengan label opsi, hentikan proses tanpa mengambil atau menghapus run.
- **Pilihan jenis hasil tidak valid:** jika pertanyaan kedua menghasilkan jawaban kosong, label duplikat, label tidak dikenal, kombinasi `Semua` dengan opsi lain, atau ditolak, hentikan proses tanpa mengambil atau menghapus run.
- **Akun tidak terautentikasi:** berhenti; jangan meminta token rahasia.
- **Izin tidak cukup:** berhenti; jelaskan bahwa penghapusan memerlukan akses tulis repository dan izin Actions yang sesuai.
- **Run aktif atau status tidak jelas:** lewati; jangan membatalkan run untuk membuatnya dapat dihapus.
- **Rate limit, API error, atau jaringan gagal:** hentikan batch dan laporkan ID yang sudah berhasil serta yang belum diproses.
- **Run tidak ditemukan saat verifikasi:** periksa apakah respons benar-benar `404`; jangan menyamakan semua kegagalan permintaan dengan run yang sudah terhapus.

## Verifikasi akhir

Sebelum menyelesaikan command, pastikan:

- [ ] Repository target sudah diverifikasi.
- [ ] Daftar workflow berasal dari GitHub dan workflow dipilih melalui tool `question`.
- [ ] Semua workflow terpilih cocok dengan opsi dan ID yang berasal dari hasil GitHub.
- [ ] Jawaban `question` diperlakukan sebagai beberapa label; hanya label yang persis cocok dengan opsi yang dipetakan.
- [ ] Pertanyaan kedua memakai `multiple: true` dan menerima satu atau beberapa jenis hasil: Gagal, Sukses, Dibatalkan, atau Semua. Opsi `Semua` harus dipilih sendirian.
- [ ] Jenis hasil diterapkan ke semua workflow terpilih menggunakan field `status` dan `conclusion`.
- [ ] Daftar run hanya berasal dari seluruh workflow yang dipilih; tidak ada workflow lain yang ikut tercakup.
- [ ] Ringkasan konfirmasi memuat semua workflow terpilih beserta ID-nya dan daftar ID run yang dikelompokkan per workflow.
- [ ] Run difilter berdasarkan gabungan jenis hasil yang dipilih: Gagal, Sukses, Dibatalkan, atau Semua.
- [ ] Run yang tidak berstatus `completed` tetap dikecualikan, termasuk saat memilih Semua.
- [ ] Daftar run dan filter berasal dari GitHub, bukan tebakan.
- [ ] Run yang tidak berstatus `completed` tidak dihapus.
- [ ] Daftar ID dan jumlah yang akan dihapus sudah ditampilkan.
- [ ] Persetujuan eksplisit cocok dengan repository, daftar ID workflow terpilih, daftar ID run pada kelompok saat ini, dan jumlah run yang tepat.
- [ ] Setiap ID diperiksa ulang sebelum dihapus.
- [ ] Hasil setiap penghapusan dicatat dan diverifikasi.
- [ ] Tidak ada workflow yang dipicu, diulang, atau dibatalkan.
- [ ] Tidak ada file workflow, branch, commit, atau konfigurasi repository yang diubah.

## Referensi resmi

- GitHub CLI — permintaan API, pagination, dan kode respons: https://cli.github.com/manual/gh_api
- GitHub CLI — menghapus run: https://cli.github.com/manual/gh_run_delete
- GitHub Docs — syarat dan langkah menghapus run: https://docs.github.com/en/actions/how-tos/manage-workflow-runs/delete-a-workflow-run
- GitHub REST API — daftar dan penghapusan workflow run: https://docs.github.com/en/rest/actions/workflow-runs
