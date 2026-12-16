# Aturan Build Hanya Melalui GitHub Actions

## Tujuan

Mencegah Kilo Code menghabiskan resource Google Cloud Shell yang terbatas untuk proses build aplikasi. Build aplikasi dilakukan melalui GitHub Actions atau layanan build cloud yang memang digunakan proyek.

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
4. **Kilo dilarang memulai atau mengendalikan workflow secara langsung.** Jangan menjalankan `gh workflow run`, mengirim event `workflow_dispatch` melalui API, memakai connector untuk menjalankan workflow, melakukan rerun, atau membatalkan workflow.
5. **Commit atau push yang secara eksplisit diminta pengguna boleh dilakukan sesuai aturan persetujuan Git.** Jika commit/push tersebut secara otomatis memicu workflow berdasarkan konfigurasi GitHub Actions, pemicu otomatis itu merupakan efek samping dari tindakan Git yang disetujui, bukan tindakan menjalankan workflow secara langsung. Jangan meminta persetujuan ulang hanya karena efek samping tersebut, tetapi beri tahu pengguna workflow mana yang berpotensi berjalan jika pemicunya sudah dapat diverifikasi. Aturan ini tidak memberi izin untuk push, merge, atau tindakan Git lain yang belum diminta.
6. Pengguna tetap menentukan kapan build perlu dimulai. Workflow yang berjalan otomatis akibat commit/push yang diminta pengguna tidak dianggap sebagai build yang dimulai secara manual oleh Kilo.
7. Jangan melakukan build lokal hanya untuk memastikan perubahan berhasil. Selesaikan pekerjaan melalui pemeriksaan non-build yang aman.
8. Jika perintah diragukan apakah akan melakukan kompilasi, bundling, packaging, atau menjalankan workflow secara langsung, jangan jalankan. Periksa dokumentasi/script atau tanyakan kepada pengguna bila tindakan tersebut memang diperlukan.
9. Jangan mengubah file workflow GitHub Actions atau konfigurasi build hanya untuk mengatasi kegagalan build tanpa permintaan eksplisit pengguna. Jika pengguna meminta perubahan workflow, perubahan file boleh dikerjakan, tetapi Kilo tetap tidak boleh menjalankan workflow tersebut.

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
3. Jika pengguna meminta commit atau push, periksa target branch, perubahan, dan konfigurasi trigger workflow; lakukan hanya tindakan Git yang diminta.
4. Laporkan pemeriksaan yang berhasil, gagal, atau tidak dijalankan, serta workflow otomatis yang terpicu jika diketahui.
5. Jangan memulai, rerun, atau membatalkan workflow secara langsung.

## Pelaporan

Pada akhir pekerjaan yang biasanya membutuhkan build, nyatakan dengan jelas bahwa:

- Tidak ada build lokal yang dijalankan.
- Apakah workflow berjalan otomatis akibat commit/push atau tidak; jangan mengklaim status run tanpa memeriksa GitHub Actions.
- Pemeriksaan non-build apa saja yang sudah dilakukan.
- Build yang belum dijalankan tetap perlu dimulai oleh pengguna melalui mekanisme workflow yang tersedia.

Jangan mengklaim aplikasi berhasil dibuild atau artefak berhasil dibuat jika hasil workflow belum diverifikasi.
