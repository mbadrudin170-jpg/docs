# Aturan Build Hanya Melalui GitHub Actions

## Tujuan

Mencegah Kilo Code menghabiskan resource Google Cloud Shell yang terbatas untuk proses build aplikasi. Semua build aplikasi harus dijalankan sendiri oleh pengguna melalui GitHub Actions.

## Cakupan

Aturan ini bersifat global dan berlaku untuk semua repository, framework, bahasa, platform, serta jenis aplikasi yang dikerjakan menggunakan konfigurasi Kilo ini, termasuk Flutter, React Native Expo, Android Native, iOS, web, desktop, backend, dan library.

## Aturan wajib

1. **Kilo dilarang menjalankan build aplikasi secara lokal.** Larangan berlaku untuk build debug, profile, release, development build, production build, maupun build artefak lainnya.
2. Jangan menjalankan perintah yang mengompilasi, membundel, memaketkan, atau menghasilkan artefak aplikasi secara lokal. Contohnya termasuk, tetapi tidak terbatas pada:
   - Flutter/Dart: `flutter build`, perintah compile, atau script build aplikasi.
   - Android Native: `./gradlew assemble*`, `./gradlew bundle*`, `gradle assemble*`, dan perintah kompilasi/packaging Android lainnya.
   - React Native/Expo: `npx expo run:android`, `npx expo run:ios`, `npx expo export`, `eas build --local`, dan script build/bundle aplikasi.
   - iOS: `xcodebuild`, archive, export, atau perintah packaging aplikasi.
   - Web/desktop/backend: script build yang menghasilkan bundle, executable, installer, image, atau artefak deployment.
3. Jangan menjalankan script, task IDE, ekstensi, atau command tidak langsung yang di dalamnya memicu build lokal. Periksa isi script terlebih dahulu jika efeknya belum jelas.
4. **Kilo juga dilarang memulai atau memicu build GitHub Actions.** Jangan menjalankan `gh workflow run`, mengirim event `workflow_dispatch` melalui API, menggunakan GitHub Actions connector untuk menjalankan workflow, atau memicu build dengan push/commit otomatis.
5. **Hanya pengguna yang boleh memulai build, secara manual melalui halaman GitHub Actions.** Kilo tidak boleh mengambil alih tindakan tersebut, sekalipun workflow sudah tersedia atau perintah pemicunya diketahui.
6. Jangan melakukan build lokal hanya untuk memastikan perubahan berhasil. Selesaikan pekerjaan melalui pemeriksaan non-build yang aman, lalu serahkan proses build kepada pengguna.
7. Jika perintah diragukan apakah akan melakukan kompilasi, bundling, packaging, atau memicu workflow, jangan jalankan. Periksa dokumentasi/script atau tanyakan kepada pengguna bila tindakan tersebut memang diperlukan.
8. Jangan mengubah file workflow GitHub Actions atau konfigurasi build hanya untuk mengatasi kegagalan build tanpa permintaan eksplisit pengguna. Jika pengguna meminta perubahan workflow, perubahan file boleh dikerjakan, tetapi Kilo tetap tidak boleh menjalankan workflow tersebut.

## Pemeriksaan yang diperbolehkan

Kilo tetap boleh melakukan pemeriksaan yang tidak membangun atau memaketkan aplikasi, selama sesuai dengan aturan proyek dan tidak membebani Cloud Shell, misalnya:

- Analisis statis: `flutter analyze` atau `dart analyze`.
- Lint: `npx eslint` atau linter setara.
- Pemeriksaan tipe tanpa output build: `npx tsc --noEmit`.
- Format/check format tanpa menghasilkan artefak build.
- Membaca dan menganalisis source code, dependency, konfigurasi, log, serta file workflow GitHub Actions.

Perintah pengujian hanya boleh dijalankan setelah dipastikan tidak memicu build/packaging aplikasi atau proses berat yang tidak sesuai dengan kapasitas Cloud Shell. Jangan menganggap semua script bernama `test`, `check`, atau `verify` otomatis aman.

## Alur kerja wajib

1. Kerjakan perubahan kode dan konfigurasi sesuai instruksi pengguna.
2. Jalankan hanya pemeriksaan statis/non-build yang relevan dan aman.
3. Laporkan pemeriksaan yang berhasil, gagal, atau tidak dijalankan.
4. Jangan memulai build lokal maupun workflow GitHub Actions.
5. Berhenti dan serahkan tahap build kepada pengguna. Pengguna akan membuka repository di GitHub, memilih workflow yang diperlukan, lalu menjalankannya sendiri dari halaman Actions.

## Pelaporan

Pada akhir pekerjaan yang biasanya membutuhkan build, nyatakan dengan jelas bahwa:

- Tidak ada build lokal yang dijalankan.
- Kilo tidak memicu GitHub Actions.
- Pemeriksaan non-build apa saja yang sudah dilakukan.
- Build harus dimulai sendiri oleh pengguna melalui GitHub Actions.

Jangan mengklaim aplikasi berhasil dibuild atau artefak berhasil dibuat jika pengguna belum menjalankan workflow dan hasilnya belum diverifikasi.
