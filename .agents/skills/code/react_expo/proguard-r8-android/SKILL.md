---
name: proguard-r8-android
description: Gunakan saat perlu mengaktifkan atau memeriksa ProGuard/R8 (minify, shrinkResources, aturan keep), Gradle build cache, dan core library desugaring pada build Android proyek Expo CNG, termasuk penerapan persisten melalui plugin config, aturan keep modul native/extractor, dan invalidasi cache Gradle di GitHub Actions.
---

# Proguard R8 Android

## Tujuan

Menstandarkan cara mengaktifkan ProGuard/R8 pada build release Android proyek React Native Expo yang memakai Continuous Native Generation (CNG), agar pengaturan:

- aktif secara eksplisit dan persisten melewati proses `expo prebuild` (bukan hanya disimpan sementara di folder `android/` hasil generate),
- hanya menyentuh `buildType release` (build debug/development tidak terpengaruh),
- tidak mematahkan modul native Expo maupun library yang diakses runtime melalui refleksi/registrasi nama,
- terinvalidasi dengan benar pada cache Gradle CI saat aturan berubah.

R8 mengecilkan, mengoptimalkan, dan meng-obfuscate kode Java/Kotlin pada build release. Template Expo/RN versi terbaru umumnya sudah memasang `proguard-android-optimize.txt` + `proguard-rules.pro` pada `buildType release` dan mengaktifkan minify melalui properti Gradle — template proyek yang benar-benar terpasang wajib diperiksa terlebih dahulu, jangan berasumsi dari ingatan versi lain.

## Format yang dipakai

File yang dihasilkan/diubah oleh pola ini:

1. **Plugin config Expo** — misalnya `plugins/withProguardR8.js` (CommonJS), memakai `withGradleProperties` dan `withDangerousMod` dari `@expo/config-plugins` yang sudah tersedia sebagai dependensi Expo di lockfile, tanpa menambah paket baru.
2. **Registrasi plugin** — satu entri path relatif pada array `plugins` di `app.json`, misalnya `"./plugins/withProguardR8"`. Plugin config dan Expo local module adalah dua mekanisme berbeda: file plugin seperti ini tidak boleh didaftarkan sebagai native module, dan direktori local module tidak boleh didaftarkan sebagai config plugin.
3. **Properti Gradle hasil prebuild** — pada `android/gradle.properties` hasil generate:
   - `android.enableMinifyInReleaseBuilds=true`
   - `android.enableShrinkResourcesInReleaseBuilds=true` (opsional, lihat risiko di bagian Kegagalan umum)
   - `org.gradle.caching=true` — mengaktifkan local build cache Gradle agar hasil task dapat dipakai ulang antar-build dan ikut tercakup cache CI `~/.gradle/caches` (lihat bagian Desugaring dan cache di bawah)
4. **Blok aturan keep proyek** — disisipkan plugin ke `android/app/proguard-rules.pro` hasil prebuild, dibatasi penanda awal/akhir agar idempoten (tidak dobel saat prebuild dijalankan ulang).
5. **Cache key workflow release** — `hashFiles` pada step cache Gradle menyertakan `app.json`, file plugin, `android/gradle.properties`, dan `android/app/proguard-rules.pro` di samping lockfile dan file Gradle yang sudah ada.

Contoh implementasi nyata yang sudah terpasang dan terverifikasi pada proyek ini: `plugins/withProguardR8.js` (fungsi plugin di `plugins/withProguardR8.js:57`, penetapan properti di `plugins/withProguardR8.js:59`, penyisipan aturan di `plugins/withProguardR8.js:73`), terdaftar di `app.json:55`, dengan cache key di `.github/workflows/release.yml:81`. Plugin desugaring pendampingnya di `plugins/withDesugaring.js:34`, terdaftar di `app.json:56`.

## Pola

Prinsip plugin: tetapkan properti Gradle dengan mengganti nilai properti lama bila sudah ada (bukan menambah baris duplikat), lalu sisipkan blok keep hanya bila penanda belum ada.

```js
const fs = require('fs');
const path = require('path');
const {
  withDangerousMod,
  withGradleProperties,
} = require('@expo/config-plugins');

const PENANDA_AWAL = '# === atur-proguard-r8:nama-proyek ===';
const PENANDA_AKHIR = '# === akhir atur-proguard-r8:nama-proyek ===';

const ATURAN_TAMBAHAN = [
  PENANDA_AWAL,
  '# Alasan keep ini ditulis sebagai komentar langsung di atas aturannya.',
  '-keep class com.example.modullokal.ModulLokal { *; }',
  PENANDA_AKHIR,
  '',
].join(String.fromCharCode(10));

function tetapkanPropertiGradle(daftarProperti, kunci, nilai) {
  const propertiLama = daftarProperti.find(
    (item) => item.type === 'property' && item.key === kunci
  );
  if (propertiLama) {
    propertiLama.value = nilai;
  } else {
    daftarProperti.push({ type: 'property', key: kunci, value: nilai });
  }
}

function withProguardR8(config) {
  config = withGradleProperties(config, (configMod) => {
    tetapkanPropertiGradle(
      configMod.modResults,
      'android.enableMinifyInReleaseBuilds',
      'true'
    );
    tetapkanPropertiGradle(
      configMod.modResults,
      'android.enableShrinkResourcesInReleaseBuilds',
      'true'
    );
    tetapkanPropertiGradle(configMod.modResults, 'org.gradle.caching', 'true');
    return configMod;
  });

  config = withDangerousMod(config, [
    'android',
    async (configMod) => {
      const berkasAturan = path.join(
        configMod.modRequest.projectRoot,
        'android',
        'app',
        'proguard-rules.pro'
      );
      const isiLama = fs.existsSync(berkasAturan)
        ? await fs.promises.readFile(berkasAturan, 'utf8')
        : '';
      if (!isiLama.includes(PENANDA_AWAL)) {
        const akhirBaris = String.fromCharCode(10);
        const pemisah =
          isiLama.endsWith(akhirBaris) || isiLama === '' ? '' : akhirBaris;
        await fs.promises.writeFile(
          berkasAturan,
          isiLama + pemisah + ATURAN_TAMBAHAN,
          'utf8'
        );
      }
      return configMod;
    },
  ]);

  return config;
}

module.exports = withProguardR8;
```

Bentuk item properti Gradle pada `modResults` mengikuti tipe `@expo/config-plugins` versi terpasang (`{ type: 'property', key, value }`); periksa deklarasi tipe paket tersebut sebelum memakai helper lain, jangan menebak bentuk datanya.

## Langkah

1. **Identifikasi proyek dari file nyata, bukan dugaan.** Periksa `package.json` (versi Expo), `app.json`/`app.config.*`, dan pastikan proyek CNG (`android/` tidak dikomit/di-ignore). Baca aturan repository dan skill terkait (`penyiapan-workflow-android`, `expo-modules-native-integration`) sebelum mengubah apa pun.
2. **Periksa template hasil prebuild dari versi terpasang.** Jalankan prebuild hanya sebagai inspeksi code-generation bila diperlukan (`CI=1 npx expo prebuild --platform android --no-install`): periksa `android/gradle.properties` (nilai `android.enableMinifyInReleaseBuilds` dan ada/tidaknya `android.enableShrinkResourcesInReleaseBuilds`), blok `release` pada `android/app/build.gradle` (kaitan `minifyEnabled`/`shrinkResources`/`proguardFiles` ke properti tersebut), dan isi `android/app/proguard-rules.pro` hasil generate. Hapus folder `android/` hasil inspeksi setelah selesai. Prebuild inspeksi bukan build APK: dilarang melanjutkan ke Gradle (`assemble*`), `expo run:*`, atau export secara lokal.
3. **Inventarisasi aturan yang sudah ada.** Periksa `consumerProguardFiles` pada library yang dipakai (mis. `expo`, `expo-modules-core`, `react-native-track-player`, `expo-image`) dan aturan template pada file hasil prebuild. Aturan consumer library ikut tergabung ke build aplikasi; jangan menduplikasikannya di aturan proyek dan jangan menambahkan keep menyeluruh (`-keep class ** { *; }`) tanpa bukti kebutuhan.
4. **Tulis plugin config** mengikuti pola di atas dengan penamaan variabel/identifier baru berbahasa Indonesia (kecuali nama resmi API Expo seperti `withGradleProperties`, `withDangerousMod`, `modResults`, `modRequest`). Daftarkan plugin pada array `plugins` di `app.json` dengan path relatif. Jangan menambah dependensi npm baru hanya untuk ini; `@expo/config-plugins` sudah menjadi bagian dari pohon dependensi Expo — verifikasi keberadaannya di lockfile sebelum mengimpornya.
5. **Tulis aturan keep proyek seperlunya.** Pola yang terbukti perlu dipertimbangkan:
   - Modul native lokal Expo: keep eksplisit kelas modulnya (tanpa `allowobfuscation`). Aturan consumer `expo-modules-core` memang men-keep anggota kelas `Module`, tetapi mengizinkan nama kelasnya ter-obfuscation; modul lokal yang dimuat melalui registrasi nama (`META-INF/services`, daftar paket hasil autolinking) dipertahankan namanya secara eksplisit. Contoh terpasang: `-keep class expo.modules.albumart.AlbumArtModule` dan `-keep class expo.modules.newpipeyt.NewPipeYtModule` di `plugins/withProguardR8.js:34` dan `plugins/withProguardR8.js:36`.
   - Setelah modul lokal baru ditambahkan, periksa daftar keep proyek terhadap seluruh modul lokal yang terdaftar di `expo-module.config.json` dan kontrakan dengan daftar di plugin R8; modul yang tertinggal dari daftar keep akan hilang hanya pada build release (nama kelasnya ter-obfuscation sehingga pencocokan nama oleh runtime gagal), tetapi tetap muncul pada build debug. Bukti perangkat terverifikasi: modul equalizer lokal pada proyek ini tidak ditemukan pada build release dan muncul kembali setelah minify/shrink dimatikan sementara untuk perbandingan, yang membuktikan penyebabnya obfuscation nama kelas — bukan cacat pada modulnya — dan perbaikannya adalah satu aturan keep eksplisit `-keep class expo.modules.equalizersistem.EqualizerSistemModule { *; }` pada `plugins/withProguardR8.js:38` dengan alasan yang sama seperti modul lokal lain; bukti runtime bahwa modul tetap ditemukan dengan minify menyala masih menunggu build release berikutnya yang dijalankan manual oleh pengguna.
   - Library yang menjalankan JavaScript/script terbenam dan mendaftarkan service secara tidak langsung (mis. NewPipeExtractor menjalankan Rhino untuk halaman pemain): pertahankan nama kelasnya dengan alasan tertulis di atas aturannya (`-keep class org.schabi.newpipe.extractor.**` dan `-keep class org.mozilla.javascript.**` di `plugins/withProguardR8.js:40`). Keep selebar paket library hanya justified bila pendaftaran/refleksi memang bergantung nama kelas dan dibuktikan dari kode library atau kegagalan runtime — bukan tebakan.
   - Kelas yang benar-benar diakses via refleksi/JNI oleh library tertentu: hanya bila ada bukti dari dokumentasi library, kode library terpasang, atau kegagalan runtime yang dapat direproduksi — bukan tebakan.
   - Library Java desktop yang dipakai sebagai dependensi (mis. mesin JavaScript Rhino bawaan NewPipeExtractor): kelasnya merujuk API JDK yang memang tidak ada di Android, misalnya `java.beans`, `javax.script`, dan `jdk.dynalink`. Aturan keep saja tidak cukup: keep mempertahankan referensi, lalu R8 menggagalkan build release dengan `Missing classes detected while running R8` dan menunjuk berkas missing_rules hasil generate. Perbaikannya menambahkan aturan dontwarn per paket JDK yang hilang persis dari daftar missing_rules tersebut, dengan komentar alasan di atasnya. Risikonya: bila jalur kode yang menyentuh kelas JDK itu benar-benar dijalankan di perangkat, risikonya `NoClassDefFoundError`; nilai risikonya dari jalur yang benar-benar dipakai aplikasi (mis. ekstraksi stream, bukan script engine), bukan dari daftar kelasnya saja.
   - Sertakan komentar alasan teknis langsung di atas setiap aturan keep.
6. **Perbarui cache key workflow release** bila workflow memakai `actions/cache` untuk Gradle: masukkan file sumber konfigurasi R8 (`app.json`, semua file plugin build yang memengaruhi `build.gradle`/`gradle.properties` hasil prebuild — termasuk plugin desugaring pendamping bila ada) dan file hasil prebuild yang memengaruhinya (`android/gradle.properties`, `android/app/proguard-rules.pro`) ke dalam `hashFiles`, di samping lockfile dan file Gradle existing. Cache key yang tidak memuat file-file ini dapat memulihkan cache lama yang tidak selaras dengan aturan baru. Catatan status repo ini: cache key Gradle release di `.github/workflows/release.yml:81` dan debug di `.github/workflows/android-debug.yml:90` sudah memuat `plugins/withProguardR8.js` tetapi belum memuat `plugins/withDesugaring.js` — perubahan plugin desugaring tidak menginvalidasi cache tersebut sampai hashFiles-nya dilengkapi atas instruksi pengguna.
7. **Verifikasi tanpa build APK** (detail di bagian Verifikasi).
8. **Catat keputusan** pada `MEMORI.md` proyek: properti yang diaktifkan, isi keep proyek, cara plugin diterapkan, dan status pengujian runtime yang masih menunggu workflow dijalankan pengguna.

## Plugin desugaring pendamping (core library desugaring)

Temuan `NoSuchMethodError` pada API Java yang lebih baru dari API perangkat (mis. `URLEncoder.encode(String, Charset)`, Java 10/API 33, dipanggil library seperti NewPipeExtractor) pada perangkat API < 33 diselesaikan dengan **core library desugaring** — bukan dengan keep rules. Pola persistennya sejajar plugin R8 di atas:

1. **Plugin config terpisah** (contoh terpasang `plugins/withDesugaring.js:34`, terdaftar di `app.json:56`): `withDangerousMod` menyisipkan blok `compileOptions { coreLibraryDesugaringEnabled true }` setelah pembuka blok `android {` pada `android/app/build.gradle` hasil prebuild (template Expo SDK 58 tidak memiliki blok tersebut) dan dependensi `coreLibraryDesugaring("com.android.tools:desugar_jdk_libs_nio:2.1.5")`. Kedua penyisipan dicek keberadaannya (`includes`) sebelum diubah, dan penanda komentar pada `build.gradle` wajib bergaya Groovy (`//`) — komentar `#` membuat Gradle gagal parse.
2. **Varian `_nio` adalah pilihan pertama** untuk kasus `URLEncoder.encode(String, Charset)` karena pola yang sama dipakai Spotube pada versi extractor yang sama. Tangga cadangan bila varian `_nio` masih gagal di perangkat: varian standar `desugar_jdk_libs:2.1.5`, lalu — sebagai cadangan terakhir — fork extractor dan patch call site ke overload yang tersedia di API lama. Tangga ini adalah keputusan tercatat proyek; jangan melompat langsung ke fork.
3. **Cache Gradle**: `org.gradle.caching=true` (langkah 4 pola R8) membuat `caches/build-cache-1` ikut tercakup cache CI `~/.gradle/caches`. File plugin desugaring wajib masuk `hashFiles` cache key workflow yang menjalankan prebuild (lihat catatan status pada langkah 6).
4. Verifikasi plugin desugaring sama seperti plugin R8: `node --check`, prebuild inspeksi dua kali memastikan blok dan dependensi tepat satu kali, lalu hapus folder `android/` hasil inspeksi. Runtime di perangkat tetap belum terverifikasi sampai pengguna menjalankan workflow dan memasang APK baru.

## Pemicu penggunaan

- Pengguna meminta mengaktifkan/memeriksa ProGuard, R8, minify, obfuscation, atau shrink pada APK release Expo.
- APK release terasa terlalu besar dan perlu optimisasi R8.
- Muncul dugaan modul native hilang/rusak saat runtime setelah minify diaktifkan (diagnosis keep rules bersama skill `expo-modules-native-integration`).
- Perlu memastikan perubahan `android/` pada proyek CNG tidak hilang saat prebuild CI berikutnya.
- Perubahan aturan keep/properti Gradle perlu menginvalidasi cache Gradle workflow release.
- Muncul `NoSuchMethodError` runtime untuk API Java baru (mis. `URLEncoder.encode(String, Charset)`) hanya pada perangkat API < 33, atau perlu memeriksa plugin desugaring yang sudah terpasang.

## Yang tidak dilakukan

- Jangan mengedit folder `android/` hasil prebuild sebagai sumber perubahan permanen pada proyek CNG; perubahan tersebut hilang pada prebuild berikutnya. Sumber permanennya adalah config plugin (dan registrasi di `app.json`).
- Jangan menjalankan build APK/Gradle secara lokal (`gradlew assemble*`, `expo run:android`, `eas build --local`, `flutter build`) dan jangan memicu GitHub Actions; build hanya dijalankan pengguna sendiri melalui halaman Actions.
- Jangan berasumsi template proyek sama dengan template proyek/versi Expo lain. Nilai default minify/shrink dan isi aturan template wajib dibaca dari hasil prebuild versi terpasang.
- Jangan menambahkan keep menyeluruh untuk menutupi kegagalan tanpa diagnosis; keep terlalu lebar menonaktifkan manfaat R8 dan menyembunyikan akar masalah.
- Jangan menduplikasi aturan consumer milik library.
- Jangan mengubah identitas signing sebagai bagian dari pekerjaan R8 tanpa permintaan terpisah. Catatan: template Expo/RN umumnya menandatangani `buildType release` dengan debug keystore; itu masalah signing yang terpisah dari minify dan wajib dilaporkan apa adanya.
- Jangan menambahkan suppression linter atau melemahkan konfigurasi pemeriksaan untuk membuat validasi plugin tampak lolos.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill. Nama resmi API/package/tipe eksternal (mis. `withGradleProperties`, `withDangerousMod`, `minifyEnabled`) dipertahankan apa adanya.
2. Nama skill hanya huruf kecil, angka, dan tanda hubung; file wajib berada di `.agents/skills/<folder>/<nama-skill>/SKILL.md` dengan frontmatter `name` dan `description`, dan wajib terdaftar di `.agents/rules/skill_index/<folder>.md` dengan deskripsi yang sama persis dengan frontmatter.
3. Setiap variabel/identifier baru yang dibuat wajib berbahasa Indonesia yang alami, mengikuti konvensi bahasa pemrograman.
4. Pengaturan R8 pada proyek CNG wajib diterapkan melalui config plugin Expo yang terdaftar di `app.json`, bukan melalui edit manual folder `android/`.
5. Penyisipan aturan keep wajib idempoten: gunakan penanda awal/akhir dan periksa keberadaan penanda sebelum menyisipkan, agar prebuild berulang tidak menduplikasi blok.
6. Penetapan properti Gradle wajib mengganti nilai properti lama bila sudah ada, bukan menambah baris duplikat untuk kunci yang sama.
7. Sebelum menambah aturan keep, periksa dulu `consumerProguardFiles` library yang relevan pada versi terpasang (`node_modules/<library>/android/...`) dan aturan template hasil prebuild. Duplikasi aturan library dilarang.
8. Jangan mengarang versi Expo, AGP, Gradle, atau perilaku template. Ambil dari `package.json`, lockfile, deklarasi tipe `@expo/config-plugins` terpasang, dan hasil inspeksi prebuild.
9. Jangan menjalankan build aplikasi lokal dan jangan memicu workflow GitHub Actions. Prebuild lokal hanya boleh sebagai inspeksi code-generation (tanpa `--install` bila tidak perlu, tanpa Gradle), dan folder `android/` hasil inspeksi wajib dibersihkan setelahnya.
10. Jangan mengklaim APK release berfungsi hanya karena build sukses. Minify + shrinkResources wajib diuji runtime pada perangkat setelah pengguna menjalankan workflow release; laporkan status ini sebagai belum terverifikasi sampai pengujian tersebut dilakukan.
11. Jaga cache Gradle workflow release tetap selaras: setiap file sumber yang mengubah hasil R8 (plugin, `app.json`, `gradle.properties` hasil prebuild, `proguard-rules.pro` hasil prebuild) wajib masuk `hashFiles` cache key.
12. Setiap perubahan keep/properti wajib disertai alasan teknis tertulis (komentar pada blok aturan keep dan/atau entri `MEMORI.md`), bukan keep tanpa penjelasan.
13. Patuhi integritas linter: perbaiki penyebab diagnostic pada kode; dilarang suppression, pelemahan rule, atau perubahan konfigurasi pemeriksaan untuk menyembunyikan masalah.

## Verifikasi

Setelah menerapkan pola ini, verifikasi yang wajib dijalankan adalah pemeriksaan non-build:

1. **Sintaks plugin:** `node --check plugins/withProguardR8.js` harus lolos.
2. **Hasil prebuild:** jalankan prebuild inspeksi (dan ulangi satu kali) lalu periksa:
   - `android/gradle.properties` memuat `android.enableMinifyInReleaseBuilds=true` dan, bila shrink diaktifkan, `android.enableShrinkResourcesInReleaseBuilds=true`, masing-masing tepat satu baris;
   - blok release pada `android/app/build.gradle` mengaitkan `minifyEnabled`/`shrinkResources` ke properti tersebut dan memasang `proguard-android-optimize.txt` + `proguard-rules.pro`;
   - `android/app/proguard-rules.pro` tetap memuat aturan template dan blok keep proyek tepat satu kali.
     Hapus folder `android/` hasil inspeksi setelah pemeriksaan selesai.
3. **Workflow:** parse YAML workflow release setelah cache key berubah, dan pastikan hanya workflow release yang diubah bila R8 hanya dimaksudkan untuk release.
4. **Referensi:** jalankan `rg` untuk nama plugin, nama properti, dan istilah proguard pada `app.json`, folder plugin, dan workflow terkait untuk memastikan tidak ada referensi yang tertinggal atau inkonsisten.
5. **Pemeriksaan statis proyek:** jalankan pemeriksaan yang diwajibkan aturan repository (Expo: ESLint dan `tsc --noEmit`) dan laporkan hasilnya apa adanya. Catat batas cakupannya: file plugin `.js` umumnya berada di luar `include` TypeScript (`**/*.ts`/`**/*.tsx`) dan pola `files` ESLint proyek, sehingga validasi plugin bertumpu pada `node --check` dan hasil prebuild di atas — jangan mengklaim ESLint/tsc telah memeriksa file plugin.
6. **Audit diff:** pastikan tidak ada suppression baru, tidak ada pelemahan konfigurasi linter, dan tidak ada perubahan di luar cakupan R8 (plugin, registrasi `app.json`, cache key workflow, `MEMORI.md`).

Hasil yang belum dapat dibuktikan tanpa workflow berjalan dan pengujian perangkat (wajib dilaporkan sebagai belum terverifikasi): APK release benar-benar ter-minify, tidak ada modul native yang hilang akibat obfuscation/shrinking, ukuran APK berkurang, dan aplikasi berjalan normal pada perangkat target.

## Kegagalan umum

- **Perubahan hilang setelah prebuild berikutnya.** Penyebab: mengedit `android/` hasil generate secara langsung pada proyek CNG. Perbaikan: pindahkan perubahan ke config plugin yang terdaftar di `app.json`.
- **Blok keep dobel setiap prebuild.** Penyebab: dangerous mod menyisipkan aturan tanpa penanda/pemeriksaan keberadaan. Perbaikan: penanda awal/akhir + pemeriksaan `includes(PENANDA_AWAL)` sebelum menyisipkan.
- **Properti Gradle dobel.** Penyebab: selalu menambah baris properti baru tanpa mencari kunci lama. Perbaikan: cari item `type: 'property'` dengan kunci yang sama lalu ganti nilainya.
- **Modul native tidak ditemukan saat runtime setelah minify.** Penyebab yang perlu ditelusuri berurutan: autolinking tidak mendaftarkan modul (periksa resolusi autolinking dan kontrak modul bersama skill `expo-modules-native-integration`), nama kelas modul ter-obfuscation padahal pemuatan berbasis nama, atau aturan keep library belum tergabung. Jangan langsung menjawab dengan keep menyeluruh; identifikasi kelas dan jalur pendaftarannya dari bukti.
- **Resource hilang/rusak setelah shrinkResources diaktifkan.** Penyebab: resource diakses via nama (`getIdentifier`) oleh library tertentu. Perbaikan berjenjang: pastikan dulu kegagalannya dari log/runtime, lalu pertimbangkan keep resource yang spesifik, atau — bila risikonya tidak sebanding — nonaktifkan `shrinkResources` saja sambil tetap mempertahankan minify, dan catat alasan keputusannya.
- **Mengira R8 belum aktif padahal template sudah mengaktifkannya.** Penyebab: menyimpulkan dari kebiasaan versi lama. Perbaikan: baca nilai properti dari hasil prebuild versi terpasang sebelum mengubah apa pun; plugin tetap berguna untuk membuat pengaturan eksplisit dan persisten serta mengaktifkan shrinkResources yang default-nya nonaktif.
- **`NoSuchMethodError` hanya pada perangkat API < 33.** Penyebab: library memanggil API Java baru (mis. `URLEncoder.encode(String, Charset)`) yang tidak ada di runtime lama; keep rules tidak memperbaikinya. Perbaikan: core library desugaring melalui plugin pendamping (bagian Desugaring), ikuti tangga variannya, dan verifikasi di perangkat setelah APK baru terpasang.
- **Gradle gagal parse `build.gradle` setelah plugin menyisipkan penanda.** Penyebab: penanda komentar memakai `#` (gaya file properties) di file Groovy. Perbaikan: penanda pada file `.gradle` wajib diawali `//`.
- **Cache CI lama menutupi aturan baru.** Penyebab: cache key Gradle tidak memuat file plugin/`gradle.properties`/`proguard-rules.pro`. Perbaikan: lengkapi `hashFiles` pada cache key workflow release.
- **Release gagal pada `minifyReleaseWithR8` dengan ratusan kelas hilang dari paket JDK desktop.** Penyebab: dependensi Java desktop (mis. Rhino) mempertahankan referensi ke `java.beans`, `javax.script`, atau `jdk.dynalink` yang memang tidak ada di Android; aturan keep untuk kelas dependensinya sendiri tidak menyelesaikan referensi yang hilang itu. Perbaikan: tambahkan aturan dontwarn untuk tiap paket dari daftar missing_rules hasil generate, dengan komentar alasan dan penilaian risiko jalur yang benar-benar dijalankan; jangan menjawabnya dengan keep menyeluruh paket JDK.

## Checklist

- [ ] Kerangka proyek terverifikasi dari file nyata: Expo CNG, versi Expo dari manifest/lockfile, branch, dan workflow release yang ada.
- [ ] Template hasil prebuild versi terpasang sudah diperiksa (properti minify/shrink, kaitan `buildType release`, isi aturan template) dan folder hasil inspeksi sudah dibersihkan.
- [ ] Aturan consumer library yang relevan sudah diperiksa; tidak ada duplikasi keep.
- [ ] Plugin config dibuat dengan identifier baru berbahasa Indonesia, idempoten, dan terdaftar di `app.json`.
- [ ] Aturan keep proyek minimal, beralasan tertulis, dan hanya untuk hal yang terbukti perlu.
- [ ] Cache key workflow release memuat semua file sumber R8.
- [ ] Verifikasi non-build dijalankan: `node --check`, prebuild inspeksi (dua kali), parse YAML workflow, `rg` referensi, pemeriksaan statis proyek, dan audit diff tanpa suppression.
- [ ] Tidak ada build APK/Gradle lokal dan tidak ada workflow GitHub Actions yang dipicu.
- [ ] Keputusan dicatat di `MEMORI.md`, termasuk status pengujian runtime yang belum terverifikasi.
- [ ] Laporan akhir memisahkan dengan jelas hasil yang terverifikasi dan yang masih menunggu workflow manual pengguna + pengujian perangkat.

## Rujukan di repository ini

- Implementasi nyata pola ini: `plugins/withProguardR8.js:57` (penetapan properti Gradle di `plugins/withProguardR8.js:59`, termasuk `org.gradle.caching` di `plugins/withProguardR8.js:69`; penyisipan aturan idempoten di `plugins/withProguardR8.js:73` dengan penanda di `plugins/withProguardR8.js:24`, aturan `AlbumArtModule` di `plugins/withProguardR8.js:34`, `NewPipeYtModule` di `plugins/withProguardR8.js:36`, extractor dan Rhino di `plugins/withProguardR8.js:40`).
- Plugin desugaring pendamping: `plugins/withDesugaring.js:34` (penanda Groovy di `plugins/withDesugaring.js:30`, dependensi `_nio` di `plugins/withDesugaring.js:31`).
- Registrasi plugin: `app.json:55` (R8) dan `app.json:56` (desugaring).
- Cache key workflow release: `.github/workflows/release.yml:81`; cache key workflow debug: `.github/workflows/android-debug.yml:90` (keduanya belum memuat `plugins/withDesugaring.js`).
- Dokumentasi resmi optimisasi Android (R8/minify/shrink): tautan yang tercantum pada komentar `android/gradle.properties` hasil prebuild, `https://developer.android.com/topic/performance/app-optimization/enable-app-optimization`.
- Konteks build yang wajib dibaca bersama skill ini: `.agents/skills/global/penyiapan-workflow-android/SKILL.md` dan `.agents/skills/react_expo/expo-modules-native-integration/SKILL.md`.
