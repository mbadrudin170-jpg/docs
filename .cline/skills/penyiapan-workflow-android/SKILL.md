---
name: penyiapan-workflow-android
description: Gunakan saat pengguna meminta membuat, memperbaiki, membandingkan, atau menganalisis GitHub Actions untuk build APK Android, memisahkan identitas APK development dan production (Application ID/App Variants), mendiagnosis APK development/debug yang berhenti di splash sebelum terhubung ke Metro, atau lint dan analisis statis Android/Expo, termasuk Flutter, Expo, Kotlin, Java, Detekt, ktlint, ESLint, TypeScript, EAS, ABI, SDK, cache, dan validasi artefak.
---

# Penyiapan Workflow Android

## Tujuan dan cakupan

Menyiapkan pipeline Android yang menghasilkan APK valid untuk dua framework:

- **Flutter:** aplikasi yang dibangun dengan Flutter dan Dart.
- **React Native dengan Expo:** aplikasi yang dibangun dengan JavaScript/TypeScript, Expo, dan React Native.

Skill ini mengatur GitHub Actions, konfigurasi build Android, cache, ABI, dan artefak. Prosedur Flutter dan Expo wajib dipisahkan. Jangan menerapkan perintah, konfigurasi, atau asumsi satu framework ke framework lainnya.

Jalur build yang mungkin digunakan:

- GitHub Actions menjalankan toolchain framework dan Gradle.
- EAS Build cloud untuk proyek Expo jika memang dipilih.
- Layanan build lain hanya jika diminta atau sudah ditetapkan proyek.

## Pemicu penggunaan

Gunakan saat pengguna meminta:

- Membuat, memperbaiki, atau memeriksa workflow APK Android.
- Menyiapkan APK development, debug, preview/internal, atau production.
- Membuat Expo Development Build, bukan sekadar menjalankan Expo Go.
- Mendiagnosis APK development/debug Expo yang berhenti di splash screen setelah dipasang, terutama sebelum terhubung ke Metro atau sebelum scan QR.
- Membatasi arsitektur APK, terutama `arm64-v8a`.
- Menyamakan workflow dengan repositori referensi.
- Memperbaiki kegagalan SDK, Java, Gradle, Flutter, Expo Prebuild, cache, upload artefak, atau APK yang gagal dipasang.

## Aturan wajib

1. Baca aturan repo, memori proyek, dan skill terkait sebelum bekerja.
2. Identifikasi framework berdasarkan file proyek, bukan dugaan. Flutter umumnya memiliki `pubspec.yaml`; Expo memiliki `package.json` dan konfigurasi Expo.
3. Periksa branch yang tersedia. Jika repo tidak memiliki `master`, gunakan `main`. Jangan mengasumsikan nama branch.
4. Jika pengguna menyebut repo referensi, baca workflow dan konfigurasi relevan dari repo referensi serta repo target. Jangan menyalin mentah konfigurasi yang khusus untuk framework atau versi tertentu.
5. Jangan mengarang versi Flutter, Dart, Node.js, Bun, Expo SDK, Java, Android SDK, NDK, Build Tools, Gradle, Android Gradle Plugin (AGP), atau GitHub Actions. Ambil dari konfigurasi proyek dan dokumentasi resmi yang sesuai.
6. Jangan memaksakan Android API terbaru atau membuat symlink SDK sebagai solusi umum. Gunakan paket SDK yang benar-benar tersedia dan kompatibel dengan toolchain proyek.
7. Jangan menganggap konfigurasi EAS mengendalikan build GitHub Actions yang menjalankan Gradle secara langsung.
8. Jangan mengklaim APK berhasil hanya karena task build sukses. Periksa berkas APK, metadata, ABI, dan hasil upload.
9. **Jangan menjalankan build Flutter, Gradle, Android, atau EAS secara lokal.** Gunakan GitHub Actions atau EAS Build cloud sesuai arsitektur proyek. Jangan memakai `eas build --local`, `flutter build`, `gradlew assemble*`, atau `expo run:android` untuk menguji build lokal.
10. Patuhi larangan mengubah workflow tertentu, melakukan commit, atau mengubah branch yang ditetapkan aturan repo. Jangan melakukan perubahan saat pengguna hanya meminta analisis.
11. Jika repo menggunakan submodule, pastikan SHA submodule sesuai gitlink yang dipatok oleh commit parent/workspace. Jangan otomatis mengambil HEAD terbaru submodule kecuali workflow memang mengharuskannya.
12. Jika ada peringatan deprecation dari GitHub Actions, periksa dokumentasi dan rilis resmi action tersebut. Jangan sekadar menaikkan versi satu tingkat atau menyalin versi dari workflow lama.

## 1. Identifikasi framework dan konfigurasi

### Flutter

Periksa:

- `pubspec.yaml` dan `pubspec.lock`.
- `.metadata`, `analysis_options.yaml`, dan konfigurasi Flutter lain yang relevan.
- `android/settings.gradle(.kts)`, `android/build.gradle(.kts)`, `android/app/build.gradle(.kts)`.
- `android/gradle/wrapper/gradle-wrapper.properties`.
- `gradle.properties`, manifest, signing config, flavor, dan file konfigurasi Android lain yang dipakai.
- Workflow pada `.github/workflows/`.

Tentukan versi Flutter/Dart dari konfigurasi proyek, FVM jika digunakan, atau kebijakan repo. Jangan mengasumsikan versi stable terbaru otomatis cocok.

### React Native dengan Expo

Periksa:

- `package.json` dan lockfile package manager.
- `app.json` atau `app.config.js/ts`.
- `eas.json`, jika tersedia.
- `android/` beserta konfigurasi Gradle, jika tersedia.
- `expo-dev-client` jika pengguna meminta Development Build.
- Workflow pada `.github/workflows/`.

Tentukan apakah proyek memakai Continuous Native Generation (CNG) atau mengelola direktori native secara langsung. Jangan menjalankan Prebuild dengan `--clean` sebelum memastikan perubahan native khusus tidak akan hilang.

## 2. Tentukan jenis build

Jangan menyamakan jenis build berikut:

- **Expo Go:** aplikasi berjalan di runtime Expo Go. Ini bukan APK Development Build milik proyek.
- **Expo Development Build:** aplikasi Android mandiri yang menyertakan `expo-dev-client`; bukan Expo Go.
- **Debug/development:** mode build untuk pengembangan dan debugging sesuai kemampuan framework.
- **Preview/internal:** build untuk pengujian atau distribusi internal; belum tentu Development Build.
- **Release/production:** build untuk distribusi pengguna.

Untuk Flutter, tentukan mode `debug`, `profile`, atau `release` berdasarkan tujuan. Jangan menyebut APK release sebagai development build.

Untuk Expo Development Build:

- Pastikan `expo-dev-client` menjadi dependency dan kompatibel dengan Expo SDK proyek.
- Untuk EAS, periksa profil yang menggunakan `developmentClient: true` dan konfigurasi distribusi internal.
- Untuk GitHub Actions + Gradle, pastikan dependency terpasang sebelum Prebuild dan build.
- Nama profil `development` saja tidak membuktikan bahwa hasilnya Development Build.
- Jangan menyebut Development Build sebagai Expo Go. Development Build memakai binary native proyek sendiri dan digunakan bersama development server.

## 3. Prosedur build Flutter

1. Siapkan Flutter SDK pada versi yang ditentukan proyek di runner CI.
2. Siapkan Java dan Android SDK yang kompatibel dengan AGP/Gradle proyek.
3. Pulihkan dependency menggunakan lockfile. Gunakan `flutter pub get --enforce-lockfile` jika didukung versi Flutter proyek; jika tidak, gunakan perintah yang kompatibel dan jelaskan alasannya.
4. Periksa flavor, entry point, dart-define, signing, dan konfigurasi environment yang diperlukan.
5. Bangun APK sesuai mode dan target ABI yang diminta melalui CI.
6. Temukan dan validasi hasil APK sebelum upload.

Contoh perintah arm64-only untuk Flutter, sesuaikan dengan flavor dan entry point proyek:

```bash
flutter build apk --release --target-platform android-arm64
```

Perintah tersebut adalah referensi konfigurasi untuk runner CI, bukan instruksi untuk menjalankan build lokal.

Untuk APK terpisah per ABI, Flutter menyediakan opsi `--split-per-abi`. Jangan gunakan opsi tersebut jika pengguna meminta satu APK universal atau jika alur distribusi proyek mengharuskan satu berkas tertentu. Periksa nama dan lokasi output aktual, jangan menebaknya.

Jika proyek memakai flavor, gunakan sintaks flavor yang sesuai konfigurasi proyek, misalnya `--flavor` dan `-t` bila diperlukan. Jangan menambahkan flavor atau dart-define yang tidak ditemukan di repo atau tidak diberikan pengguna.

## 4. Prosedur build React Native dengan Expo

### GitHub Actions + Gradle

1. Checkout branch/commit yang benar. Checkout submodule secara rekursif hanya jika proyek memang menggunakannya; pastikan SHA submodule sesuai commit parent.
2. Siapkan Node.js atau Bun sesuai lockfile dan konfigurasi proyek.
3. Pulihkan dependency secara reproducible, misalnya `npm ci` atau perintah package manager yang sesuai.
4. Siapkan Java dan Android SDK sesuai kompatibilitas Expo SDK, AGP, dan Gradle.
5. Jalankan Expo Prebuild hanya jika proyek menggunakan CNG dan direktori native perlu dihasilkan. Setelah install terkunci pada langkah 3, gunakan `--no-install` bila didukung versi Expo CLI proyek (verifikasi lewat `npx expo prebuild --help`) agar prebuild tidak menginstal ulang dependency dan tidak meniadakan manfaat cache `node_modules` exact-hit (lihat subbagian cache di bagian 5).
6. Jalankan Gradle Wrapper dengan task build yang sesuai jenis APK.
7. Validasi APK dan upload artefak.

#### Checkout submodule privat: satu pola token untuk semua workflow

Gejala khasnya run gagal dalam hitungan detik pada step `actions/checkout` yang memakai `submodules: recursive`: anotasi melaporkan clone submodule gagal dengan pesan repository not found pada URL submodule, lalu seluruh step sesudahnya (instalasi dependency, Prebuild, Gradle) tidak pernah berjalan. Penyebabnya bukan SHA gitlink yang hilang dan bukan kode aplikasi: submodule yang ditunjuk URL pada `.gitmodules` berstatus privat, sedangkan step checkout tanpa input `token` hanya memakai token bawaan `GITHUB_TOKEN` yang hanya berhak atas repositori tempat workflow berjalan. GitHub menyembunyikan repositori privat tanpa akses sebagai tidak ditemukan, sehingga pesan itu harus dibaca sebagai masalah akses, bukan bukti commit submodule belum di-push. Periksa visibilitas repositori submodule dan isi step checkout sebelum menyimpulkan gitlink rusak; submodule publik pada checkout yang sama tetap ter-clone normal pada kondisi ini.

Perbaikan mengikuti keputusan pemilik repositori, dengan dua pilihan yang sah:

- Tetap privat (pola baku proyek ini): pemilik repositori membuat token akses pribadi fine-grained dengan izin Contents Read-only (dan Metadata bila diminta saat pembuatan) yang hanya mencakup repositori submodule, menyimpan nilainya sebagai secret repositori misalnya `SUBMODULE_TOKEN`, lalu menambahkan satu baris `token` pada **setiap** step checkout yang memakai `submodules: recursive` di semua workflow yang relevan (debug, release, dan CI) karena pola ini berlaku lintas workflow, bukan hanya workflow debug:

```yaml
- name: Checkout dengan submodule
  uses: actions/checkout@v7
  with:
    submodules: recursive
    token: ${{ secrets.SUBMODULE_TOKEN || github.token }}
```

Fallback ke `github.token` mempertahankan perilaku lama bila secret belum dibuat. Pembuatan token dan secret adalah tindakan pemilik repositori: agent tidak membuat, menebak, mencetak, atau menulis nilai token ke berkas maupun log, dan hanya memverifikasi nama secret terdaftar (misalnya lewat daftar secret) tanpa membaca nilainya.

- Jadikan repositori submodule publik: tanpa perubahan workflow, dengan konsekuensi seluruh isi repositori submodule terlihat publik. Pilihan ini juga keputusan pemilik repositori dan tidak boleh dipilihkan agent secara diam-diam.

YAML yang benar bukan bukti perbaikan berhasil. Keberhasilan dibuktikan hanya oleh run manual pengguna sesudahnya: bila gejala yang sama persis berulang, periksa ulang cakupan repositori pada token (token yang sah untuk repositori utama belum tentu mencakup repositori submodule) sebelum menyentuh step lain. Pola ini terverifikasi pada checkout submodule privat repo music-r milik pengguna dan pada diagnosis run debug repo toko-apk (checkout gagal pada detik awal dengan submodule privat dan tanpa secret, sedangkan submodule publik lolos pada run yang sama).

Hindari `expo prebuild --clean` jika direktori native memiliki perubahan manual yang harus dipertahankan. Jika proyek mengelola `android/` secara langsung (bare workflow), jangan menjalankan Prebuild tanpa alasan yang terbukti.

Untuk workflow Expo + npm:

- Pastikan `expo-dev-client` dan semua native package yang diperlukan sudah tercantum dalam `package.json` dan `package-lock.json` sebelum CI dijalankan.
- Jalankan `npm ci` terlebih dahulu agar instalasi deterministik. Jangan memasang, menghapus, atau mengubah versi dependency setelah langkah tersebut.
- Untuk CNG, jalankan Prebuild dalam mode CI yang sesuai dengan Expo CLI proyek. Gunakan `CI=1` untuk perilaku non-interaktif bila didukung. Jangan menyalin flag seperti `--non-interactive` tanpa memeriksa `npx expo prebuild --help` pada versi CLI proyek.
- Sebelum Gradle build, jalankan resolusi Expo Autolinking dan pastikan modul native yang dibutuhkan benar-benar muncul pada hasil Android. Jika modul hilang atau kelas native tidak tercantum, hentikan workflow sebelum kompilasi.
- Setelah Prebuild, pastikan source native yang dihasilkan memuat modul yang benar. Jangan menganggap keberhasilan perintah Prebuild saja membuktikan native module dapat dipanggil saat runtime.

### Memisahkan APK Development dan Production (App Variants)

Gunakan bagian ini ketika APK development/debug dan APK production/release harus dapat dipasang bersamaan pada satu perangkat Android.

#### Prinsip identitas aplikasi

- Android menentukan identitas instalasi berdasarkan **Application ID** (applicationId), yang pada konfigurasi Expo ditetapkan melalui android.package.
- Nama aplikasi (name), label launcher, ikon, version, atau versionCode yang berbeda **tidak** membuat dua aplikasi dapat dipasang berdampingan jika Application ID tetap sama.
- Untuk memasang dua varian bersamaan, Application ID harus berbeda. Data aplikasi juga akan terpisah karena Android memperlakukan keduanya sebagai paket berbeda.
- Pertahankan Application ID production yang sudah dipakai pengguna. Jangan mengubah identitas production hanya untuk membuat varian development.
- Berikan label aplikasi yang mudah dibedakan, misalnya nama production tetap dan nama development diberi akhiran Dev.
- Periksa integrasi yang mengikat Application ID, seperti Firebase/Google Services, OAuth redirect URI, deep link, Android intent/filter, push notification, dan konfigurasi layanan pihak ketiga. Jika layanan tersebut dipakai pada kedua varian, pastikan konfigurasi untuk kedua Application ID tersedia.

#### Expo dengan Dynamic App Configuration

Jika proyek Expo menggunakan GitHub Actions + Gradle:

1. Periksa app.json, app.config.js, atau app.config.ts yang sudah ada. Baca seluruh konfigurasi sebelum mengubahnya.
2. Jika diperlukan, gunakan Dynamic App Configuration (app.config.ts) untuk membaca variabel lingkungan seperti APP_VARIANT. Pertahankan konfigurasi dasar dengan menerima config dari ConfigContext dan menyebarkan properti yang sudah ada; jangan menghapus plugins, permissions, scheme, icon, version, atau pengaturan lain. `app.json` boleh tetap dipertahankan sebagai konfigurasi dasar statis — Dynamic App Configuration menerimanya sebagai `config` dari ConfigContext, sehingga seluruh isi `app.json` tidak perlu dipindahkan ke `app.config.ts` (pola ini terverifikasi pada repo music-r, dengan `app.config.ts` hanya meng-override `name` dan `android.package`).
3. Jadikan Application ID production yang saat ini berlaku sebagai nilai production. Tentukan Application ID development yang berbeda secara eksplisit dan valid. Jangan menebak package name; ambil dari konfigurasi proyek.
4. Contoh konseptual pola konfigurasi:

~~~ts
import type { ExpoConfig, ConfigContext } from 'expo/config';

export default ({ config }: ConfigContext): ExpoConfig => {
  const varianDevelopment = process.env.APP_VARIANT === 'development';
  const namaAplikasi = config.name ?? 'nama-aplikasi';

  return {
    ...config,
    slug: config.slug ?? 'nama-app',
    name: varianDevelopment ? `${namaAplikasi} Dev` : namaAplikasi,
    android: {
      ...config.android,
      package: varianDevelopment
        ? 'com.example.app.dev'
        : 'com.example.app',
    },
  };
};
~~~

Ganti kedua Application ID contoh dengan nilai proyek yang sudah diverifikasi. Pastikan nilai production sama persis dengan Application ID rilis sebelumnya. Fallback `??` untuk `name` dan `slug` juga harus memakai nilai dari `app.json` proyek yang bersangkutan, bukan nilai contoh di atas.

#### GitHub Actions + Gradle

- Tetapkan APP_VARIANT pada langkah **Expo Prebuild**, bukan hanya pada langkah Gradle setelahnya. Prebuild harus menghasilkan proyek Android dengan konfigurasi varian yang benar.
- Contoh development:

~~~yaml
- name: Expo Prebuild
  env:
    APP_VARIANT: development
  run: CI=1 npx expo prebuild --platform android
~~~

- Contoh production:

~~~yaml
- name: Expo Prebuild
  env:
    APP_VARIANT: production
  run: CI=1 npx expo prebuild --platform android
~~~

- Jadikan production sebagai cabang default bila `APP_VARIANT` kosong atau bernilai selain `development`, dan tetapkan `APP_VARIANT: development` secara eksplisit hanya pada workflow/varian yang memang harus memakai Application ID berbeda. Dengan begitu, build lokal dan job CI yang tidak menghasilkan APK terpasang (lint/compile) tetap memakai Application ID production tanpa perubahan perilaku.
- Sertakan file Dynamic App Configuration (`app.config.ts`/`app.config.js`) pada `hashFiles` key cache Gradle di kedua workflow build, karena file tersebut mengubah hasil Prebuild (`applicationId` dan nama aplikasi) tanpa mengubah lockfile maupun `app.json`; tanpa itu, cache Gradle dapat ter-restore dari konfigurasi varian lama.
- Jalankan task Gradle sesuai jenis build proyek setelah Prebuild. Jangan menganggap task assembleDebug otomatis membuat Application ID berbeda dari assembleRelease; pemisahan harus berasal dari konfigurasi varian yang benar-benar diterapkan atau konfigurasi Gradle product flavor yang memang sudah dibuat.
- Jika workflow menjalankan Gradle langsung tanpa Expo Prebuild, pastikan konfigurasi native yang sudah ada memang mengatur Application ID per varian. Jangan mengandalkan APP_VARIANT bila tidak ada kode/config yang membacanya.
- Jangan menambahkan eas.json atau profil EAS untuk mengubah build yang sepenuhnya dijalankan oleh GitHub Actions + Gradle. Konfigurasi EAS hanya berlaku pada alur EAS yang benar-benar digunakan.
- Untuk EAS Build cloud, tetapkan variabel yang sama melalui env pada profil EAS yang dipanggil; pastikan Dynamic App Configuration membaca variabel tersebut. Jangan mencampur konfigurasi profil EAS dengan workflow Gradle langsung.

#### Verifikasi sebelum build

Jalankan pemeriksaan konfigurasi non-build untuk setiap varian:

~~~bash
APP_VARIANT=development npx expo config --type public
APP_VARIANT=production npx expo config --type public
~~~

Periksa nilai android.package pada kedua hasil:

- Development harus berbeda dari production.
- Production harus tetap sama dengan Application ID rilis yang sudah ada.
- Nama aplikasi boleh berbeda, tetapi bukan pengganti pemisahan Application ID.

Untuk verifikasi yang lebih kuat dari `expo config` pada proyek CNG, jalankan Prebuild inspeksi secara terpisah per varian (satu varian per run, lalu hapus folder `android/` hasil generate di antara run), lalu periksa `applicationId` pada `android/app/build.gradle` hasil generate dan `app_name` pada `strings.xml` sesuai varian sebelum folder inspeksi dihapus. Inspeksi Prebuild ini bukan build APK dan hanya berlaku untuk proyek CNG — jangan menghapus direktori native yang dikelola manual pada proyek bare workflow.

Setelah pengguna menjalankan workflow, periksa metadata APK yang dihasilkan (misalnya dengan Android SDK apkanalyzer atau aapt) untuk memastikan Application ID di dalam APK benar-benar sesuai varian. Jangan menyimpulkan hasil benar hanya dari YAML workflow atau output konfigurasi sebelum Prebuild.

Jika kedua APK sudah terpasang, pastikan keduanya muncul sebagai dua aplikasi terpisah dan dapat dibuka. Jangan menghapus aplikasi production pengguna sebagai langkah verifikasi rutin.

#### Kondisi khusus dan kegagalan

- Jika kedua APK masih saling menimpa, periksa Application ID aktual di kedua APK; jangan hanya memeriksa nama ikon.
- Jika APK development gagal memperbarui instalasi development sebelumnya karena signature berbeda, itu masalah signing key, bukan Application ID. Jangan menyarankan uninstall production sebagai solusi.
- Jika production tidak dapat memperbarui instalasi lama setelah perubahan, pastikan Application ID production tidak berubah dan signing certificate tetap cocok.
- Jika menggunakan Firebase, satu file google-services.json mungkin tidak mencakup dua package. Periksa dukungan beberapa client/package atau konfigurasi per varian sebelum build.
- Jika proyek menggunakan native directory yang dikelola manual, jangan menganggap perubahan app.config.ts otomatis mengubah seluruh konfigurasi native. Periksa strategi CNG/bare workflow dan sumber konfigurasi Application ID terlebih dahulu.
- Pada Dynamic App Configuration TypeScript yang mengembalikan `ExpoConfig`, properti `name` dan `slug` pada config masukan yang diterima dari ConfigContext bertipe opsional (`string | undefined`): meng-override `name` dari `config.name` memicu `TS2322`, dan `slug` hasil spread `...config` juga tidak kompatibel dengan `slug` wajib pada `ExpoConfig` sehingga error yang sama muncul berikutnya. Perbaiki dengan meng-override keduanya memakai nullish coalescing (`config.name ?? '<name di app.json>'` dan `config.slug ?? '<slug di app.json>'`) sesuai nilai proyek, tanpa suppression, cast, atau perubahan konfigurasi TypeScript/linter. Pola ini terverifikasi pada repo music-r (`app.config.ts`, `npx tsc --noEmit` lolos 0 error setelah perbaikan).

Dokumentasi resmi:

- https://docs.expo.dev/versions/latest/config/app/
- https://docs.expo.dev/workflow/configuration/
- https://developer.android.com/build/configure-app-module
- https://developer.android.com/build/build-variants

### EAS Build cloud

Jika pengguna memilih EAS:

- Pastikan profil yang dipanggil tersedia dan konfigurasi `eas.json` valid.
- Untuk Development Build, periksa `developmentClient: true` dan pastikan `expo-dev-client` terpasang.
- Untuk distribusi internal, periksa `distribution: "internal"`.
- Android EAS secara default dapat menghasilkan AAB. Jika pengguna perlu memasang file langsung ke perangkat, pastikan profil menghasilkan APK melalui konfigurasi yang didukung, misalnya `android.buildType: "apk"` atau `android.gradleCommand` yang memang menghasilkan APK.
- Jangan menganggap `distribution: "internal"` saja selalu membuktikan format output. Periksa hasil build sebenarnya.
- Jika membatasi ABI, pastikan konfigurasi Gradle atau opsi build yang digunakan EAS benar-benar menerapkannya.
- Gunakan secret `EXPO_TOKEN` untuk autentikasi CI bila diperlukan. Jangan mengekspos token pada log atau file.
- Jika APK harus menjadi artefak GitHub Actions, unduh hasil EAS ke runner lalu unggah file APK yang benar. Memulai EAS Build tidak otomatis membuat APK di workspace runner.
- Jangan gunakan `eas build --local`; gunakan layanan EAS Build cloud.

Dokumentasi resmi:

- https://docs.expo.dev/build/
- https://docs.expo.dev/build-reference/apk/
- https://docs.expo.dev/eas/json/

### Modul native lokal Expo (Kotlin/Java)

Jika proyek memiliki kode native sendiri, misalnya modul Kotlin di `modules/<nama-modul>/`, jangan memperlakukan modul itu sebagai config plugin Expo. Periksa seluruh kontrak modul:

- Folder modul harus memiliki `package.json` dan `expo-module.config.json` pada root paket yang sama.
- `expo-module.config.json` harus menggunakan skema Expo Modules API versi proyek. Untuk Android, daftar kelas native diletakkan pada `android.modules`, berupa nama kelas lengkap (package + class). Bentuk minimal:

```json
{
  "platforms": ["android"],
  "android": {
    "modules": ["com.example.mymodule.MyModule"]
  }
}
```

- Jangan menggunakan `android.packageName` sebagai pengganti `android.modules`. `packageName` bukan properti registrasi kelas modul native pada skema tersebut.
- `platforms` hanya boleh mencantumkan platform yang benar-benar diimplementasikan modul. Jika modul Android-only, jangan mengklaim modul tersedia di iOS atau Web.
- Secara default, Expo Autolinking mencari local Expo modules di `./modules/`. Jika folder berbeda, periksa dan atur `expo.autolinking.nativeModulesDir` pada `package.json`; jangan menebak lokasi pencarian.
- Jika modul juga ditautkan sebagai dependency lokal `file:`, pastikan path, nama package, package manager, dan lockfile konsisten.
- Jangan menambahkan path direktori modul ke `app.json` pada array `plugins` kecuali paket tersebut memang menyediakan Expo config plugin. Expo Module dan Expo config plugin adalah dua mekanisme berbeda.
- File layanan modul Kotlin (`META-INF/services/expo.modules.kotlin.modules.Module`) harus diletakkan pada `modules/<nama-modul>/android/src/main/resources/META-INF/services/`, **bukan** pada `modules/<nama-modul>/android/app/src/main/resources/META-INF/services/`. Folder `app/` tambahan di antara `android/` dan `src/` akan menyebabkan Expo tidak menemukan layanan modul sehingga native module tidak terdaftar di runtime.
- Setelah dependency terpasang, verifikasi hasil autolinking sebelum Gradle build. Gunakan perintah yang tersedia pada versi proyek:

```bash
npx expo-modules-autolinking search
npx expo-modules-autolinking resolve --platform android
npx expo-modules-autolinking verify
```

Periksa output `resolve`: path modul dan nama kelas Kotlin harus terdeteksi. Jangan lanjut menyimpulkan modul terdaftar hanya karena Prebuild berhasil.

### API JavaScript dan implementasi native

- Samakan nama pada `Name("...")` di Kotlin dengan nama yang dipakai `requireNativeModule("...")` di JavaScript.
- Cocokkan signature, tipe argumen, tipe hasil, nilai nullable, dan error handling antara Kotlin/Swift dengan TypeScript.
- Untuk operasi yang lama, banyak membaca data, I/O, atau berpotensi memblokir UI/JavaScript thread, gunakan `AsyncFunction` sesuai Expo Modules API dan definisikan hasil JavaScript sebagai `Promise<T>`. Jangan mengubah fungsi sinkron menjadi asynchronous hanya dengan mengganti tipe TypeScript.
- Berikan implementasi platform-specific atau fallback yang eksplisit untuk platform yang tidak didukung. Jangan biarkan pemanggilan modul Android-only berjalan pada Web/iOS tanpa penanganan.
- Perubahan Kotlin/Java atau konfigurasi native mengharuskan binary native dibangun ulang. Expo Go tidak dapat memuat sembarang native module milik proyek; gunakan Development Build yang memuat modul tersebut.
- Periksa permission Android, package visibility, manifest merger, target SDK, dan kebijakan distribusi. Jangan menambahkan permission luas seperti `QUERY_ALL_PACKAGES` tanpa membuktikan fitur memang membutuhkannya dan menilai dampaknya.

### Dependency Development Client dan reproducible install

Untuk Expo Development Build:

1. Tambahkan `expo-dev-client` ke dependency proyek menggunakan `npx expo install expo-dev-client` pada lingkungan pengembangan yang mengubah dependency.
2. Periksa hasil kompatibilitas dengan Expo SDK yang dipakai. Jangan menebak versi paket atau menulis rentang versi secara manual tanpa bukti dari metadata Expo yang sesuai SDK.
3. Commit perubahan `package.json` **dan lockfile** yang dihasilkan.
4. Workflow CI hanya memulihkan dependency yang sudah dikunci, misalnya `npm ci`. CI tidak boleh menjalankan `npx expo install expo-dev-client` setelah `npm ci` sebagai cara diam-diam mengubah dependency tree.
5. Jika `expo-dev-client` belum ada di manifest/lockfile, tandai sebagai prasyarat yang belum terpenuhi; jangan menyiasatinya dengan install sementara pada runner.
6. Jalankan pemeriksaan kompatibilitas yang didukung Expo CLI versi proyek, seperti `npx expo install --check`, dan/atau `npx expo-doctor` bila tersedia dan sesuai.

### JavaScript pada APK, koneksi Metro, dan splash menggantung

Perilaku sumber JavaScript berbeda per jenis build dan wajib dibedakan saat melaporkan APK:

- **Release build memuat bundle JavaScript yang tertanam saat build.** APK release berdiri sendiri dan dapat dibuka tanpa Metro; perubahan JavaScript sesudah build tidak masuk sampai APK dibangun ulang.
- **Development build dan APK debug memuat JavaScript dari Metro saat runtime.** APK debug hasil `assembleDebug` tidak membuktikan aplikasi dapat dibuka mandiri: tanpa Metro yang berjalan dan dapat dijangkau perangkat, JavaScript tidak pernah sampai ke aplikasi.
- **Launcher dan pemindai QR adalah fitur `expo-dev-client`.** Development build yang memuat paket itu menampilkan launcher screen saat dibuka, lalu terhubung langsung bila bundler terdeteksi atau akun Expo yang sama dipakai di Expo CLI dan aplikasi, selain itu terhubung dengan memindai QR yang ditampilkan Expo CLI. Tanpa `expo-dev-client`, APK debug polos tidak mempunyai launcher atau pemindai QR bawaan dan hanya mencoba alamat dev server bawaannya. Pasang paketnya lewat `npx expo install expo-dev-client`, commit manifest dan lockfile, lalu bangun ulang binary native lewat CI manual pengguna; memasang paket pada working tree tidak mengubah APK yang sudah terpasang.
- **Splash yang ditahan hanya hilang lewat JavaScript.** `SplashScreen.preventAutoHideAsync()` yang dipanggil di global scope membuat splash native tetap tampil sampai `SplashScreen.hideAsync()` dipanggil. Bila JavaScript belum termuat dari Metro, gagal dibuat bundler karena error resolve modul, atau berhenti sebelum titik `hideAsync`, splash menggantung tanpa batas. Struktur kode wajib menjamin `hideAsync` selalu tercapai pada jalur sukses maupun gagal yang relevan, misalnya lewat blok `finally` pada pemuatan awal, dan diagnosisnya dibaca dari log terminal Metro bukan dari layar perangkat. Splash juga mempunyai lapisan overlay JavaScript pada banyak template, sehingga warna splash native dan overlay JS dapat tampak sama; bedakan keduanya dari log Metro sebelum menyimpulkan titik gagalnya.
- **Mulai SDK 52 splash pada development build tidak selalu mereplikasi splash aplikasi standalone.** Expo Go menampilkan ikon aplikasi sebagai pengganti splash dan properti config plugin splash pada development build dapat tidak tercermin penuh, jadi tampilan splash akhir wajib diuji pada release build.
- **Kelengkapan manifest host adalah prasyarat runtime, bukan hanya prasyarat kompilasi native.** Sebelum CI, pastikan `expo-dev-client` untuk Development Build dan seluruh peer dependency submodule yang terjangkau dari entry aplikasi sudah tercantum pada `package.json` host dan lockfile. Metro menyelesaikan graf impor termasuk barrel file submodule yang mengekspor ulang komponen lain, sehingga peer dependency yang belum dipasang pada host menggagalkan pembuatan bundle sesudah aplikasi terhubung ke Metro, sekalipun kompilasi Kotlin/Gradle pada CI lolos. Ikuti skill pengelolaan-dependensi untuk pemasangannya lewat terminal, lalu verifikasi dengan `npx expo install --check` dan pemeriksaan tipe yang menandai modul tidak ditemukan. Memperbaiki impor menjadi impor langsung dari file sumber komponen dapat menghindari penarikan barrel penuh bila komponen peer memang tidak dipakai entry tersebut.
- **Diagnosis APK berhenti di splash:** (1) tentukan apakah APK yang dipasang adalah debug/development atau release; (2) pastikan Metro berjalan dan perangkat dapat menjangkaunya, pada proyek cloud shell tanpa emulator gunakan tunnel sesuai aturan repo; (3) pastikan `expo-dev-client` benar-benar ada pada binary yang terpasang, bukan hanya pada working tree sesudah instalasi paket; (4) baca error bundle pada terminal Metro, terutama resolve modul yang tidak ditemukan; (5) pastikan `hideAsync` selalu tercapai sesudah JavaScript termuat. Jangan menyimpulkan APK rusak hanya dari splash yang diam sebelum koneksi Metro terbentuk.

## 5. Konfigurasi GitHub Actions yang berlaku umum

1. Gunakan trigger sesuai permintaan. Untuk build manual gunakan `workflow_dispatch`; jangan menambah trigger otomatis tanpa kebutuhan.
2. Gunakan runner yang sesuai dengan kebutuhan toolchain.
3. Checkout branch/commit yang benar dan submodule hanya jika diperlukan.
4. Siapkan toolchain framework yang tepat: Flutter/Dart untuk Flutter; Node/Bun dan Expo untuk Expo.
5. Siapkan Java dan Android SDK sesuai konfigurasi native proyek.
6. Aktifkan cache dependency framework dan Gradle. Cache key harus memperhitungkan lockfile serta file konfigurasi build yang relevan.
7. Gunakan action versi stabil yang masih didukung. Periksa halaman rilis resmi sebelum mengubah versi. Jangan menyalin versi action lama dari workflow referensi tanpa pemeriksaan.
8. Pulihkan dependency menggunakan lockfile.
9. Jalankan perintah build yang benar untuk framework dan jenis APK.
10. Temukan APK dengan pemeriksaan yang gagal jika file tidak ditemukan.
11. Unggah hanya hasil yang valid. Gunakan `if-no-files-found: error`; jangan memakai `if: always()` untuk menyamarkan kegagalan build sebagai keberhasilan upload.

### Verifikasi versi GitHub Actions dan deprecation

- Saat workflow dibuat atau diubah, periksa **setiap action yang digunakan**, bukan hanya action yang memunculkan warning. Gunakan repository upstream, halaman Releases, dan dokumentasi resmi masing-masing action.
- Catat major version yang benar-benar tersedia dan masih didukung pada saat perubahan. Jangan menjadikan angka versi di skill ini sebagai patokan permanen dan jangan mengandalkan ingatan model.
- Periksa pula runtime Node.js yang dibutuhkan action dan versi minimum GitHub runner. Upgrade major action dapat memiliki persyaratan runner/runtime baru.
- **Contoh baseline yang telah diperiksa pada 28 November 2026** (hanya contoh snapshot, wajib diperiksa ulang saat digunakan): `actions/checkout@v7`, `actions/setup-node@v7`, `actions/cache@v6`, `actions/upload-artifact@v7`, `actions/setup-java@v6`, dan `android-actions/setup-android@v4`.
- Jika memilih action dengan versi tertentu, pastikan tag itu benar-benar ada pada repository upstream dan periksa release notes untuk breaking changes. Jangan menaikkan versi semua action secara membabi buta.
- Major version action tidak sama dengan versi tool yang dipasang. Misalnya, `actions/setup-java@v6` tetap dapat memasang JDK 17 apabila Gradle/AGP proyek memerlukannya.
- Jangan mengubah JDK, Gradle, atau AGP hanya karena major version action berubah. Itu adalah lapisan kompatibilitas yang berbeda dan harus diperiksa berdasarkan konfigurasi proyek.
- Jika action upstream telah ditandai deprecated atau runtime yang dipakai akan dihentikan, migrasikan ke versi didukung dan validasi ulang seluruh input/output action.

Pilih cache secara spesifik:

- Flutter: cache pub dan cache Gradle.
- Expo: cache package manager dan cache Gradle.
  Jangan mengasumsikan cache Android SDK/NDK diperlukan; tambahkan hanya jika manfaat dan key invalidasinya jelas. Hindari menambahkan dua mekanisme cache Gradle yang tumpang tindih tanpa alasan.

### Cache Gradle: manual `actions/cache` vs `setup-gradle`

Pilih **satu** mekanisme cache Gradle per workflow; jangan menumpuknya. Dokumentasi upstream `gradle/actions` secara eksplisit melarang memakai `setup-gradle` bersamaan dengan `actions/cache` untuk Gradle User Home atau `cache: gradle` pada setup-java, karena keduanya mengendalikan direktori yang sama dan dapat saling menginterferensi. Bila cache Gradle User Home sudah dikelola mekanisme lain, nonaktifkan cache bawaan `setup-gradle` (`cache-disabled: true` atau `cache-provider: external`).

- **Manual `actions/cache`:** cache hanya `~/.gradle/caches` dan `~/.gradle/wrapper`, **bukan** seluruh `~/.gradle` (daemon, log, dan file temporer ikut tersimpan dan membengkak tanpa cleanup) dan bukan output build `**/build`. Beri prefix key berbeda per workflow (mis. `gradle-debug`, `gradle-release`) dan `restore-keys` berprefix sama. Ganti prefix key berarti entry cache lama tidak akan ter-restore menurut pola baru; run pertama setelah perubahan key akan dingin (cold).
- **Penempatan dan key untuk Expo CNG:** step cache diletakkan **setelah** Expo Prebuild, karena direktori `android/` adalah hasil generate. Key memuat lockfile package manager (mis. `package-lock.json`) dan pola Gradle di dalam `android/` (mis. `android/**/*.gradle*`, `android/**/gradle-wrapper.properties`). Pola `hashFiles('**/*.gradle*')` yang dihitung **sebelum** prebuild tidak melihat file Gradle hasil generate (yang ter-hash justru file di `node_modules`/modul lokal), sehingga pola contoh workflow repo referensi dengan `android/` yang ter-commit tidak boleh disalin mentah untuk proyek CNG. Key juga memuat faktor yang mengubah hasil prebuild/kompilasi tanpa mengubah lockfile: script `postinstall` yang mem-PATCH kode native di `node_modules` (bila ada), konfigurasi app (mis. `app.json`), plugin config yang menulis `gradle.properties`/aturan ProGuard, `android/gradle.properties` hasil prebuild, serta source dan file build modul native lokal (mis. `modules/**/*.kt`, `modules/**/build.gradle*`). Batasi pola hash Gradle pada `android/**` dan modul lokal; hindari `**/*.gradle*` dari root setelah prebuild karena ikut men-hash ribuan file Gradle di `node_modules` padahal versi dependency sudah tercakup hash lockfile.
- **`gradle/actions/setup-gradle@v6`:** tanpa parameter, caching aktif secara default lewat provider **enhanced** (library proprietary `gradle-actions-caching`; gratis untuk repository publik dan *free preview* untuk privat). Provider **basic** yang tersedia sejak v6.1.0 (`cache-provider: basic`) adalah wrapper MIT di atas `actions/cache` yang hanya menyimpan `~/.gradle/caches` dan `~/.gradle/wrapper` dengan **satu** key hash pola `**/*.gradle*` tanpa restore-keys, sehingga exact-miss berarti mulai dari cache kosong. Provider enhanced menyimpan subset yang lebih luas (compiled build scripts, `caches/modules-2`, transforms, local build cache `caches/build-cache-1`, distribusi wrapper, `notifications`), memakai restore berjenjang berbasis OS/job/workflow/git SHA, deduplikasi artefak, dan cache cleanup default `on-success` yang membuang file yang tidak terpakai sebelum menyimpan. Periksa dokumen upstream versi yang benar-benar dipakai saat memilih provider; jangan menjadikan angka versi pada skill ini patokan permanen.
- **Hanya default branch yang menulis:** kedua provider `setup-gradle` secara default hanya menyimpan cache dari job di default branch; job di branch/tag lain hanya me-restore. `workflow_dispatch` dari default branch tetap menyimpan cache, sedangkan perilaku simpan untuk trigger berbasis tag (mis. `release: published`) wajib diverifikasi dari log run, bukan diasumsikan.
- **Batas platform GitHub (berlaku untuk semua mekanisme):** entry cache yang tidak diakses selama lebih dari 7 hari dihapus, total cache default dibatasi 10 GB per repository (dapat dinaikkan dengan biaya), eviksi saat penuh dimulai dari yang paling lama tidak diakses, scope restore dibatasi pada branch yang sama atau default branch (run pull request memakai scope merge ref), dan `actions/cache` hanya menyimpan entry baru bila job selesai dengan sukses — build yang gagal tidak menghasilkan entry baru. Beberapa entry besar sekaligus (Gradle, npm, kandidat cache baru) dapat memicu eviction timbal-balik; ukur durasi per-step dari log run sebelum menambah cache baru.
- **Pengaturan Gradle/RN terkait (bukan path cache baru):** periksa `android/gradle.properties` hasil prebuild sebelum mengklaim build cache aktif — local build cache (`caches/build-cache-1`, yang sudah tercakup path manual) hanya terisi bila `org.gradle.caching=true`. Template `gradle.properties` hasil prebuild Expo yang diperiksa (generate prebuild untuk inspeksi, lalu memeriksa file hasil generate — inspeksi ini bukan build APK) tidak memuat properti tersebut, sehingga build cache nonaktif secara default; untuk proyek CNG tetapkan persisten lewat Expo config plugin (`withGradleProperties`), bukan edit manual file hasil generate, dan verifikasi nilainya muncul tepat satu kali pada hasil prebuild inspeksi (folder hasil generate inspeksi dihapus setelahnya). Sejak React Native 0.79 tersedia Gradle configuration cache (`org.gradle.configuration-cache=true`); data configuration cache dapat memuat informasi sensitif, sehingga upstream `setup-gradle` hanya menyimpan data itu bila `cache-encryption-key` disediakan — jangan men-cache direktori proyek `android/.gradle` secara utuh tanpa menilai isi tersebut. Di runner CI ephemeral, configuration cache tanpa strategi cache untuk direktori proyeknya tidak memberi manfaat lintas-run, jadi jangan mengaktifkannya hanya untuk CI; pertimbangkan untuk development lokal bila kompatibel, atau di CI hanya bersama penilaian keamanan penyimpanan datanya. Untuk kompilasi C/C++ native yang berulang, React Native merekomendasikan ccache; di CI wajib memakai `compiler_check = content` karena timestamp tidak andal pada file hasil checkout baru, dan build tetap clean untuk menghindari cache beracun.
- **Cache `node_modules` di luar cache package manager — pola exact-hit:** cache `node_modules` hanya berguna bila step install dilewati pada exact hit, karena install package manager (mis. `npm ci`) menghapus pohon `node_modules` sebelum memasang ulang sehingga restore parsial pun terbuang percuma. Prosedurnya: (1) letakkan step `actions/cache` untuk path `node_modules` **sebelum** step install, dengan key berisi OS dan hash lockfile, manifest package manager (`package.json`), serta script `postinstall` yang mengubah `node_modules` bila script tersebut ada; (2) **tanpa** `restore-keys`, agar tidak membayar restore parsial yang pasti ditimpa install; (3) gate step install dengan `if: steps.<id-steps-cache>.outputs.cache-hit != 'true'` — pada exact hit, pohon hasil install termasuk hasil `postinstall` sudah ikut tersimpan sehingga aman dilewati; (4) cache package manager bawaan `setup-*` (mis. cache npm pada `setup-node`) tetap dipertahankan untuk mempercepat pengunduhan tarball pada jalur miss; (5) entry `node_modules` berukuran besar dan ikut menekan batas total cache repo, sedangkan entry baru hanya tersimpan bila job sukses — ukur durasi step install dari log run sebelum/sesudah penerapan dan pantau eviction sebelum menyatakan manfaatnya.
- **Cache Metro untuk bundling JavaScript — kondisional terukur:** path default cache Metro pada runner Linux adalah `/tmp/metro-cache` (`os.tmpdir()` + `metro-cache`). Key memuat hash lockfile, konfigurasi transpiler/bundler yang dipakai proyek (mis. `babel.config.js` bila ada), dan konfigurasi app; `restore-keys` memakai prefix yang sama. Metro mengunci hasil transformasi berbasis isi file dan konfigurasi, sehingga restore parsial dari run sebelumnya aman dipakai. Tambahkan hanya bila durasi step bundling terukur signifikan dari log run; hit-rate dan penghematan aktual wajib diverifikasi dari run workflow nyata, jangan diklaim dari isi YAML.
- **Cache Android SDK/NDK — tetap bersyarat:** tambahkan hanya setelah manfaatnya terukur dari log run dan key invalidasinya jelas (versi paket SDK/NDK diturunkan dari konfigurasi native proyek yang sebenarnya). Runner image umumnya sudah menyediakan SDK, jadi cache SDK tidak boleh diasumsikan selalu menghemat waktu.

Sumber resmi yang diperiksa pada 2026-12-10:
- https://docs.gradle.org/current/userguide/github-actions.html
- https://github.com/gradle/actions/blob/main/docs/setup-gradle.md
- https://docs.github.com/en/actions/reference/workflows-and-actions/dependency-caching
- https://reactnative.dev/docs/0.88/build-speed (sesuaikan nomor versi dengan React Native proyek)

## 5A. Workflow lint dan analisis statis Android/Expo

Workflow lint sebaiknya dipisahkan dari workflow yang menghasilkan APK. Pemeriksaan statis tidak perlu menghasilkan atau mengunggah APK.

### Satu workflow dengan beberapa job independen

Jika pengguna ingin hasil pemeriksaan terpisah, gunakan **satu file workflow** (misalnya `.github/workflows/lint.yml`) dengan beberapa job pada bagian `jobs:`. Tidak perlu membuat satu file workflow untuk setiap linter.

Pola lima job yang telah diterapkan pada repository referensi `mbadrudin170-jpg/scan_wifi`:

1. **ESLint** — instal dependency JavaScript dengan lockfile, lalu jalankan `npx eslint .`.
2. **TypeScript** — instal dependency, lalu jalankan `npx tsc --noEmit`.
3. **Android Lint** — siapkan Node.js, Java, Android SDK, dan cache Gradle; instal dependency; jika proyek Expo memakai CNG, hasilkan proyek Android dengan Prebuild; lalu jalankan task Android Lint yang benar-benar tersedia, misalnya `:app:lintDebug`.
4. **Kotlin/Java Compile** — siapkan toolchain Android dan dependency yang diperlukan; untuk Expo CNG, jalankan Prebuild; lalu jalankan task kompilasi Kotlin yang sesuai, misalnya `:app:compileDebugKotlin`. Jika pengguna juga meminta pemeriksaan Java, tambahkan task JavaCompile varian yang sama dalam invokasi Gradle yang sama, misalnya `:app:compileDebugJavaWithJavac`; task ini ikut memeriksa source Java template aplikasi dan dependency native meskipun tidak ada source Java di modul lokal proyek. Nama task adalah detail implementasi AGP — verifikasi dari daftar task proyek (`./gradlew :app:tasks`) pada run pertama, jangan diasumsikan permanen.
5. **Detekt dan ktlint** — jalankan Detekt untuk analisis statis Kotlin dan ktlint untuk aturan format/style pada direktori source Kotlin yang relevan.

Kelima job tersebut harus berdiri sendiri tanpa `needs:` yang membuatnya saling menunggu. Dengan begitu, kegagalan ESLint tidak mencegah TypeScript, Android Lint, Kotlin Compile, atau Detekt/ktlint dijalankan. GitHub Actions dapat menampilkan hasil tiap job secara terpisah. Jika tujuan pengguna memang ingin semua hasil diagnostik terkumpul, jangan menggabungkan kelima pemeriksaan menjadi satu rangkaian step dalam satu job yang berhenti pada error pertama.

### Prasyarat dan konfigurasi per job

- Job ESLint dan TypeScript membutuhkan runtime JavaScript serta instalasi dependency yang sesuai lockfile. Gunakan `npm ci` hanya jika proyek memang menggunakan npm dan memiliki `package-lock.json`; sesuaikan untuk package manager lain.
- Jangan memaksakan seluruh pola job dari repository referensi. Tambahkan job hanya untuk tool yang benar-benar terkonfigurasi pada proyek target; job untuk tool yang belum ada di proyek (mis. Detekt/ktlint tanpa konfigurasi Kotlin, atau Android Lint tanpa task yang terverifikasi) akan selalu gagal dan tidak membuktikan apa pun tentang kode. Pola minimal yang sah untuk proyek Expo adalah job independen ESLint, TypeScript, dan unit test tanpa `needs:` di antara ketiganya.
- Job unit test (misalnya Jest pada proyek Expo) dibuat sebagai job independen tersendiri dan menjalankan script test yang terdefinisi di `package.json`, misalnya `npm test -- --ci`; flag `--ci` mencegah penulisan snapshot baru dan mode watch. Prasyaratnya preset test terkonfigurasi (mis. `jest-expo`) dan file test benar-benar ter-track di repo. Jika proyek belum memiliki test sama sekali, jangan menambahkan job yang selalu gagal dengan pesan tidak ada test hanya demi kelengkapan — nyatakan prasyarat itu belum terpenuhi.
- Konfigurasi ESLint dapat berupa symlink ke file di submodule (mis. config di submodule `docs`). Periksa mode dan targetnya dengan `git ls-files -s <path>` (mode symlink `120000`) dan isi blob target sebelum menyusun job ESLint. Symlink relatif dapat diikuti di runner bila submodule di-checkout (`submodules: recursive`), tetapi symlink absolut ke path mesin lokal tidak dapat diikuti di runner CI. Untuk symlink absolut tersebut, salin file target dari submodule ke `eslint.config.js` sebagai step persiapan di runner; isi aturan yang dijalankan sama persis sehingga standar pemeriksaan tidak berubah. Alternatif permanennya adalah memperbaiki symlink repo menjadi relatif, tetapi perubahan repo itu memerlukan persetujuan pengguna dan tidak boleh dilakukan diam-diam dari workflow.
- Versi Node.js untuk job JavaScript: gunakan `node-version-file` hanya bila file versi (mis. `.nvmrc`) benar-benar ada di repo. Jika file itu tidak ada, samakan `node-version` dengan workflow yang sudah ada di repo target dan catat alasannya; jangan mengarang file versi atau memilih versi terbaru tanpa bukti kesesuaian.
- **File deklarasi generated yang di-ignore (mis. `expo-env.d.ts`) wajib dimaterialkan pada job ESLint/TypeScript.** Berkas yang berada di `.gitignore` tidak ikut checkout CI: tanpa referensi `expo/types` di dalamnya, rantai `process.env.*` kehilangan tipe `process` dan impor CSS (`@/global.css`) kehilangan `declare module '*.css'`, sehingga ESLint melaporkan `no-unsafe-*` dan TypeScript melaporkan `TS2882` pada kode yang sebenarnya valid lokal. Pola terpasang di repo ini adalah step `Siapkan berkas expo-env` (`.github/workflows/ci.yml:65` dan `.github/workflows/ci.yml:103`) yang menulis `/// <reference types="expo/types" />` hanya bila berkas belum ada, sebelum job ESLint/TypeScript berjalan. Periksa kesamaannya dengan `git ls-files` dan `.gitignore` proyek target; jangan meng-commit berkas generated hanya untuk CI tanpa keputusan pemilik repo, dan jangan melemahkan rule ESLint/type hanya karena berkas itu absen di runner.
- Job Android Lint dan Kotlin Compile memerlukan Java, Android SDK, Gradle Wrapper, serta konfigurasi Android proyek. Pilih versi berdasarkan konfigurasi aktual proyek, bukan menyalin versi dari contoh.
- Pada Expo dengan Continuous Native Generation (CNG), jalankan instalasi dependency terlebih dahulu, lalu `CI=1 npx expo prebuild --platform android --no-install` jika opsi tersebut didukung oleh versi Expo CLI proyek. `--no-install` menghindari instalasi dependency kedua setelah langkah instalasi terkunci.
- Jangan menjalankan Prebuild untuk proyek yang mengelola direktori `android/` secara langsung (bare/native-managed), kecuali ada alasan yang telah diverifikasi. Jangan menggunakan `--clean` sebelum memeriksa apakah perubahan native manual akan terhapus.
- Nama task Gradle seperti `:app:lintDebug` dan `:app:compileDebugKotlin` adalah contoh dari proyek Expo Android, bukan task universal. Periksa task yang tersedia, plugin Gradle, modul, dan varian proyek terlebih dahulu.
- Periksa `lintOptions`/`lint { abortOnError }` pada `build.gradle` proyek app dan setiap modul lokal (termasuk modul Expo lokal di `modules/*/android/build.gradle`) sebelum mengandalkan job Android Lint sebagai gerbang kegagalan. Nilai `false` pada modul lokal berarti temuan lint modul tersebut tidak menggagalkan build — analisis tetap berjalan, tetapi job tidak boleh dilaporkan sebagai bukti modul bebas temuan lint; pasangkan job lint dengan job kompilasi Kotlin/Java agar error kompilasi modul tetap tertangkap. Nilai bawaan AGP adalah `true` (https://developer.android.com/studio/write/lint). Untuk proyek CNG, periksa blok lint pada `android/app/build.gradle` hasil inspeksi prebuild per versi template (inspeksi versi yang dipakai saat itu, lalu hapus folder hasil inspeksi) dan jangan jadikan hasil inspeksi satu versi sebagai asumsi permanen.
- Pada proyek Expo dengan modul lokal, `:app:lintDebug` hanya melint modul aplikasi. Bila tujuan pemeriksaan mencakup kode modul lokal, tambahkan task lint modul yang benar-benar tersedia (mis. `:<nama-modul>:lintDebug`) pada invokasi Gradle yang sama; verifikasi nama proyek dari `settings.gradle`/`settings.gradle.kts` hasil prebuild, output Expo Autolinking, atau catatan task pada run CI sebelumnya, dan jangan menebak nama proyek. Bila `abortOnError false` ditemukan pada `build.gradle` modul yang ter-commit (bukan direktori `android/` hasil generate proyek CNG), tetapkan `true` secara persisten pada file modul tersebut agar temuan error lint modul menggagalkan job; keberadaan task lint modul dan bebas-errornya tetap wajib diverifikasi pada run CI pertama. **Batasi ABI pada invokasi lint** (`-PreactNativeArchitectures=arm64-v8a` bila target proyek hanya arm64): tanpa batas itu lint membangun native libraries semua ABI dan dapat menghabiskan disk runner (pernah gagal bukan oleh diagnostic lint, melainkan disk tersisa belasan MB saat menyalin `.so` x86). Pola terpasang: `./gradlew :app:lintDebug :album-art:lintDebug :newpipe-yt:lintDebug -PreactNativeArchitectures=arm64-v8a` di `.github/workflows/ci.yml:211`.
- Detekt dan ktlint harus diarahkan ke source Kotlin yang benar-benar dimiliki proyek. Jangan mengasumsikan semua proyek memakai path `modules/<nama-modul>/android/src/main/java`; periksa struktur source aktual.
- Jika Detekt CLI atau ktlint diunduh langsung, gunakan versi yang dipilih secara eksplisit, URL rilis upstream, unduhan yang gagal secara tegas, dan verifikasi kompatibilitas dengan versi Kotlin serta konfigurasi proyek. Jangan menjadikan versi contoh sebagai versi permanen.
- Sintaks Detekt CLI wajib diverifikasi dari `--help` versi yang dipakai sebelum menulis step workflow. Sebagai snapshot yang telah diperiksa pada 2026-12-11 untuk Detekt 1.23.8 (versi stabil terbaru dari GitHub API rilis upstream saat itu, dengan aset `detekt-cli-<versi>-all.jar`): beberapa path `--input` dipisahkan koma, `--build-upon-default-config` menggabungkan konfigurasi bawaan dengan `--config <file>`, dan `--max-issues 0` membuat setiap temuan menggagalkan job; ruleset formatting tidak aktif kecuali plugin formatting ditambahkan lewat `--plugins`. Cache jar hasil unduhan dengan key yang memuat versi Detekt, dan perbarui URL unduhan, nama aset, serta key cache sekaligus bila versi diubah. Snapshot versi ini bukan patokan permanen; periksa ulang rilis upstream dan `--help` pada saat implementasi.
- Detekt CLI tanpa `--classpath` berjalan dalam mode source-only: rule yang membutuhkan resolusi tipe (mis. sebagian pemeriksaan `potential-bugs` atas platform type dan safe-call) tidak berjalan efektif dan dapat terlewati secara diam-diam. Eksperimen terverifikasi pada source Kotlin modul lokal: rule aktif `ImplicitDefaultLocale` tidak menandai pemanggilan format string tanpa locale pada mode ini, sehingga mode source-only tidak boleh dilaporkan sebagai bukti null safety berbasis tipe; Android Lint melalui Gradle tetap pemeriksa type-aware utama. Bila resolusi tipe diperlukan, jalankan Detekt melalui plugin Gradle setelah prebuild/kompilasi sehingga classpath tersedia, verifikasi perilaku rule tersebut pada run pertama, dan laporkan keterbatasan mode source-only bila resolusi tipe belum diterapkan.
- Sebelum menetapkan konfigurasi Detekt baru, jalankan Detekt dengan konfigurasi bawaan sebagai analisis statis bila lingkungan mengizinkan, lalu kelompokkan temuan per ruleset sebelum memutuskan cakupan ruleset aktif. Perbaiki temuan kecil yang aman pada sumber, misalnya wrapper catch-rethrow murni yang ditandai `RethrowCaughtException`. Penentuan cakupan awal ruleset sesuai tujuan pemeriksaan (mis. hanya ruleset bug/runtime) harus dinyatakan eksplisit beserta alasannya; jangan menonaktifkan rule spesifik hanya untuk menyembunyikan temuan yang belum dinilai. Untuk `TooGenericExceptionCaught`, menangkap `Exception` di batas modul native yang meneruskan kegagalan ke JavaScript atau memakainya sebagai fallback adalah keputusan konfigurasi `exceptionNames` yang harus dinyatakan eksplisit dan dapat diketatkan pengguna, sedangkan menangkap `Error`, `Throwable`, atau `RuntimeException` tetap dapat dilarang. Periksa konfigurasi bawaan versi yang dipakai sebelum mengubah blok catch yang disengaja: pada Detekt 1.23.8, `EmptyCatchBlock` dan `SwallowedException` telah mengizinkan nama exception `_`, sehingga catch pembersihan resource atau log-sink dengan `_` tidak perlu diubah hanya demi rule tersebut.
- Bila pengguna meminta alat tambahan selain Android Lint/Detekt, evaluasi dari bahasa source aktual proyek: SpotBugs menganalisis bytecode JVM sehingga kelas hasil kompilasi Kotlin ikut dapat diperiksa, dengan potensi false positive dari null-check intrinsik Kotlin yang memerlukan filter berbasis bukti; Error Prone hanya bekerja pada source Java saat kompilasi `javac` sehingga bernilai rendah bila proyek tidak memiliki source Java lokal. Periksa daftar file `.kt`/`.java` aktual sebelum menambahkan alat khusus satu bahasa, dan verifikasi versi upstream saat implementasi.
- **Migrasi ke plugin Gradle Detekt 2.0 (`dev.detekt`) — kunci `build`/`maxIssues` sudah tidak valid:** Pada Detekt 2.x, config validation menolak blok `build` (`maxIssues`) dari 1.x dengan pesan bahwa properti itu tidak ada dan daftar properti yang diizinkan hanya berisi ruleset (`comments`, `complexity`, `config`, `console-reports`, `coroutines`, `empty-blocks`, `exceptions`, `naming`, `performance`, `potential-bugs`, `standard-library`, `style`), sehingga satu kunci lama yang tertinggal menggagalkan seluruh job sebelum kode diperiksa. Penanganannya: (1) hapus blok `build` dari `detekt.yml`, jangan menggantinya dengan kunci baru di YAML; (2) kegagalan build pada 2.x berbasis severity lewat properti extension Gradle `failOnSeverity` dengan nilai enum `Error`, `Warning`, `Info`, atau `Never`, dan nilai bawaan plugin adalah `Error` (`DEFAULT_FAIL_ON_SEVERITY`), sehingga satu temuan severity error sudah menggagalkan build; tetapkan secara eksplisit pada blok `detekt` di `build.gradle` tiap modul yang ter-commit, misalnya `failOnSeverity = dev.detekt.gradle.extensions.FailOnSeverity.Error`, agar maksud nol temuan tetap terlihat dan tidak bergantung pada bawaan; (3) daftar properti valid versi 2.0 ini diverifikasi dari kode sumber plugin resmi (`DetektExtension.kt` dan `DetektBasePlugin.kt` pada repo detekt/detekt) serta halaman konfigurasi 2.x, dan daftar ini dapat berubah antar alpha, jadi periksa ulang pada versi yang benar-benar dipakai; (4) pola path pada `config.setFrom(files(...))` tidak berubah, dan jangan mengarang properti `maxIssues` pada extension Gradle karena properti itu tidak ada pada extension 2.x. Aturan lama CLI 1.23.8 pada butir sebelumnya (flag `--max-issues 0`) hanya berlaku untuk jalur CLI 1.x, bukan untuk plugin Gradle 2.0.
- Cache Gradle dapat digunakan pada job yang menjalankan Gradle. Key cache perlu memasukkan file yang memengaruhi dependency dan konfigurasi Gradle, seperti wrapper, file Gradle, serta lockfile yang relevan. Pisahkan key per job bila diperlukan untuk menghindari cache yang tidak cocok; jangan menambahkan cache berlebihan tanpa manfaat jelas. Dua job paralel dengan input hash yang sama (mis. job lint dan job kompilasi dalam workflow yang sama) wajib memakai prefix key berbeda per job (mis. `gradle-ci-lint` dan `gradle-ci-compile`) karena entry cache hanya dapat disimpan sekali per exact key; `restore-keys` masing-masing memakai prefix jobnya sendiri.
- Setup Node.js, Java, Android SDK, dan cache hanya pada job yang membutuhkannya. Setiap job berjalan pada runner terpisah sehingga dependency dan hasil Prebuild tidak otomatis dibagikan antar-job.

### Trigger, permission, dan biaya CI

- Tentukan trigger sesuai kebijakan repo dan kebutuhan pengguna, misalnya `push`, `pull_request`, atau `workflow_dispatch`. Jangan menyalin trigger dari repo lain tanpa persetujuan/kebutuhan yang jelas.
- **Lewati workflow untuk perubahan dokumentasi murni dengan `paths-ignore`:** pada trigger `push` dan `pull_request`, `paths-ignore` dengan pola `'**.md'` membuat GitHub tidak membuat run sama sekali bila seluruh file pada push/PR adalah berkas `.md`; push campuran `.md` dengan kode tetap menjalankan workflow karena ada file di luar pola, dan `workflow_dispatch` tidak terpengaruh filter ini. Pola ini lebih aman daripada daftar `paths` eksplisit karena file penting yang terlupa dari daftar `paths` akan membuat CI diam-diam tidak berjalan. Perubahan pointer submodule tetap menjalankan workflow karena GitHub melihatnya sebagai satu entri perubahan, bukan isi file di dalamnya. Catatan status repo ini: filter tersebut terpasang pada `.github/workflows/ci.yml:11` dan `.github/workflows/ci.yml:16` dengan komentar penjelas di blok `on:`-nya.
- **Filter `paths` untuk menjalankan workflow build hanya pada perubahan relevan:** filter `paths` hanya dievaluasi GitHub pada event `push`, `pull_request`, dan `pull_request_target`; untuk `workflow_dispatch` filter path tidak ada dan run manual selalu berjalan. Workflow berjalan bila minimal satu file pada push cocok dengan pola; bila tidak ada satu pun yang cocok, GitHub tidak membuat run sama sekali sehingga build tidak memakan menit CI. Pola `**/*.kt`, `**/*.kts`, `**/*.java`, `**/*.gradle`, `**/gradle-wrapper.properties`, dan `**/gradle.properties` menangkap perubahan kode native dan build script pada modul lokal maupun folder native hasil prebuild bila suatu saat folder itu ter-commit. Pasangan wajib yang tidak boleh terlupa: `package.json` dan lockfile package manager karena workflow memasang dependency dari situ, file konfigurasi app seperti `app.json` karena folder native dihasilkan darinya pada proyek CNG, dan folder plugin config (misalnya `plugins/**`) bila plugin config menulis konfigurasi Gradle, ProGuard, atau R8 pada hasil prebuild. Risiko daftar `paths` yang kurang lengkap sama seperti risiko `paths-ignore` pada butir sebelumnya: file penting yang terlupa membuat build diam-diam tidak berjalan, jadi daftar pola wajib ditelaah ulang setiap kali struktur proyek berubah. Filter path tidak dievaluasi untuk push tag, dan push yang hanya mengubah file workflow itu sendiri tidak memicu run kecuali push yang sama juga menyertakan file yang cocok dengan pola. Pola terpasang pada workflow debug proyek ini di `.github/workflows/android-debug.yml:11` sampai `.github/workflows/android-debug.yml:28`, berdampingan dengan `workflow_dispatch` di `.github/workflows/android-debug.yml:6` agar build tetap bisa dipicu manual kapan pun. Sumber resmi: https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax
- **Build yang terpicu `push` dapat digerbang variabel repository.** Pola terpasang pada workflow debug repo ini: trigger `push` hanya cabang `main` (`.github/workflows/android-debug.yml:17`), dan job hanya benar-benar build bila `github.event_name == 'workflow_dispatch' || vars.ANDROID_DEBUG_OTOMATIS == 'true'` (`.github/workflows/android-debug.yml:34`); selain itu run berakhir *skipped* dan build tetap manual. Variabel diatur pemilik repo di Settings > Secrets and variables > Actions > Variables; nilai selain `'true'` berarti tidak ada build otomatis. Agent tidak boleh mengubah variabel ini, menjalankan workflow, atau memicu build dengan push/commit — memulai build hanya boleh pengguna sendiri dari halaman Actions.
- Gunakan permission minimum, misalnya `contents: read`, jika workflow hanya membaca source.
- Pilih nilai `cancel-in-progress` berdasarkan tujuan workflow, jangan menyamaratakan satu nilai untuk semua jenis run. Untuk workflow pemeriksaan (lint, pemeriksaan tipe, test) pada commit/ref yang sama, `cancel-in-progress: true` sesuai karena hasil run lama yang sudah digantikan pembaruan baru tidak perlu dilanjutkan dan menit CI dapat dihemat. Untuk workflow build APK manual yang menghasilkan artefak (misalnya workflow debug), pakai `cancel-in-progress: false` sebagai bawaan: run yang sedang berjalan dibiarkan selesai termasuk upload artefak, sedangkan run baru dalam group yang sama menunggu sebagai run *pending*. Pola terpasang pada workflow debug repo ini memakai group workflow/ref yang sama dengan `cancel-in-progress: false`, sehingga pemanggilan manual kedua saat build pertama masih berjalan tidak membatalkan build pertama itu.
- Ingat batas antrean bawaan: tanpa properti `queue`, hanya satu run yang boleh berstatus *pending* dalam satu group; bila run kedua sudah menunggu lalu datang run ketiga dalam group yang sama, run yang menunggu itu dibatalkan dan digantikan run terbaru meskipun `cancel-in-progress: false`. Nilai `false` hanya melindungi run yang sedang berjalan, bukan run yang menunggu. Bila beberapa run manual harus mengantre semua tanpa ada yang digantikan, tetapkan `queue: max` di samping group (maksimal 100 run *pending*; run tambahan setelah antrean penuh dibatalkan) dan jangan gabungkan dengan `cancel-in-progress: true` karena kombinasi itu tidak valid. Run dalam satu group diproses mengikuti waktu mulai menunggu (FIFO, pertama menunggu pertama dilayani), tetapi urutan akhirnya tidak dijamin.
- Susun nama group secara sengaja karena group menentukan run mana yang saling membatalkan atau mengantrekan. Pola group berisi nama workflow dan ref membuat run dari `push` dan `workflow_dispatch` pada branch yang sama berada dalam satu group, sehingga pemicu yang satu dapat memengaruhi pemicu lain; nama group juga tidak membedakan huruf besar dan kecil. Dokumentasi resmi mengizinkan `cancel-in-progress` berupa ekspresi dengan konteks yang diizinkan (misalnya `github`, `inputs`, `vars`) sehingga pembatalan dapat dibedakan antarperistiwa, tetapi perilaku ekspresi tersebut wajib diverifikasi pada run pertama. `concurrency` dapat diletakkan di level workflow untuk run secara keseluruhan atau di level job untuk job tertentu; pilih levelnya sesuai sasaran perlindungan dan periksa hasilnya pada run pertama, terutama bila ada job yang dilewati oleh kondisi `if`.
- Jangan menghapus blok `concurrency` hanya untuk menghindari pembatalan tanpa menilai akibatnya: tanpa group, run berjalan bersamaan dan memakai kuota runner secara paralel, serta dapat berebut menyimpan cache dengan key yang sama (misalnya cache Gradle exact key) atau mengunggah ke tag rilis yang sama. Untuk build artefak manual, antrean sekuensial dengan `cancel-in-progress: false` (ditambah `queue: max` bila antrean lebih dari satu run memang dibutuhkan) biasanya lebih aman daripada paralel penuh. Sumber resmi: https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency
- Lima job paralel mempercepat feedback dan mengisolasi hasil, tetapi setiap job memiliki runner serta proses setup sendiri. Pertimbangkan waktu dan kuota CI; jangan menyatakan pemisahan job mengurangi total penggunaan runner.
- Jangan menambahkan langkah build APK, signing, atau upload APK ke workflow lint. Build APK tetap berada pada workflow build yang terpisah.
- Jangan mengklaim semua pemeriksaan lolos sebelum memeriksa status masing-masing job dan log step yang gagal.

### Konteks `secrets` tidak tersedia pada `if:` dan pola keystore tetap opsional

Konteks `secrets` (nilai rahasia repositori) **tidak tersedia** pada `if:` level job maupun level step. Tabel ketersediaan konteks pada dokumentasi resmi hanya mencantumkan `github`, `needs`, `vars`, dan `inputs` untuk `jobs.<job_id>.if`, serta `github`, `needs`, `strategy`, `matrix`, `job`, `runner`, `env`, `vars`, `steps`, dan `inputs` untuk `jobs.<job_id>.steps.if`. Menulis kondisi keberadaan secret langsung pada `if:` step menghasilkan diagnostic error editor "Unrecognized named-value: 'secrets'" dan berpotensi membuat run ditolak sebelum step apa pun berjalan. Jangan memakai pola berikut:

```yaml
- name: Siapkan keystore penandatanganan
  if: ${{ secrets.ANDROID_KEYSTORE_BASE64 != '' }}
```

Pola yang benar: teruskan secret lewat `env:` step (konteks `secrets` memang tersedia pada `env:`), lalu uji variabel shell di dalam `run:` dan lewati pekerjaan secara efektif pada cabang kosongnya:

```yaml
- name: Siapkan keystore penandatanganan
  env:
    ANDROID_KEYSTORE_BASE64: ${{ secrets.ANDROID_KEYSTORE_BASE64 }}
    ANDROID_KEYSTORE_PASSWORD: ${{ secrets.ANDROID_KEYSTORE_PASSWORD }}
  run: |
    if [ -n "${ANDROID_KEYSTORE_BASE64}" ]; then
      python3 - <<'PYEOF'
    import base64
    import os
    import sys
    nilai = os.environ.get("ANDROID_KEYSTORE_BASE64", "")
    alfabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/="
    jumlah_dibuang = sum(1 for karakter in nilai if karakter not in alfabet)
    s = "".join(karakter for karakter in nilai if karakter in alfabet)
    print(f"Panjang base64 setelah pembersihan: {len(s)} karakter; karakter luar alfabet yang dibuang: {jumlah_dibuang}.")
    s += "=" * (-len(s) % 4)
    try:
        data = base64.b64decode(s, validate=False)
    except Exception:
        print("Isi secret bukan base64 yang valid; buat ulang nilainya dari berkas keystore yang sama.")
        sys.exit(1)
    if len(data) < 4 or not (data[:4] == bytes.fromhex("feedfeed") or data[0] == 0x30):
        print("Hasil decode bukan berkas keystore PKCS12 atau JKS yang dikenal.")
        sys.exit(1)
    jalur = os.path.join(os.environ["RUNNER_TEMP"], "<nama-berkas-keystore>")
    with open(jalur, "wb") as berkas:
        berkas.write(data)
    PYEOF
      if [ -n "${ANDROID_KEYSTORE_PASSWORD:-}" ]; then
        keytool -list -keystore "${RUNNER_TEMP}/<nama-berkas-keystore>" -alias "<alias>" -storepass:env ANDROID_KEYSTORE_PASSWORD >/dev/null 2>&1 || exit 1
      fi
    else
      echo "Secret belum dibuat; penandatanganan tetap dilewati."
    fi
```

- Secret yang belum dibuat dievaluasi menjadi string kosong (dokumentasi resmi: dereferensi properti yang tidak ada menghasilkan empty string), sehingga cabang `else` pada pola di atas aman dan build dapat tetap berjalan tanpa penandatanganan tetap. Pencatatan dari dua run gagal berurutan pada repo toko-apk: run pertama berhenti dengan `base64: invalid input` dari decode GNU biasa, lalu run kedua tetap gagal dengan pesan yang sama **sesudah** whitespace saja yang dibuang, membuktikan penyebabnya bukan hanya spasi/tab/carriage return (newline polos terbukti diterima decode GNU). Karena itu normalisasi whitespace saja tidak cukup: contoh di atas memakai Python untuk membuang semua karakter di luar alfabet base64 (termasuk kutip hasil tempelan), melengkapi padding yang hilang sampai kelipatan empat, lalu memvalidasi hasil decode dari awalan byte file (PKCS12 berawalan `0x30`, JKS berawalan `feedfeed`) dan membukanya dengan `keytool -list -storepass:env` bila secret kata sandi keystore terisi. Diagnostik yang boleh dicetak runner hanya panjang nilai ternormalisasi, jumlah karakter luar alfabet yang dibuang, dan ukuran hasil decode; isi nilai secret tidak pernah dicetak. Terverifikasi lokal dengan keystore sementara berkata sandi dikenal: nilai yang dikotori kutip, spasi, carriage return, dan tanpa padding berhasil ter-decode identik byte-per-byte, sedangkan kata sandi salah, isi bukan keystore, dan nilai kosong masing-masing berakhir dengan perilaku yang benar. Bila pemilik masih harus mengisi ulang secret, cara paling anti-rusak adalah menyalurkan berkas langsung tanpa tempelan visual, misalnya pemilik menjalankan `base64 -w 0 <berkas-keystore> | gh secret set <NAMA_SECRET>` dari terminal proyek; pembuatan atau pengisian secret tetap tindakan pemilik repositori, agent tidak menjalankannya dan tidak mencetak nilainya.
- Peringatan editor ber-severity rendah "Context access might be invalid: <NAMA_SECRET>" muncul selama secret tersebut memang belum ada pada pengaturan repositori; itu keadaan repositori, bukan error sintaks YAML. Jangan menekan peringatan itu dengan suppression, dan jangan memindahkan nilai rahasia ke `vars` (variabel repositori biasa yang bukan rahasia) hanya untuk menghilangkan peringatan. Peringatan berhenti setelah pemilik repositori membuat secret bernama sama dan editor memuat ulang daftar secret repositori.
- Pola keystore tetap untuk proyek Expo CNG agar SHA-1 (sidik jari sertifikat penandatanganan, dipakai layanan seperti Google Sign-In Android untuk mencocokkan OAuth client dengan package aplikasi) stabil antar-build:
  1. Berkas keystore dan kata sandinya tetap di luar repository; pola `.keystore` wajib masuk `.gitignore` dan agent tidak pernah mencetak atau menulis nilai secret ke berkas maupun log.
  2. Pemilik repositori menyimpan secret berisi isi keystore dalam satu baris base64 (pada GNU coreutils misalnya `base64 -w 0 <berkas-keystore>`; sesuaikan flag dengan sistem operasi yang dipakai), secret kata sandi keystore, dan secret kata sandi kunci alias. Alias yang bukan rahasia ditulis langsung pada `env:` workflow.
  3. Step dekode di atas menulis keystore ke folder temporer runner (`RUNNER_TEMP`, diekspos juga sebagai `runner.temp`) di luar workspace, sehingga berkas hasil dekode tidak pernah masuk artefak atau commit.
  4. Expo config plugin dengan `withAppBuildGradle` menyuntikkan blok `signingConfigs` ke `android/app/build.gradle` hasil Prebuild hanya bila seluruh variabel `ANDROID_SIGNING_*` terisi pada saat Prebuild. Blok Groovy membaca `System.getenv` saat Gradle berjalan, sehingga kata sandi tidak pernah tertulis pada berkas hasil generate. Tetapkan `signingConfig` yang sama pada `buildTypes` debug dan release bila kedua varian harus memakai SHA-1 yang sama.
  5. Variabel signing wajib ada pada **dua** step terpisah: step Prebuild (tempat plugin mengambil keputusan saat generate) dan step Gradle (tempat `System.getenv` dibaca saat runtime). Berkas plugin signing wajib ikut masuk `hashFiles` pada key cache Gradle karena mengubah hasil Prebuild.
  6. Tanpa secret yang lengkap, plugin tidak menyuntikkan blok signing apa pun dan build memakai penandatanganan debug bawaan, yang SHA-1-nya dapat berubah pada setiap build; OAuth client Android yang sudah terdaftar hanya cocok sampai build berikutnya. SHA-1 keystore tetap (diperoleh pemilik dari `keytool -list -v -keystore <berkas> -alias <alias>`) wajib didaftarkan pada console layanan yang membutuhkannya, dan keberhasilan akhir hanya terbukti dari run manual pengguna.
- Diagnosis kegagalan validasi kata sandi keystore pada runner setelah decode berhasil (terverifikasi pada repo toko-apk sampai run manual lolos melewati step penyiapan keystore): bila panjang hasil decode sudah cocok dengan berkas lokal dan awalan byte valid, tetapi `keytool -list -storepass:env` pada workflow gagal, jangan langsung menyimpulkan sintaks `:env` tidak didukung runner. Pesan lokal `Cannot find environment variable: <NAMA>` dari `keytool` justru membuktikan sufiks `:env` dikenali; pesan itu hanya berarti variabelnya belum ada atau belum diekspor pada shell yang menjalankan perintah. Buktikan dengan uji lokal tanpa mencetak kata sandi: isi variabel sementara lewat input tersembunyi (`read -s` lalu `export`), jalankan `keytool -list -keystore <berkas> -alias <alias> -storepass:env <NAMA_VAR_TMP>`, lalu `unset` variabelnya. Bila uji lokal itu menampilkan entri alias, sintaks didukung dan kata sandi yang diketik benar untuk storepass; kegagalan runner pada validasi yang sama kemudian paling mungkin karena nilai secret kata sandi keystore di GitHub berbeda dari kata sandi lokal (salah ketik kandidat, tertukar dengan kata sandi lama, atau sisa karakter tempelan). Isi ulang secret oleh pemilik satu per satu lewat prompt `gh secret set <NAMA_SECRET>` dengan mengetik manual dan menunggu prompt selesai sebelum perintah berikutnya, karena beberapa perintah yang ditempel sekaligus dapat tertelan sebagai nilai prompt yang sedang menunggu; verifikasi perubahan lewat waktu pada `gh secret list` (hanya nama dan waktu, tanpa nilai). Ingat batas diagnostik pola di atas: kesalahan asli `keytool` dibuang oleh pengalihan `>/dev/null 2>&1`, sehingga log runner hanya memperlihatkan pesan buatan workflow; permukaan kesalahan itu hanya diubah bila pengguna memintanya secara terpisah.
- Kata sandi kunci dan sidik jari sertifikat: pada pembuatan dengan `keytool -genkeypair`, menekan Enter pada prompt kata sandi kunci menetapkan kata sandi kunci sama dengan kata sandi keystore (spesifikasi resmi Oracle untuk `keytool`); bila saat pembuatan kata sandi kunci memang diketik berbeda, keduanya berbeda dan wajib dicatat terpisah. Dokumentasi resmi penandatanganan Android memperlakukan kata sandi keystore dan kata sandi kunci sebagai dua bidang terpisah pada `signingConfig`, jadi kegagalan pada step validasi keystore menunjuk storepass, sedangkan kegagalan sesudahnya pada langkah Gradle menunjuk keypass: isi hanya secret kata sandi kunci bila gejala berpindah ke tahap itu. Untuk sidik jari: `keytool -list` tanpa `-v` menampilkan SHA-256 (256 bit, 64 karakter heksadesimal), sedangkan `keytool -list -v` menampilkan SHA-1 (160 bit, 40 karakter heksadesimal) dan SHA-256 sekaligus. SHA-1 sudah terbukti lemah terhadap tabrakan (collision) sejak demonstrasi praktis 2017, tetapi pendaftaran klien OAuth Android pada Google Cloud Console meminta pasangan nama paket dan SHA-1, sehingga yang disalin untuk keperluan itu adalah baris SHA1, bukan SHA-256 bawaan `-list`. Sidik jari berasal dari sertifikat publik dan bukan rahasia, sehingga aman dibagikan; jangan pernah menukar baris SHA-1 dan SHA-256 saat menyalinnya ke console layanan.
- Sumber resmi: https://docs.github.com/en/actions/reference/workflows-and-actions/contexts (tabel Context availability untuk `jobs.<job_id>.if` dan `jobs.<job_id>.steps.if`, serta catatan dereferensi properti yang tidak ada menghasilkan string kosong); spesifikasi `keytool` Oracle: https://docs.oracle.com/en/java/javase/17/docs/specs/man/keytool.html (perilaku prompt kata sandi kunci); penandatanganan aplikasi Android: https://developer.android.com/studio/publish/app-signing (kata sandi keystore dan kata sandi kunci sebagai bidang terpisah).

### Integritas hasil pemeriksaan

- Pertahankan aturan ESLint, TypeScript, Android Lint, Detekt, dan ktlint. Perbaiki akar masalah pada source; jangan menghapus rule, menurunkan severity, mengecualikan file, atau menambahkan suppression hanya untuk membuat CI hijau.
- Bedakan fungsi pemeriksaan: ESLint memeriksa aturan JavaScript/TypeScript yang dikonfigurasi; TypeScript memeriksa tipe; Android Lint memeriksa diagnostic Android; Kotlin/Java Compile membuktikan source Kotlin (dan Java, bila task JavaCompile varian ikut dijalankan) dapat dikompilasi pada task/varian tersebut; Detekt menganalisis pola/kualitas kode Kotlin; ktlint memeriksa konvensi format Kotlin.
- Lolosnya Kotlin Compile tidak membuktikan seluruh pemeriksaan Detekt/ktlint lolos. Lolosnya Android Lint juga tidak menggantikan pemeriksaan ESLint atau TypeScript. Lolosnya Detekt CLI mode source-only juga tidak membuktikan rule berbasis resolusi tipe telah berjalan.
- Jika suatu job gagal, baca diagnostic lengkap dan konfigurasi terkait. Jangan menganggap seluruh kode Kotlin atau TSX bermasalah hanya berdasarkan satu job yang gagal.
- Catat job yang gagal dan job yang berhasil secara terpisah. Jika job tidak berjalan atau dibatalkan, jangan melaporkannya sebagai lulus.

### Referensi implementasi

Contoh implementasi lima job independen tersedia pada `mbadrudin170-jpg/scan_wifi`, file `.github/workflows/lint.yml` (commit `a7c8963`). Gunakan sebagai referensi pola pemisahan job, bukan template yang disalin mentah. Periksa ulang struktur proyek, task Gradle, path source Kotlin, versi tool, action, dan lockfile sebelum mengadaptasinya.

## 6. ABI dan kompatibilitas perangkat

Jika pengguna meminta arm64 saja:

- Target ABI harus `arm64-v8a`.
- Flutter: gunakan target platform `android-arm64`; verifikasi output APK.
- React Native/Expo: gunakan konfigurasi arsitektur React Native atau `abiFilters` yang benar-benar berlaku pada versi proyek.
- Jangan menyimpulkan ABI dari nama file artefak.
- Periksa isi APK, terutama direktori native library seperti `lib/arm64-v8a/`, dan pastikan ABI lain tidak ikut terpaket bila targetnya arm64-only.
- Jangan menambah ABI lain tanpa alasan kompatibilitas dan persetujuan pengguna.
- Jika pengguna menyebut tipe perangkat tertentu, verifikasi arsitektur CPU, versi Android/API, dan `minSdkVersion` perangkat tersebut sebelum menyimpulkan APK kompatibel.

Contoh parameter Gradle React Native (bukan perintah universal; verifikasi dukungan versi proyek):

```bash
./gradlew :app:assembleDebug -PreactNativeArchitectures=arm64-v8a
```

Contoh tersebut hanya untuk prosedur CI React Native/Expo, bukan Flutter dan bukan perintah build lokal.

Dokumentasi referensi React Native: https://reactnative.dev/docs/build-speed

## 7. Android SDK dan kegagalan versi

Saat terjadi kegagalan SDK:

1. Ambil `compileSdk`, `targetSdk`, `minSdk`, Build Tools, NDK, AGP, dan Gradle dari konfigurasi native yang benar-benar digunakan.
2. Periksa versi Flutter/Expo dan persyaratan Android yang sesuai.
3. Periksa paket yang tersedia pada runner. Bedakan API level dengan nama paket SDK; jangan menebak suffix versi.
4. Instal paket dengan nama persis yang tersedia.
5. Jika versi yang diperlukan tidak tersedia, cari versi kompatibel berdasarkan dokumentasi resmi framework dan toolchain.
6. Jangan menurunkan atau menaikkan versi utama secara sepihak. Jelaskan bukti, dampak, dan pilihan perbaikannya.

### Penamaan paket platform mulai Android API 37

Mulai API level 37, paket platform di indeks repositori Android memakai akhiran versi minor pada nama paketnya. Untuk compileSdk 37 (misalnya Expo SDK 58), nama yang dapat dipasang `sdkmanager` adalah `platforms;android-37.0` (juga tersedia `37.1` dan `37.2` pada channel yang sama), sedangkan `platforms;android-37` polos **tidak ada** sebagai paket yang dapat dipasang. Gejalanya step penyiapan SDK gagal dengan peringatan Failed to find package 'platforms;android-37' dan proses `sdkmanager` berakhir dengan exit code 1 sebelum paket sesudahnya dipasang. Level API dan versi paket adalah dua hal berbeda: dokumentasi Expo SDK 58 menetapkan compileSdkVersion 37, tetapi nama paket platformnya tetap berformat minor.

Aturan terpakainya:

- Saat menulis input `packages` pada step setup Android SDK untuk proyek dengan compileSdk 37, pakai `platforms;android-37.0` yang berpasangan dengan `build-tools;37.0.0` (nama build-tools tetap polos dan tersedia), dan terapkan nama yang sama pada semua workflow yang memasang SDK, bukan hanya workflow debug.
- Jangan menyalin pola API 36 ke bawah yang memakai nama polos seperti `platforms;android-36` tanpa memeriksa indeks terkini. Verifikasi keberadaan paket dari elemen remotePackage pada indeks `repository2-3.xml` resmi Google (atribut path paket), bukan dari kemunculan string nama paket di berkas indeks karena nama paket yang sama dapat muncul pada elemen lain tanpa menjadi paket yang dapat dipasang.
- Nama paket minor dapat berubah seiring rilis Android berikutnya, jadi periksa ulang indeks resmi saat mengganti level API dan jangan menganggap `37.0` permanen untuk semua proyek masa depan.

Kasus ini terverifikasi pada diagnosis run debug repo toko-apk: step Setup Android SDK gagal pada paket polos tersebut, sedangkan pemeriksaan indeks resmi menunjukkan hanya bentuk minor yang terdaftar pada channel stabil. Keberhasilan build sesudah perbaikan tetap harus dibuktikan oleh run manual pengguna karena kegagalan berikutnya dapat muncul pada step Prebuild atau Gradle.

## 8. Perbandingan repositori referensi

Ketika pengguna menyebut repo referensi:

1. Baca workflow, konfigurasi framework, konfigurasi Android, lockfile, dan file build yang relevan pada kedua repo.
2. Pastikan framework kedua repo sama sebelum menyalin langkah khusus framework.
3. Bandingkan runtime, dependency, versi SDK, Java, Gradle/AGP, ABI, jenis build, signing, cache, dan lokasi artefak.
4. Untuk submodule, bandingkan SHA yang dipatok oleh commit parent/workspace; jangan membandingkan dengan HEAD branch submodule yang belum tentu digunakan.
5. Pisahkan pola umum yang dapat disamakan dari konfigurasi yang harus berbeda.
6. Terapkan hanya perubahan yang didukung bukti. Nyatakan dengan jelas jika ada bagian yang belum dapat diverifikasi.

## 9. Validasi APK

Sebelum menyatakan workflow berhasil, periksa:

- Proses build benar-benar berakhir sukses.
- APK ditemukan pada lokasi output aktual dan ukurannya lebih dari nol.
- APK dapat dibaca sebagai arsip ZIP dan memiliki struktur APK yang benar.
- APK lolos verifikasi signature dengan `apksigner verify` jika Android Build Tools tersedia.
- Metadata APK diperiksa dengan `apkanalyzer` atau `aapt`, termasuk application ID dan minimum SDK.
- Untuk aplikasi yang memakai native modules, periksa library native di dalam APK serta ABI yang terkandung; nama workflow dan parameter Gradle bukan bukti ABI.
- Untuk target arm64-only, pastikan semua native shared libraries menggunakan `lib/arm64-v8a/` dan tidak ada ABI lain yang tidak diminta.
- File yang di-upload harus berasal dari job dan commit yang sama, bukan APK lama yang sudah ada di repository atau workspace.
- Application ID/package name sesuai konfigurasi aplikasi.
- Mode/jenis build sesuai permintaan.
- ABI di dalam APK sesuai target.
- `minSdkVersion` kompatibel dengan perangkat target.
- Signing sesuai kebutuhan distribusi.
- Path upload cocok dengan lokasi output.
- Upload gagal secara jelas jika APK tidak ditemukan.
- Untuk Expo/EAS, pastikan file yang diunduh benar-benar APK, bukan AAB yang salah diberi ekstensi.

Gunakan `apkanalyzer`, `aapt`, atau alat Android lain yang tersedia pada runner untuk memeriksa metadata. Pemeriksaan ukuran dan nama file saja tidak membuktikan APK valid. Jangan menganggap APK kecil otomatis rusak atau APK besar otomatis benar.

### Diagnosis pesan "There was a problem parsing the package"

Jangan langsung menyimpulkan penyebabnya. Periksa secara berurutan:

1. Pastikan file yang diunduh adalah APK, bukan AAB, HTML error page, atau arsip lain.
2. Periksa integritas ZIP/APK dan pastikan proses build serta upload tidak terpotong.
3. Periksa `minSdkVersion` dibandingkan versi Android perangkat.
4. Periksa ABI native library di dalam APK dibandingkan arsitektur perangkat.
5. Periksa AndroidManifest, package name, dan signature APK.
6. Periksa apakah APK hasil build sesuai varian/flavor yang dimaksud dan bukan artefak dari job lama.

Ikon aplikasi yang tidak tampil merupakan masalah yang perlu diperiksa terpisah pada manifest, launcher activity, dan resource icon. Ikon yang hilang sendiri tidak membuktikan APK rusak. Demikian pula, ukuran file saja tidak cukup untuk menentukan validitas APK.

Instalasi dan pengujian pada perangkat fisik hanya boleh dinyatakan berhasil jika benar-benar dilakukan. Karena build tidak boleh dilakukan lokal, gunakan hasil workflow cloud dan bukti log/artefak untuk analisis; jangan mengklaim instalasi perangkat telah diuji.

## 10. Format laporan

Sampaikan:

1. **Temuan:** masalah dan lokasi file.
2. **Perubahan:** file yang diubah dan alasan teknis.
3. **Validasi:** pemeriksaan yang benar-benar dijalankan beserta hasilnya.
4. **Belum terverifikasi:** hal yang memerlukan workflow berjalan atau pengujian perangkat.

Jangan mengklaim build, instalasi, atau pengujian perangkat berhasil jika belum dilakukan.

## Rujukan resmi

Gunakan dokumentasi sesuai framework dan versi proyek. Utamakan dokumentasi resmi dan halaman rilis upstream:

- GitHub Actions setup-java: https://github.com/actions/setup-java
- Flutter Android deployment: https://docs.flutter.dev/deployment/android
- Expo APK build: https://docs.expo.dev/build-reference/apk/
- Expo EAS configuration: https://docs.expo.dev/eas/json/
- Expo Continuous Native Generation: https://docs.expo.dev/workflow/continuous-native-generation/
- React Native Android build architecture: https://reactnative.dev/docs/build-speed
- Perbedaan sumber JavaScript release build, development build, dan Expo Go: https://docs.expo.dev/eas/simulators/how-it-works/builds-and-bundles.md
- Koneksi development build ke Metro lewat launcher screen dan QR: https://docs.expo.dev/develop/development-builds/use-development-builds.md
- Perilaku `preventAutoHideAsync` dan `hideAsync` Expo SplashScreen SDK 58: https://docs.expo.dev/versions/v58.0.0/sdk/splash-screen.md
- Panduan resmi Expo FYI untuk splash menggantung karena `hideAsync` tidak tercapai: https://github.com/expo/fyi/blob/main/splash-screen-hanging.md
- Gradle on GitHub Actions (`setup-gradle` v6, provider enhanced/basic): https://docs.gradle.org/current/userguide/github-actions.html
- gradle/actions `setup-gradle` (cache providers, cleanup, strategi key): https://github.com/gradle/actions/blob/main/docs/setup-gradle.md
- GitHub dependency caching (batas 10 GB, eviksi 7 hari, scope branch): https://docs.github.com/en/actions/reference/workflows-and-actions/dependency-caching

## Checklist

- [ ] Aturan repo, memori proyek, dan skill terkait telah dibaca.
- [ ] Framework dikenali dengan benar: Flutter atau Expo.
- [ ] Prosedur khusus framework tidak tercampur.
- [ ] Jenis build dan target ABI sudah jelas.
- [ ] Versi toolchain mengikuti proyek dan dokumentasi resmi.
- [ ] Versi GitHub Actions masih didukung dan tidak deprecated.
- [ ] Branch, submodule, dan lockfile ditangani dengan benar.
- [ ] Submodule privat di-checkout dengan token dari secret pemilik repositori pada setiap step checkout rekursif di semua workflow.
- [ ] Tidak ada konteks `secrets` pada `if:` level job maupun step; penjagaan keberadaan secret memakai `env:` ditambah uji variabel shell di dalam `run:`, dan peringatan editor "Context access might be invalid" untuk secret yang belum dibuat tidak diperlakukan sebagai error sintaks maupun ditekan dengan suppression.
- [ ] Bila penandatanganan tetap dipakai: keystore hanya berasal dari Secrets dan didekode ke folder temporer runner, berkas keystore lokal ter-`.gitignore`, plugin signing kondisional terdaftar di konfigurasi Expo, variabel signing ada pada step Prebuild dan step Gradle, berkas plugin masuk `hashFiles` cache Gradle, dan tidak ada nilai secret tertulis pada berkas hasil generate.
- [ ] Bila validasi keystore pada runner gagal padahal decode cocok: uji lokal `-storepass:env` dengan variabel sementara terisi membedakan kata sandi salah dari sintaks yang tidak didukung, pesan `Cannot find environment variable` dibaca sebagai variabel belum ada atau belum diekspor (bukan sintaks salah), dan secret kata sandi diisi ulang pemilik satu per satu lewat prompt dengan verifikasi waktu `gh secret list`.
- [ ] Kata sandi kunci tidak diasumsikan sama atau berbeda dari kata sandi keystore tanpa bukti cara pembuatan keystore; sidik SHA-1 untuk pendaftaran OAuth Android diambil dari `keytool -list -v` dan tidak tertukar dengan SHA-256 bawaan `keytool -list`.
- [ ] Cache sesuai framework dan memiliki invalidasi yang tepat.
- [ ] Tidak ada build lokal, SDK, atau symlink yang dipaksakan.
- [ ] Prebuild Expo tidak menghapus perubahan native.
- [ ] Flavor, signing, environment, dan entry point Flutter diperiksa jika relevan.
- [ ] Expo Development Build memakai `expo-dev-client` dan bukan disamakan dengan Expo Go.
- [ ] `expo-dev-client` serta native dependencies sudah tercatat dalam manifest dan lockfile; CI hanya menggunakan instalasi terkunci.
- [ ] Jenis APK tidak disalahartikan sebagai aplikasi mandiri: APK debug/development memuat JavaScript dari Metro dan butuh `expo-dev-client` untuk launcher/QR, sedangkan APK release memuat bundle tertanam.
- [ ] Peer dependency submodule yang terjangkau dari entry aplikasi sudah ada pada manifest host dan lockfile, `npx expo install --check` lolos, dan tidak ada error modul tidak ditemukan pada pemeriksaan tipe.
- [ ] Splash menggantung didiagnosis berurutan dari jenis APK, koneksi Metro, keberadaan `expo-dev-client` pada binary terpasang, log bundle Metro, dan jaminan `hideAsync` selalu tercapai di JavaScript.
- [ ] Expo local module memakai `expo-module.config.json` sesuai skema; Android memakai array `modules` berisi nama kelas lengkap.
- [ ] Expo Autolinking berhasil menemukan dan me-resolve modul untuk Android sebelum Gradle build.
- [ ] `abortOnError` lint proyek app dan modul lokal sudah diperiksa sebelum job Android Lint dijadikan gerbang kegagalan.
- [ ] Native module menggunakan API async ketika operasi berpotensi memblokir thread dan JS menerima tipe Promise yang sesuai.
- [ ] Versi setiap GitHub Action diperiksa dari rilis upstream pada tanggal perubahan.
- [ ] Format APK dipastikan; AAB tidak salah dianggap APK.
- [ ] APK ditemukan dan divalidasi sebelum upload.
- [ ] Nama file workflow dan nama artefak sama antara script `build_apk` (`WORKFLOW_FILE`/`ARTIFACT`) dan repository, dan file workflow sudah ada di default branch remote.
- [ ] Laporan membedakan hasil teruji dan belum terverifikasi.
## Kegagalan umum Expo/React Native

- `react-native-track-player` 4.1.2 gagal compile Kotlin dengan error `Arguments.fromBundle` menerima `Bundle?` padahal `Bundle` non-null. Perbaikan: tambahkan `!!` pada `originalItem` di `MusicModule.kt` melalui script `scripts/patch-track-player.js` yang dijalankan oleh `postinstall`.

- `expo-permissions` ^14.4.0 tidak kompatibel dengan Expo SDK 58 (`ExportedModule`/`ExpoMethod` tidak ada) — hapus dependensi jika tidak dipakai di `src`.

- `build_apk` gagal ekstraksi artefak dengan "file exists" karena APK lama di subfolder (`apk/debug/`) tidak terhapus — gunakan `find "$OUTPUT_DIR" -type f -name '*.apk' -delete` sebelum `gh run download`, serta pencarian rekursif untuk rename/download/cloudscreen.

- `build_apk --debug` (atau `--release`) gagal HTTP 404 `workflow <file> not found on the default branch` sebelum build dimulai — penyebab: nama file workflow yang dicari script (`WORKFLOW_FILE`, mis. `android-debug.yml`) tidak ada di default branch remote, baik karena nama file di repository berbeda (mis. workflow masih bernama `android.yml`) maupun karena file workflow baru belum di-commit/push. Diagnosis: bandingkan `WORKFLOW_FILE`/`ARTIFACT` pada script dengan isi `.github/workflows/` dan keberadaan file di default branch remote, mis. `git cat-file -e origin/main:.github/workflows/<file>` atau `git ls-files .github/workflows/`. Perbaikan: samakan nama file workflow dan nama artefak dengan script (atau sebaliknya) seperti pada kontrak di bagian Helper script build APK.

- **Jangan secara manual membuat `android/app/src/main/AndroidManifest.xml` saat proyek menggunakan Expo Prebuild (CNG).** Expo menghasilkan manifest ini otomatis selama prebuild. Membuatnya secara manual menyebabkan `ManifestMerger2$MergeFailureException` pada tugas `:app:processDebugMainManifest` dan build Gradle gagal. Jika file `AndroidManifest.xml` manual sudah ada, hapus sebelum menjalankan prebuild kembali.

- **Jangan membuat Expo config plugin (mis. `plugins/with-*.js`) yang menghasilkan struktur XML tidak valid.** Config plugin yang salah dapat menempatkan `<uses-permission>` di luar elemen `<manifest>` atau membungkus manifest dengan elemen `<root>` palsu, sehingga build Gradle gagal pada pemrosesan manifest. Gunakan `android.permissions` di `app.json` untuk menambahkan permission standar Android, atau buat Expo local module di `modules/<nama-modul>/` dengan `expo-module.config.json` dan `META-INF/services/expo.modules.kotlin.modules.Module` untuk native module kustom.

- **`NativeModules.<NamaModul>` bernilai `null` saat runtime di development build yang belum dibangun ulang.** Jika native module Kotlin baru baru ditambahkan di `modules/<nama-modul>/`, Expo Go maupun development build lama tidak akan memuat modul tersebut, sehingga pemanggilan JavaScript gagal dengan `TypeError: Cannot read property '<fungsi>' of null`. Solusi: tambahkan `requireNative()` guard di bridge TypeScript yang melempar error jelas jika modul null, lalu build ulang APK development melalui GitHub Actions (`android-debug.yml`) sehingga native module baru dimasukkan ke dalam binary.

- **Untuk native module kustom Expo (Kotlin), gunakan struktur local module di `modules/<nama-modul>/`**, bukan config plugin. File yang diperlukan: `package.json`, `expo-module.config.json` (dengan `android.modules` berisi nama kelas lengkap), dan `META-INF/services/expo.modules.kotlin.modules.Module` (berisi nama kelas lengkap). Daftarkan direktori module di `package.json` root melalui `expo.autolinking.nativeModulesDir`.

## Helper script build APK

- Script `docs/script/build_apk` memicu workflow GitHub Actions lalu mengunduh artefak.
- Dukungan opsi mode build: `--debug`, `--release`, atau tanpa argumen untuk menu interaktif.
  - Tanpa argumen: menu interaktif menggunakan `select` (Debug / Release / Keluar), pengguna hanya mengetik nomor pilihan.
  - `--debug`: workflow `android-debug.yml`, artefak `apk-debug-arm64`.
  - `--release`: workflow `release.yml`, artefak `apk-release-arm64`.
- Artefak harus sama dengan `name` pada step `upload-artifact` di workflow yang dipakai.
- Nama file workflow dan nama artefak adalah kontrak antara script dan repository: keduanya harus sama persis. `gh workflow run`/`gh run list --workflow` mencari workflow berdasarkan nama file, sedangkan `gh run download -n` mencari artefak berdasarkan nama artefak.
- Prasyarat: file workflow harus sudah ada di default branch remote (mis. `origin/main`) agar script dapat menemukannya. File workflow yang hanya ada di working tree lokal menghasilkan HTTP 404 yang sama seperti nama file yang salah, karena `gh` memeriksa keberadaan workflow di remote, bukan di lokal.
- Saat membuat atau mengganti nama workflow untuk script ini, samakan kedua sisi: rename file workflow di repository beserta nama artefaknya, atau ubah `WORKFLOW_FILE`/`ARTIFACT` pada script. Pilih satu sisi sebagai sumber kebenaran dan jangan membiarkan keduanya berbeda. Nama tampilan `name:` pada YAML tidak dipakai script; yang menentukan adalah nama file.
- `expo-dev-client` sudah terpasang lewat `npm ci`; tidak perlu step instalasi terpisah.
- Batasan ABI memakai `-PreactNativeArchitectures=arm64-v8a` dan harus diverifikasi dari isi APK (`lib/arm64-v8a/` saja).

## Contoh: Workflow GitHub Actions Build APK Debug Expo (tanpa EAS)

Untuk proyek Expo SDK 58 + React Native 0.88.1 yang menggunakan Continuous Native Generation, workflow berikut build APK debug arm64-v8a via GitHub Actions + Gradle, tidak perlu EAS Build cloud.

File: `.github/workflows/android-debug.yml`

```yaml
name: Build APK Debug Android

on:
  workflow_dispatch:

permissions:
  contents: read

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout dengan submodule
        uses: actions/checkout@v7
        with:
          submodules: recursive
          token: ${{ secrets.SUBMODULE_TOKEN || github.token }}

      - name: Setup Node.js
        uses: actions/setup-node@v7
        with:
          node-version-file: '.nvmrc'
          cache: 'npm'

      - name: Install dependency
        run: npm ci

      - name: Setup Java
        uses: actions/setup-java@v6
        with:
          distribution: 'temurin'
          java-version: '17'

      - name: Setup Android SDK
        uses: android-actions/setup-android@v4

      - name: Expo Prebuild
        run: CI=1 npx expo prebuild --platform android

      - name: Cache Gradle
        uses: actions/cache@v6
        with:
          path: |
            ~/.gradle/caches
            ~/.gradle/wrapper
          key: ${{ runner.os }}-gradle-debug-${{ hashFiles('package-lock.json', 'android/**/*.gradle*', 'android/**/gradle-wrapper.properties') }}
          restore-keys: |
            ${{ runner.os }}-gradle-debug-

      - name: Build APK debug arm64-v8a
        run: cd android && ./gradlew :app:assembleDebug -PreactNativeArchitectures=arm64-v8a

      - name: Cari APK
        run: find android/app/build/outputs/apk -type f -name '*.apk'

      - name: Upload artefak APK debug
        uses: actions/upload-artifact@v7
        with:
          name: apk-debug-arm64
          path: android/app/build/outputs/apk/debug/*.apk
          if-no-files-found: error
```

File pendukung: `.nvmrc` berisi versi Node.js (mis. `22`, karena Expo SDK 58 memerlukan Node >=22.13.0).

Catatan penting:

- `eas.json` **tidak diperlukan** jika build dilakukan via GitHub Actions + Gradle langsung. EAS hanya diperlukan jika menggunakan EAS Build cloud.
- `submodules: recursive` diperlukan karena proyek ini menggunakan submodule `docs`. Bila submodule lain berstatus privat, tambahkan baris `token` dari secret pemilik repositori pada step checkout ini seperti subbagian checkout submodule privat di bagian 4.
- `expo-dev-client` sudah ada di `package.json` dan terpasang via `npm ci`; tidak perlu step instalasi terpisah.
- `npx expo prebuild --platform android` menghasilkan direktori native karena proyek menggunakan CNG. Jangan tambah `--clean` tanpa memeriksa dampak perubahan native manual.
- Step Cache Gradle diletakkan **setelah** Prebuild dan key-nya memuat `package-lock.json` serta pola Gradle di dalam `android/`, karena proyek ini CNG sehingga file Gradle tersebut belum ada sebelum prebuild. Lihat subbagian "Cache Gradle: manual `actions/cache` vs `setup-gradle`" di bagian 5.
- Gradle wrapper berada di dalam direktori `android/` (hasil prebuild), bukan di root repo. Jalankan `./gradlew` dari dalam `android/`, contoh: `cd android && ./gradlew :app:assembleRelease -PreactNativeArchitectures=arm64-v8a`. Jangan panggil `./gradlew` dari root repo karena akan gagal dengan "No such file or directory".
- Versi GitHub Action (`checkout@v7`, `setup-node@v7`, `setup-java@v6`, `cache@v6`, `upload-artifact@v7`, `setup-android@v4`, `softprops/action-gh-release@v2`) harus diverifikasi dari rilis upstream sebelum digunakan di proyek lain.
- Artefak APK di-upload dengan `if-no-files-found: error` agar build gagal ditangkap jelas, tidak disamarkan sebagai sukses.

## Contoh: Workflow Release APK Expo (publish ke GitHub Release)

Workflow ini dipicu saat rilis GitHub diterbitkan (`release: published`) atau secara manual (`workflow_dispatch`), lalu build APK release dan unggahnya sebagai aset rilis.

File: `.github/workflows/release.yml`

```yaml
name: Release APK Android

on:
  release:
    types: [published]
  workflow_dispatch:
    inputs:
      tag_name:
        description: 'Tag rilis'
        required: false
        default: ''

permissions:
  contents: write

jobs:
  build-and-release:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout dengan submodule
        uses: actions/checkout@v7
        with:
          submodules: recursive
          token: ${{ secrets.SUBMODULE_TOKEN || github.token }}

      - name: Setup Node.js
        uses: actions/setup-node@v7
        with:
          node-version-file: '.nvmrc'
          cache: 'npm'

      - name: Install dependency
        run: npm ci

      - name: Setup Java
        uses: actions/setup-java@v6
        with:
          distribution: 'temurin'
          java-version: '17'

      - name: Setup Android SDK
        uses: android-actions/setup-android@v4

      - name: Expo Prebuild
        run: CI=1 npx expo prebuild --platform android

      - name: Cache Gradle
        uses: actions/cache@v6
        with:
          path: |
            ~/.gradle/caches
            ~/.gradle/wrapper
          key: ${{ runner.os }}-gradle-release-${{ hashFiles('package-lock.json', 'android/**/*.gradle*', 'android/**/gradle-wrapper.properties') }}
          restore-keys: |
            ${{ runner.os }}-gradle-release-

      - name: Build APK release arm64-v8a
        run: cd android && ./gradlew :app:assembleRelease -PreactNativeArchitectures=arm64-v8a

      - name: Cari APK
        run: find android/app/build/outputs/apk -type f -name '*.apk'

      - name: Upload APK ke GitHub Release
        uses: softprops/action-gh-release@v2
        with:
          tag_name: ${{ github.event.inputs.tag_name || format('release-{0}', github.run_id) }}
          files: android/app/build/outputs/apk/release/*.apk
          fail_on_unmatched_files: true
          draft: false
          prerelease: false
          generate_release_notes: true

      - name: Upload artefak APK release
        uses: actions/upload-artifact@v7
        with:
          name: apk-release-arm64
          path: android/app/build/outputs/apk/release/*.apk
          if-no-files-found: error
```

Perbedaan dengan workflow `android-debug.yml`:

- Trigger: `release` (published) + `workflow_dispatch` (dengan input `tag_name`), bukan hanya `workflow_dispatch`.
- `permissions: contents: write` diperlukan untuk menulis aset ke rilis GitHub.
- Menggunakan `softprops/action-gh-release@v2` untuk mengunggah APK langsung sebagai aset rilis, bukan hanya `upload-artifact`.
- Cache key menggunakan sufiks `gradle-release` agar pisah dari workflow debug.
- `fail_on_unmatched_files: true` memastikan gagal jika APK tidak ditemukan.
- Step tambahan `upload-artifact` agar artefak juga bisa diunduh via `gh run download` dari script `build_apk`.

Jika rilis dibuat melalui GitHub UI dengan tag, workflow akan otomatis build dan sertakan APK sebagai aset unduhan di halaman rilis.
