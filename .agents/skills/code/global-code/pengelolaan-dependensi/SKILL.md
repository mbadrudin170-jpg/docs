---
name: pengelolaan-dependensi
description: Gunakan saat mengelola dependency Flutter/Dart, React Native Expo, atau ekosistem lain; khusus Expo, lakukan perubahan melalui terminal tanpa mengurutkan daftar package secara manual.
---

# Pengelolaan Dependensi

## Tujuan

Mengelola dependency proyek secara konsisten dan kompatibel dengan SDK, framework, platform, serta package manager yang benar-benar digunakan. Skill ini berlaku lintas repository dan teknologi, dengan panduan khusus untuk Flutter/Dart dan React Native Expo.

## Cakupan

Skill ini menangani:

- Penambahan, pembaruan, penghapusan, dan pemeriksaan dependency.
- Penempatan dependency runtime, development, peer, dan optional pada manifest yang tepat.
- Sinkronisasi manifest dengan lockfile.
- Kompatibilitas versi dependency terhadap SDK, framework, platform, dan dependency lain.
- Dependency generator kode, plugin, serta package yang memerlukan konfigurasi native.
- Pemeriksaan dependency langsung dan dependency transitif.

Gunakan skill pencarian paket yang sesuai ketika pengguna masih meminta menemukan atau membandingkan kandidat package. Setelah package dipilih, gunakan skill ini untuk mengelola manifest dan lockfile proyek.

## Pemeriksaan wajib sebelum mengubah

1. Identifikasi root aplikasi/package yang benar. Pada monorepo atau workspace, jangan otomatis mengubah manifest di root jika dependency milik subproyek.
2. Baca README, instruksi agent, memori, dan aturan yang berlaku pada repository.
3. Periksa manifest dan lockfile yang sudah ada. Jangan mengasumsikan nama file atau package manager.
4. Identifikasi SDK, framework, versi runtime, target platform, dan batasan versi proyek.
5. Periksa apakah package sudah menjadi dependency langsung atau transitif sebelum menambahkannya.
6. Periksa pola pengelompokan dan format dependency yang sudah dipakai proyek. Khusus Expo, jangan jadikan pengurutan dependency sebagai prasyarat; daftar package tidak perlu diurutkan manual.
7. Untuk package baru, verifikasi dokumentasi resmi, kompatibilitas, status pemeliharaan, rilis terakhir, lisensi, dan kebutuhan native bila relevan.
8. Sesuai preferensi pengguna, jangan menambahkan package baru yang pembaruan/rilis terakhirnya sudah lebih dari 3 tahun. Verifikasi tanggalnya dari sumber yang dapat dipercaya. Pengecualian hanya jika pengguna secara eksplisit menyetujuinya. Jangan menghapus dependency lama hanya karena aturan umur ini tanpa permintaan pengguna.
9. Jangan menambahkan dependency hanya karena terlihat populer. Pastikan ada kebutuhan nyata dan tidak ada kemampuan bawaan proyek yang sudah mencukupi.

Jika informasi versi atau kompatibilitas belum dapat diverifikasi, jangan menebak. Laporkan data yang belum tersedia sebelum mengubah dependency terkait.

## Langkah pengelolaan umum

1. Tentukan package yang dibutuhkan dan fungsi yang akan menggunakannya.
2. Tentukan kategori dependency yang benar:
   - Runtime: diperlukan ketika aplikasi berjalan.
   - Development: hanya diperlukan untuk tooling, lint, test, type checking, atau code generation.
   - Peer: diperlukan agar package dapat terintegrasi dengan lingkungan pemakainya.
   - Optional: hanya diperlukan pada fitur atau kondisi tertentu.
3. Pastikan versi package cocok dengan batas SDK/runtime dan dependency lain.
4. Gunakan package manager yang sudah dipakai repository. Jangan mengganti package manager hanya demi menambahkan satu package.
5. Gunakan perintah resmi package manager untuk mengubah manifest dan lockfile. Jangan mengedit lockfile secara manual.
6. Pertahankan gaya manifest proyek dan jangan mengurutkan ulang daftar dependency tanpa kebutuhan. Khusus Expo, tidak perlu mengurutkan atau mengelompokkan entri package secara manual; biarkan perintah instalasi melalui terminal memperbarui manifest dan lockfile.
7. Setelah perubahan, periksa manifest dan lockfile, lalu jalankan pemeriksaan resolusi atau validasi non-build yang relevan dan aman.
8. Laporkan dependency yang berubah, alasan pemilihan, kompatibilitas, file yang berubah, serta pemeriksaan yang berhasil atau belum dilakukan.

## Flutter dan Dart

### File utama

- `pubspec.yaml`: manifest dependency, batas SDK, metadata, asset, dan konfigurasi package.
- `pubspec.lock`: versi dependency yang benar-benar terselesaikan.

### Aturan

1. Periksa bagian `environment`, `dependencies`, `dev_dependencies`, `dependency_overrides`, serta dependency berbasis SDK, Git, atau path.
2. Gunakan perintah berikut untuk mengelola package:
   - Runtime: `flutter pub add nama_paket`
   - Development: `flutter pub add --dev nama_paket`
   - Menghapus: `flutter pub remove nama_paket`
   - Mengambil dan menyelesaikan dependency: `flutter pub get`
   - Memeriksa versi yang tersedia: `flutter pub outdated`
3. Utamakan `flutter pub add` agar Pub memilih versi stabil yang cocok dengan batas SDK dan dependency proyek. Jangan menulis versi secara manual kecuali ada alasan kompatibilitas yang terverifikasi atau pengguna meminta versi tertentu.
4. Untuk package yang disediakan Flutter SDK, gunakan deklarasi SDK yang benar: letakkan `flutter` pada `dependencies` dengan properti `sdk: flutter`. Jangan memperlakukannya seperti package pub.dev biasa.
5. Letakkan anotasi yang digunakan aplikasi pada `dependencies`, sedangkan generator dan tooling code generation pada `dev_dependencies`. Contohnya, package anotasi dan generator Freezed/Riverpod berada pada kategori berbeda sesuai fungsi masing-masing.
6. Jika proyek memakai code generation, periksa konfigurasi dan versi generator sebelum menjalankannya. Jalankan generator seperti `dart run build_runner build` hanya jika memang diperlukan oleh perubahan dan diizinkan oleh aturan proyek. Code generation bukan alasan untuk menjalankan build aplikasi.
7. Untuk aplikasi, pertahankan `pubspec.lock` agar resolusi dependency konsisten antar mesin dan CI. Untuk package/library yang dipublikasikan, ikuti kebijakan lockfile Dart/Flutter yang sesuai dengan tipe repository.
8. Jangan menjalankan `flutter pub upgrade` untuk seluruh dependency tanpa permintaan atau alasan yang jelas karena dapat mengubah banyak versi sekaligus.

## React Native Expo

### File utama

- `package.json`: manifest package, script, metadata, dan konfigurasi Expo.
- Lockfile sesuai package manager: `package-lock.json`, `yarn.lock`, `pnpm-lock.yaml`, `bun.lock`, atau `bun.lockb`.
- `app.json` atau `app.config.*`: konfigurasi aplikasi dan plugin jika diperlukan.

### Menentukan package manager

1. Periksa field `packageManager` pada `package.json`, lockfile, README, dan workflow CI.
2. Gunakan satu package manager yang konsisten.
3. Jika ditemukan beberapa lockfile aktif atau petunjuk yang saling bertentangan, jangan memilih secara acak. Laporkan konflik dan tentukan sumber kebenaran berdasarkan konfigurasi proyek.
4. Jangan membuat lockfile baru dari package manager lain hanya untuk menyelesaikan penambahan dependency.

### Aturan wajib: semua perubahan package melalui terminal

1. **Dilarang menambahkan, mengganti versi, atau menghapus package secara manual dengan mengetik/mengubah entri `dependencies` atau `devDependencies` di `package.json`.** Jangan menggunakan editor file untuk mengubah daftar package tersebut.
2. Semua perubahan dependency proyek Expo wajib dilakukan melalui terminal dari root aplikasi yang benar dengan perintah CLI/package manager. Tujuannya agar Expo CLI dapat memilih atau memvalidasi versi yang sesuai dengan SDK Expo dan package manager proyek.
3. Untuk menambahkan package runtime atau library yang digunakan aplikasi, wajib utamakan:
   - `npx expo install nama_paket`
   - Beberapa package sekaligus: `npx expo install paket_satu paket_dua`
4. Untuk menambahkan package development, tetap jalankan melalui terminal dan gunakan `npx expo install nama_paket -- --save-dev` pada proyek npm. Jika proyek memakai Yarn, pnpm, atau Bun, gunakan pemisah argumen dan flag development yang sesuai dengan package manager tersebut. Jangan menulis entri dev dependency secara manual.
5. Untuk menghapus package, gunakan perintah uninstall/remove melalui package manager yang terdeteksi, misalnya `npm uninstall nama_paket`, `yarn remove nama_paket`, `pnpm remove nama_paket`, atau `bun remove nama_paket`. Jangan menghapus entri dependency secara manual dari `package.json`.
6. Untuk memasang versi package tertentu atau memperbarui package, gunakan perintah terminal yang tetap melewati Expo CLI jika package merupakan dependency aplikasi, lalu jalankan pemeriksaan kompatibilitas. Jangan mengganti angka versi di `package.json` secara manual.
7. Expo CLI mendeteksi package manager dari lockfile dan mendukung npm, Yarn, pnpm, serta Bun. Pastikan hanya package manager yang memang dipakai proyek yang digunakan; jangan membuat lockfile kedua.
8. `npx expo install` direkomendasikan Expo sebagai pengganti langsung `npm install` atau `yarn add` untuk library proyek karena CLI dapat memilih versi yang kompatibel bila tersedia dan memberi peringatan tentang ketidakcocokan yang diketahui.
9. Pengecualian: perubahan field `package.json` yang bukan daftar dependency (misalnya `scripts`, metadata, atau konfigurasi `expo.install.exclude`) boleh dilakukan melalui editor jika memang diperlukan. Pengecualian ini **tidak** membolehkan pengeditan manual `dependencies` atau `devDependencies`.
10. Jangan mengubah versi `expo`, `react`, atau `react-native` secara terpisah tanpa memeriksa matriks kompatibilitas SDK Expo yang sedang digunakan.
11. **Jangan mengurutkan atau mengelompokkan entri `dependencies`/`devDependencies` secara manual**, baik alfabetis maupun berdasarkan kategori. Jalankan perintah instalasi Expo melalui terminal untuk package yang dibutuhkan; Expo CLI memilih atau memvalidasi versi yang sesuai, sedangkan package manager memperbarui manifest, lockfile, dan resolusi dependency. Jangan merapikan urutan daftar setelah instalasi.

### Pemeriksaan kompatibilitas Expo

1. Periksa versi Expo SDK dari dependency `expo` di `package.json` dan cocokkan dengan versi `react`, `react-native`, serta package Expo terkait.
2. Gunakan `npx expo install --check` untuk memeriksa package yang versinya tidak sesuai rekomendasi SDK. Perintah ini hanya memeriksa dan melaporkan ketidaksesuaian.
3. Gunakan `npx expo install --fix` hanya jika pengguna meminta perbaikan versi atau perubahan yang diperlukan sudah dijelaskan dan disetujui. Periksa perubahan manifest dan lockfile setelahnya.
4. Baca petunjuk package mengenai platform Android/iOS, dukungan Expo Go atau development build, config plugin, izin, minimum OS, New Architecture, autolinking, serta konfigurasi native lainnya.
5. Jika package menambahkan kode native atau mengubah konfigurasi native, jelaskan bahwa APK perlu dibangun ulang agar perubahan native masuk ke aplikasi. Jangan menjalankan build lokal dan jangan memicu GitHub Actions; pengguna sendiri yang memulai build melalui halaman GitHub Actions.
6. Jangan menganggap package berhasil digunakan hanya karena berhasil ditulis ke `package.json`. Pastikan versi dan integrasinya sesuai dengan kebutuhan proyek.

## Ekosistem lain

Jika proyek tidak menggunakan Flutter atau Expo:

1. Identifikasi manifest dan lockfile dari bahasa atau package manager yang benar-benar dipakai, misalnya `Cargo.toml`, `go.mod`, `requirements.txt`, `pyproject.toml`, atau format lain.
2. Gunakan dokumentasi resmi package manager tersebut untuk menentukan perintah dan aturan resolusi dependency.
3. Pertahankan prosedur umum pada skill ini: periksa versi runtime/SDK, kategori dependency, kompatibilitas, lockfile, serta kebutuhan platform.
4. Jangan menerapkan perintah Flutter atau Expo pada proyek yang tidak menggunakan ekosistem tersebut.

## Verifikasi dan batas operasional

- Baca ulang manifest dan lockfile setelah perubahan.
- Pastikan hanya package yang diminta atau diperlukan yang berubah.
- Periksa diff untuk memastikan tidak ada pembaruan massal yang tidak disengaja.
- Jalankan pemeriksaan resolusi, lint, type-check, atau analisis statis yang sesuai jika aman dan diizinkan.
- Sebelum menjalankan perintah instalasi, periksa apakah script lifecycle seperti `preinstall`, `install`, atau `postinstall` dapat memicu kompilasi/build yang dilarang atau tindakan yang tidak diinginkan.
- Jangan menjalankan build aplikasi lokal, emulator, development build, bundling, atau packaging.
- Jangan memicu workflow GitHub Actions. Hanya pengguna yang menjalankan build secara manual.
- Jangan commit, push, merge, atau berpindah branch kecuali diminta secara eksplisit.

## Pemicu penggunaan

Gunakan skill ini saat:

- Pengguna meminta menambah, memperbarui, menghapus, atau memeriksa dependency.
- Import package belum tersedia pada manifest.
- Muncul error package tidak ditemukan atau versi tidak kompatibel.
- Lockfile tidak sesuai dengan manifest atau package manager.
- Proyek Flutter perlu mengelola `pubspec.yaml` atau `pubspec.lock`.
- Proyek React Native Expo perlu mengelola `package.json`, package Expo, atau lockfile.
- Dependency membutuhkan generator, config plugin, izin, atau konfigurasi native.

## Yang tidak dilakukan

- Jangan mengubah dependency tanpa kebutuhan yang jelas.
- Jangan memasang package berdasarkan tebakan atau popularitas saja.
- Jangan mencampur package manager atau membuat beberapa lockfile aktif.
- Jangan mengedit lockfile secara manual.
- Jangan memperbarui semua dependency tanpa permintaan.
- Jangan menghapus dependency yang sudah ada tanpa permintaan atau bukti bahwa dependency tersebut memang harus dihapus.
- Jangan mengubah source code fitur di luar kebutuhan integrasi dependency.
- Jangan menjalankan build lokal atau memicu GitHub Actions.
- Jangan commit atau push otomatis.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam penjelasan dan isi skill.
2. Baca manifest, lockfile, konfigurasi SDK/runtime, dan aturan repository sebelum mengubah dependency.
3. Gunakan package manager yang sudah dipakai proyek.
4. Verifikasi kompatibilitas dependency berdasarkan versi SDK/framework aktual, bukan versi terbaru secara umum.
5. Untuk proyek Flutter, utamakan `flutter pub add` dan letakkan dependency pada kategori yang tepat.
6. Untuk proyek Expo, lakukan penambahan atau pembaruan package melalui `npx expo install` dan penghapusan melalui perintah package manager di terminal. Jangan mengurutkan daftar dependency secara manual.
7. Jangan mengubah lockfile secara manual.
8. Pertahankan dependency yang tidak terkait dan hindari pembaruan massal.
9. Periksa kebutuhan integrasi native dan beri tahu pengguna bila perlu rebuild.
10. Patuhi aturan build: tidak ada build lokal dan tidak ada pemicu GitHub Actions.
11. Jangan commit, push, atau menghapus/mengganti dependency tanpa izin yang sesuai.
12. Laporkan perubahan dan keterbatasan verifikasi secara akurat.

## Referensi resmi

### Flutter dan Dart

- [Pengelolaan dependency Flutter/Dart](https://docs.flutter.dev/packages-and-plugins/dependency-management)
- [Perintah dart pub add](https://dart.dev/tools/pub/cmd/pub-add)
- [Referensi pubspec Flutter](https://docs.flutter.dev/tools/pubspec)

### React Native Expo

- [Menggunakan library pada Expo dan React Native](https://docs.expo.dev/workflow/using-libraries/)
- [Perintah Expo CLI dan pemeriksaan versi package](https://docs.expo.dev/more/expo-cli/)
- [Referensi package.json Expo](https://docs.expo.dev/versions/latest/config/package-json/)
