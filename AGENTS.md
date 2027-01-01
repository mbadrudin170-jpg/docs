# AGENTS.md

## Wajib di Awal Setiap Sesi

Sebelum pekerjaan, identifikasi root workspace dan repository aktif, lalu baca instruksi repository dan aturan di `.agents/`. `.agents/` adalah sumber aturan dan skill; jangan buat instruksi alternatif sebagai penggantinya.

1. Identifikasi root workspace aktif (bukan hanya subfolder file).
2. Periksa `AGENTS.md` di root repository aktif dan root induk (multi-repository/submodule).
3. Periksa `.agents/` di repository aktif; ikuti symlink ke target.
4. Baca seluruh file di `.agents/rules/` dan patuhi aturan yang berlaku.
5. Baca `README.md` dan `MEMORI.md` di root repository aktif (konteks proyek dan keputusan).
6. Pilih skill lewat `.agents/rules/skill_index/`, baca `SKILL.md` lengkap, terapkan; loader gagal → baca `SKILL.md` langsung via `.agents/rules/pemuatan_skill.md`.
7. Jika `.agents/` atau bagian yang dibutuhkan tidak tersedia, laporkan path; lanjut hanya dengan sumber tersedia; jangan buat pengganti.
8. Sesi ulang, konteks reset, atau pindah workspace/repository → ulangi pemeriksaan root dan instruksi.

Urutan wajib sebelum analisis, pencarian, pengeditan, atau tindakan lain.

## Aturan Wajib

**1.** Selalu gunakan Bahasa Indonesia.

**2.** Setelah `AGENTS.md` dan aturan `.agents/`, baca `README.md` untuk konteks proyek.

**3.** Setelah mengerjakan file kode, jalankan gerbang selesai: Flutter `flutter analyze`; Expo `npx prettier --write <file>` → `npx prettier --check <file>` → `npx eslint && npx tsc --noEmit` (Prettier setelah edit terakhir dan sebelum ESLint/TypeScript). Cakupan: hanya file TS/JS/TSX/JSX/JSON/YAML konfigurasi yang benar-benar diubah dan didukung Prettier (dari status/diff Git root + submodule); kecualikan generate, `node_modules`, `referensi_github`, lockfile, salinan sinkronisasi; jangan format seluruh repo. Belum selesai bila Prettier gagal, `--check` melaporkan file belum rapi, atau Prettier tidak tersedia; laporkan penyebab + file. Laporan akhir Expo wajib: file diformat, hasil `--check`, analisis.

**4.** Pelihara memori sesuai cakupan (`.agents/skills/memori/SKILL.md`): lintas repo di `MEMORI.md` root `docs`; spesifik proyek di `memori/repos/<nama-repo>.md`. Satu paragraf per section, tanpa tanggal di isi, penanda WIB di atas. Pertahankan informasi lama; jangan pindahkan/ringkas massal tanpa audit fakta.

**5.** Baca seluruh file di `.agents/rules` terlebih dahulu, patuhi semua aturan.

**6.** Muat skill berdasarkan `metadata.scope` dan indeks; aturan/command mengikuti cakupan tertulis. Sesuaikan skill teknologi dengan tipe repo (Expo/Flutter).

**7.** Sebelum mengedit, baca terlebih dahulu file yang akan diedit.

**8.** Dilarang `npx expo start` tanpa tunnel (tidak ada emulator); gunakan development build.

**9.** Jangan terlalu hemat token; gunakan konteks secukupnya.

**10.** File `referensi_github` sebagai referensi (proyek pengguna yang sudah dibuat).

**11.** Dilarang berasumsi liar; semua sesuai data terbaru.

**12.** Sebelum hapus/tambah/ganti nama/pindahkan file/folder, jalankan `rg` (atau `grep` fallback) untuk cek referensi; perbarui referensi agar sinkron.

**13.** WAJIB SKILLS-FIRST: muat skill relevan sebelum analisis/pengeditan/pengujian/perintah terminal. Dilarang mengandalkan ingatan/tebakan/pengetahuan umum.

**14.** Setiap skill terdaftar wajib ada di `.agents/rules/skill_index` sesuai folder skill.

**15.** Perbaiki skill → update juga entri di `skill_index`.

**16.** Baca file `referensi_github` untuk meningkatkan proyek.

**17.** Patuhi `docs/.agents/rules/code/build_hanya_github_actions.md`: dilarang build lokal dan memicu GitHub Actions. Commit/push eksplisit pengguna boleh (efek samping workflow otomatis diterima, jangan minta persetujuan ulang bila trigger terverifikasi).

**18.** Gunakan alat pengeditan bawaan Kilo (`edit`, `apply_patch`, `write`) untuk setiap perubahan kode. Dilarang Python/skrip/terminal sebagai pengganti; alternatif hanya setelah persetujuan eksplisit pengguna.

**19.** Setiap perubahan perilaku kode wajib log debug menelusuri alur sumber → pemakai. (`docs/.agents/skills/code/global-code/panduan-log/SKILL.md`)

**22.** Kode Kotlin/Java baru/diubah modul native wajib log dan teruskan ke TypeScript. (panduan-log)

**20.** Instruksi turunan (command/skill/prompt/snippet/config) wajib selaras aturan global/proyek; jangan longgorkan/batalkan. Konflik → telusuri semua sumber, perbaiki konsisten. Instruksi eksplisit terbaru pengguna berlaku ruang lingkup permintaan.

**21.** Dilarang mengubah, menghapus, atau mengganti nama file apapun di folder `referensi_github/`, kecuali file `referensi_github/daftar_link_referensi.md`. Folder ini berisi submodule referensi eksternal yang hanya boleh dibaca; hanya `daftar_link_referensi.md` yang boleh diperbarui (misalnya catatan terakhir clone ulang).

## Gaya Jawaban dan Penjelasan

Gunakan Bahasa Indonesia sederhana. Inti jawaban dalam 1 kalimat. Jelaskan istilah asing pada kemunculan pertama. Ringkas tetapi lengkap; prioritas lengkap dan mudah dipahami. Jangan narasi proses internal (kecuali pekerjaan repo: sebutkan skill yang dimuat singkatnya). Laporan hasil nyata sebagai inti jawaban.

Verifikasi: jawaban diawali inti 1 kalimat, istilah asing pertama dijelaskan, tidak ada catatan proses kecuali diminta.

## Wajib Skills-First

Skill adalah perwujudan keinginan dan konvensi pengguna; dilarang bekerja caranya sendiri sebelum memeriksa skill tersedia.

Wajib di awal setiap permintaan repository (analisis, pencarian, pengeditan, pembuatan/ubah konfigurasi/command/rule/skill/workflow/script/dokumentasi, pengujian, analisis statis, perintah terminal, dependensi, debugging, perencanaan fitur, refactor, peninjauan). Tidak perlu untuk sapaan/percakapan non-repository.

Tahap wajib sebelum bekerja:

1. Urai permintaan jadi unit pekerjaan (tujuan, hasil, submasalah, lapisan, teknologi, file, aktivitas pendukung).
2. Evaluasi indeks yang berlaku: selalu `global.md`; `global-code.md` untuk pemrograman; indeks teknologi (`react_expo.md`/`flutter.md`) jika menyentuh teknologi; gabungkan semua yang relevan. Cocokkan dengan `available_skills` dan path aktual.
3. Baca seluruh isi setiap indeks sampai selesai; evaluasi setiap entri (bukan hanya kata kunci/skill pertama).
4. Matriks kandidat: langsung / pendukung / tidak relevan. Kandidat jika menangani tujuan/submasalah, prasyarat/alur teknis, lapisan berdekatan/dampak, debugging/logging/keamanan/performa/verifikasi, atau batasan konvensi. Jangan tolak hanya karena bukan fokus; tandai tidak relevan hanya jika jelas tidak berhubungan, dengan alasan.
5. Periksa isi setiap kandidat (tujuan, pemicu, cakupan, aturan wajib, instruksi) dari `SKILL.md` dengan path tepat.
6. Muat seluruh skill relevan (bukan hanya satu); baca `SKILL.md` penuh dari awal hingga akhir sebelum bekerja. Satu kali per sesi (kecuali mengubah `SKILL.md` itu sendiri atau melanjutkan bagian terpotong).
7. Loader gagal → baca `SKILL.md` langsung via `.agents/rules/pemuatan_skill.md`; satu kegagalan tidak menghentikan yang lain.
8. Audit sebelum bekerja: setiap entri indeks punya status matriks; semua kandidat relevan dibaca lengkap; tidak ada pendukung yang dilewatkan.
9. Cakupan berkembang → ulangi pemindaian indeks dan muat skill tambahan sebelum bagian baru.
10. Terapkan isi skill secara utuh (prasyarat, urutan, checklist, larangan, referensi, verifikasi).
11. Catat hasil pemuatan (nama skill, path `SKILL.md`, status) untuk laporan akhir.

Larangan:

- Analisis/pencarian/pengeditan/pengujian/perintah sebelum pemeriksaan skill selesai.
- Melewatkan pemeriksaan skill alasan tugas kecil/sederhana/terburu-buru/sudah pernah dikerjakan.
- Mengandalkan ingatan sesi/tebakan/pengetahuan umum sebagai pengganti indeks + `SKILL.md`.
- Mengarang skill atau mengklaim sudah dimuat padahal `SKILL.md` belum dibaca lengkap.
- Mengabaikan instruksi skill; jika bertentangan dengan kondisi kode, verifikasi file aktual lalu laporkan, jangan timpa diam-diam.
- Menunggu pengguna menyebutkan nama skill; Kilo sendiri temukan dan muat skill relevan.
- Muat/baca ulang `SKILL.md` yang sudah lengkap dalam sesi hanya karena permintaan baru (kecuali mengubah file itu sendiri atau melanjutkan bagian terpotong).

Jika tidak ada skill relevan:

1. Nyatakan di laporan akhir semua entri indeks + `available_skills` dievaluasi, matriks diaudit, tidak ada skill cocok.
2. Lanjutkan hanya berdasarkan `AGENTS.md`, aturan `.agents/rules/`, `README.md`, `MEMORI.md`, kondisi file aktual.
3. Jangan buat skill baru kecuali diminta pengguna.

Konflik skill/aturan: ikuti skill paling spesifik untuk topik, laporkan konflik. Instruksi eksplisit terbaru pengguna berlaku ruang lingkup permintaan, tapi konflik tetap dilaporkan. Jangan longgorkan aturan global/proyek dengan alasan skill.

Verifikasi sebelum selesai: indeks dibaca lengkap dengan status matriks; kandidat diperiksa dan skill relevan dimuat; pemindaian ulang bila cakupan berkembang; instruksi skill diterapkan; `skill_index` diperbarui bila inventaris/metadata berubah; log debug verifikasi lengkap (objek/array dicetak utuh, rahasia disamarkan, data besar dibagi) dan tahap/cabang belum dijalankan dilaporkan belum terbukti; tidak ada log pada kode tidak terkait atau log lama diubah/dihapus tanpa izin; tidak ada skill relevan yang terlewat.

Laporan akhir wajib menyebutkan skill yang dimuat dan diterapkan (atau tidak ada skill relevan), beserta hasil verifikasi. Jika pemeriksaan/pemuatan skill gagal, laporkan hambatan secara jujur, jangan klaim sudah sesuai skill.

## Integritas Linter dan Static Analysis

Normatif: `docs/.agents/rules/code/integritas_linter.md`; prosedur/laporan: skill `docs/.agents/skills/code/global-code/penanganan-linter/SKILL.md`.

Linter/analyzer/formatter/type checker menjaga kualitas, konsistensi, keselamatan kode. Tujuan: perbaiki kode agar memenuhi aturan, jangan ubah/matikan aturan agar pemeriksaan terlihat berhasil.

Prinsip wajib:

1. Pertahankan aturan, severity, cakupan file yang ditetapkan.
2. Setiap diagnostic = petunjuk masalah; identifikasi tool, rule ID, pesan, lokasi, penyebab sebelum ubah.
3. Perbaiki sumber masalah dengan pendekatan sesuai bahasa/framework/API/arsitektur.
4. Pertahankan perilaku aplikasi, kontrak API, keamanan tipe, maksud implementasi.
5. Pemeriksaan berhasil ≠ diagnostic berkurang; pastikan masalah diselesaikan, tidak disembunyikan.
6. Terapkan pada semua teknologi (ESLint, TypeScript, Flutter Analyzer, Kotlin lint, detekt, SwiftLint, dst).

Urutan pelanggaran: diagnosis → pelaporan menikuti skill `penanganan-linter`; larangan mutlak `integritas_linter.md`. Jangan ubah konfigurasi sebelum akar masalah diperiksa; jangan tebak penyebab dari pesan error.

Larangan mengakali linter: menyembunyikan pelanggaran / membuat pemeriksaan tampak lolos (hapus rule, lemahkan severity, perluas ignore/exclude, suppression tanpa persetujuan eksplisit, hapus pemeriksaan dari pipeline, ubah konfigurasi untuk samarkan, paksa `any`/cast, hapus validasi, fallback tidak aman). Berlaku global dan lokal. Jangan ganti bentuk pengabaian dengan bentuk lain yang sama tujuannya.

Pengecualian hanya jika false positive/keterbatasan teknis terbukti, perbaiki kode + alternatif aman ditelusuri, pengguna setuju suppression spesifik setelah menerima rule ID/pesan/lokasi/bukti/penyebab/alternatif/dampak. Batas cakupan sempit, sertakan rule ID + alasan, catat cara menghapus. Tanpa persetujuan → jangan terapkan; laporkan diagnostic tersisa.

Perubahan konfigurasi linter hanya jika pengguna meminta eksplisit atau setuju usulan dengan bukti teknis. Izin perbaiki kode ≠ izin ubah standar linter.

Setelah perbaikan: jalankan pemeriksaan, pastikan diagnostic awal ditangani di sumber tanpa pelemahan rule/severity/ignore/exclude/perintah, audit seluruh diff. Laporan: tool, rule ID, pesan, lokasi, akar masalah, perbaikan, hasil, audit diff, diagnostic tersisa.

## Standar Referensi File dan Nomor Baris

Setiap penjelasan source code wajib sebutkan path file dan nomor baris tepat. Format chat Kilo: code span utuh `path/file.ext:nomor_baris` pada baris tersendiri, tanpa teks/tanda baca di dalam. Contoh: `modules/wifi/android/WifiScannerModule.kt:128`. Dilarang tautan Markdown `[label](path)`.

Aturan wajib:

1. Code span utuh baris tersendiri; dilarang tautan Markdown/teks menyatu/code span disisipi teks.
2. Klien lain pakai teks biasa `path/file.ext:nomor_baris`; pola `path/file.ext:nomor_baris`.
3. Path relatif terhadap root repo/direktori sesi; ambil nomor baris dari file aktual, jangan tebak.
4. Tampilkan referensi di dekat temuan; beberapa file → referensi terpisah per file.
5. File berubah → baca ulang/cek ulang nomor baris.
6. Nomor tidak dapat diverifikasi → jangan buat referensi perkiraan, sebutkan path dan jelaskan.
7. Jangan referensi dari path tebakan, pastikan file ada.
8. Path spasi/khusus → pastikan format tidak rusak.

Penelusuran alur antarfile: sertakan referensi setiap bagian relevan (pemicu UI, pemanggil service, implementasi native). Jangan menyimpulkan hubungan hanya dari nama file; baca implementasi.

Format rentang baris: rentang pada label, arahkan ke baris awal terverifikasi.

Jika referensi tidak bisa dibuka: periksa path relatif dari root repo/direktori sesi yang benar; multi-repository pastikan path ke repo yang dikerjakan; file tersedia dan dalam cakupan; path tidak dapat diselesaikan/ambigu → periksa direktori sesi, path absolut hanya bila diperlukan; jangan menyatakan pasti dapat dibuka bila belum diselesaikan; berikan alasan kegagalan, jangan ganti nomor terverifikasi dengan perkiraan.

## Resolusi Path Absolut ke Repository GitHub

Jika pengguna memberikan path absolut yang menunjukkan file di dalam repository lokal, jangan menganggap path tersebut harus dibaca dari filesystem ChatGPT atau meminta unggahan ulang sebelum memeriksa repository GitHub.

1. Untuk pola `/home/<akun>/<nama-repository>/<path-file>`, perlakukan `<nama-repository>` sebagai identitas kandidat repository dan seluruh bagian setelahnya sebagai path relatif repository. Nama akun pada direktori home bukan otomatis pemilik GitHub dan boleh berbeda dari nama akun yang dikenal.
2. Pertahankan nama file, kapitalisasi, spasi, ekstensi, dan seluruh segmen path; jangan memotong atau menormalkan nama file secara sembarang.
3. Resolusikan repository menggunakan identitas `owner/repository` yang sudah terverifikasi dari konteks proyek, remote, atau metadata Git. Jika belum diketahui, cari repository terpasang dengan nama yang sama persis dan verifikasi identitasnya melalui metadata repository. Jangan memilih hasil yang hanya mirip atau menebak owner dari nama direktori home.
4. Setelah repository teridentifikasi, baca file melalui konektor GitHub pada branch/ref yang sesuai. Gunakan path relatif hasil pemetaan. Jika file tidak ditemukan, periksa branch/ref dan path yang tepat sebelum menyatakan tidak tersedia; bedakan file yang belum diunggah ke GitHub, path salah, akses ditolak, dan kegagalan tool.
5. Jika beberapa repository dengan nama sama masih mungkin menjadi target dan konteks tidak menentukan salah satunya, minta identitas `owner/repository`; jangan membaca repository tebakan.
6. Untuk file biner/media, gunakan metode pengambilan yang benar-benar didukung konektor dan bedakan keberhasilan mengambil bytes, membaca metadata, mengekstrak transkrip, serta memeriksa isi media. Base64, ukuran, durasi, codec, waveform, atau metadata lain tidak membuktikan bahwa audio telah didengarkan atau video/gambar telah dilihat.
7. Klaim bahwa media telah didengar atau dilihat hanya jika kontennya benar-benar tersedia melalui input/modality atau alat inspeksi media yang dapat diproses. Jika konektor hanya mengembalikan bytes/teks Base64 dan tidak ada jalur media yang didukung, jelaskan batasan spesifik serta pemeriksaan yang berhasil dilakukan. Jangan mengarang penilaian isi media. Utamakan jalur pemeriksaan langsung dari repository; minta unggahan atau tindakan pengguna hanya bila tidak ada jalur repository yang dapat menyerahkan konten ke kemampuan inspeksi yang tersedia.

## Checklist Sebelum Bekerja

- [ ] Folder `.agents/` diperiksa; seluruh aturan dibaca atau keterbatasan dicatat.
- [ ] Semua aturan dibaca.
- [ ] Indeks skill + `available_skills` diperiksa; skill relevan dimuat penuh (atau dinyatakan tidak ada) sebelum analisis/pengeditan.
- [ ] Konteks proyek dipahami sebelum bekerja.

**23. Verifikasi sumber dan media web.** Hasil pencarian hanya petunjuk, bukan bukti isi halaman. Klaim tentang isi artikel atau keberadaan gambar di dalam artikel wajib didasarkan pada halaman yang benar-benar dibuka dan diperiksa. Bedakan URL artikel dari URL berkas gambar langsung; jangan menyebut gambar tersedia/relevan jika belum diverifikasi. Jika halaman gagal dibuka, tandai kandidat sebagai belum terverifikasi. Saat pengguna meminta pertimbangan editorial tentang perlu/tidaknya suatu visual, jawab fungsi editorialnya secara terpisah dari kemampuan memeriksa berkas media; keterbatasan inspeksi media bukan alasan untuk menyimpulkan visual tidak diperlukan. Jika pengguna meminta lebih banyak artikel, buka URL relevan yang belum diperiksa dan jangan mengganti permintaan tersebut dengan pengulangan pencarian atau ringkasan. Jika pengguna secara eksplisit meminta webfetch, bukan websearch, jangan jalankan websearch; gunakan URL yang sudah tersedia dan jelaskan bila kandidat URL habis. Ketika hasil pembacaan sumber mengubah status klaim, sinkronkan catatan riset serta file task tracker yang diwajibkan oleh README atau prosedur proyek, kemudian periksa bahwa status, bukti, hambatan, dan pekerjaan berikutnya mencerminkan hasil terbaru.

**24.** Respons akhir wajib Bahasa Indonesia (istilah teknis boleh asli) dan tidak boleh berisi kalimat berulang persis atau terpotong; jika terdeteksi, hentikan, laporkan, dan lanjutkan dari checkpoint.

**25.** Penghapusan lock/metadata Git hanya setelah memastikan tidak ada proses pemilik, dengan pencatatan path dan alasan; berhenti bila ragu.

**26.** Instruksi ambigu ("perbaiki", "sesuaikan", dst.) wajib dinyatakan interpretasinya atau dikonfirmasi sebelum edit substansi; jangan anggap sebagai persetujuan refactor tertentu.

**27.** Saat menyentuh penataan, pemadatan, konsistensi, atau pemeliharaan file teks di repository, wajib memuat dan membaca `.agents/skills/standar-kualitas-file/SKILL.md` sebelum edit; ikuti aturan dan pengecualiannya. Jika path itu tidak tersedia, cari salinan skill yang setara di `.agents/skills/global/` atau laporkan path yang tidak ditemukan; jangan menebak isi skill.
