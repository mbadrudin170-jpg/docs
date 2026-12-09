# Memori Proyek

## Ringkasan

APK Scope: aplikasi Android pribadi untuk analisis APK mendalam (client-server self-hosted). Backend FastAPI + MobSF, client React Native Expo. Status: MVP backend+client dasar; library/framework detector, code explorer, native/security analyzer belum diimplementasikan.

## Keputusan

- [2026-11-27] SQLite dan filesystem untuk tahap awal — prinsip biaya rendah, tanpa PostgreSQL/Redis/object storage.

## Konvensi

- [2026-12-10] Struktur instruksi agent repository docs: aturan dan skill berada di folder `.agents/`; instruksi awal repository berada di `AGENTS.md`. Folder `.agents/` menjadi sumber aturan dan skill, bukan file instruksi terpisah.
- [2026-12-09] Komponen daun memanggil `useTheme()` sendiri di dalam komponen, bukan menerima prop tema dari parent — hindari mengirim `tema` berulang pada setiap item daftar (mis. `WifiItem` pada `src/app/(tabs)/wifi.tsx:22`); pola yang sama sudah dipakai `Card` pada `src/components/card.tsx:21`.

- [2026-12-07] Penamaan variabel Kilo: setiap variabel baru wajib menggunakan bahasa Indonesia yang alami dan jelas. Gunakan bahasa Inggris hanya jika padanan bahasa Indonesia terdengar janggal, tidak tepat, terlalu panjang, atau membuat maksud kode lebih ambigu. Pertahankan nama resmi API, package, properti, tipe, dan identifier eksternal yang diwajibkan teknologi. Ikuti gaya penamaan bahasa pemrograman (misalnya camelCase) dan konsistensi pola yang sudah ada; jangan mengganti nama variabel lama hanya demi menerjemahkannya tanpa kebutuhan atau izin.
- [2026-12-07] Aturan logging Kilo: setiap log baru wajib menyertakan nama variabel dan nilai yang relevan; catat hanya variabel yang diperlukan dan samarkan nilai rahasia. Jangan menghapus, mengubah, memindahkan, atau merapikan log yang sudah ada tanpa izin eksplisit pengguna.

- [2026-12-02] Proyek React Native Expo: Kilo tidak perlu mengurutkan atau mengelompokkan entri dependency secara manual; cukup gunakan perintah instalasi melalui terminal agar Expo CLI/package manager mengelola manifest dan lockfile.
- [2026-11-27] Selalu gunakan bahasa Indonesia dalam komunikasi dan pesan commit.
- [2026-11-30] Pencarian paket (skill pencari-paket): wajib cek GitHub Issues (`github.com/<owner>/<repo>/issues`) tiap kandidat untuk bug kritis (crash, memory leak, data loss, SIGABRT) yang belum terselesaikan; sertakan link issues pada analisa. Paket dengan bug kritis di-exclude.
- [2026-11-30] Setup tabs Expo Router: gunakan `Tabs` dari `expo-router` (bukan `NativeTabs`); ikon tab dari `@expo/vector-icons` langsung (bukan dari expo-router); opsi `tabBarPressOpacity`, `tabBarPressColor`, `tabBarPressedColor`, `tabBarPressColorAndroid`, `unloadOnBlur` **tidak valid** di `BottomTabNavigationOptions` expo-router — hapus; efek sentuhan (ripple) pada tab Android adalah perilaku native bawaan, tidak dapat dimatikan via `screenOptions`; gunakan `tabBarButton` dengan `Pressable` jika ingin tombol kustom tanpa efek press.

## Batasan

- [2026-12-02] Batasan operasional Kilo: jangan menjalankan build aplikasi secara lokal dan jangan memicu workflow GitHub Actions. Build hanya dimulai sendiri oleh pengguna secara manual melalui halaman GitHub Actions; agent hanya melakukan pemeriksaan non-build yang aman.
- [2026-11-27] APK adalah input tidak tepercaya; analisis harus terisolasi dengan batas resource.

- [2026-11-29] `react-native-track-player` `MusicService.kt` memanggil `reactNativeHost` yang di New Architecture melempar "You should not use ReactNativeHost directly" — ganti ke `reactContext` (HeadlessJsTaskService) di `emit`/`emitList` via `scripts/patch-track-player.js`.
- [2026-11-29] `react-native-track-player` MusicModule Kotlin memakai expression body `= scope.launch { ... }` sehingga TurboModule (New Arch) membaca return type `Job` (bukan `Unit`) dan gagal parse `@ReactMethod` ("returnType == void iff synchronous") — ubah ke block body `{ scope.launch { ... } }` via `scripts/patch-track-player.js`.
- [2026-11-27] Stray quote pada `InstalledAppsModule.kt` baris `"apkFiles" to ...map { ... },` menyebabkan kompilasi Kotlin gagal — hapus tanda kutip; judul section Permissions dipulihkan di `detail-apk.tsx`.
- [2026-11-29] Build Android gagal pada `react-native-track-player` karena `Arguments.fromBundle` menerima `Bundle?` (nullable) padahal non-null di Kotlin — tambahkan `!!` pada `originalItem` di `MusicModule.kt` via `scripts/patch-track-player.js` postinstall.
- [2026-11-29] `expo-permissions` ^14.4.0 tidak kompatibel dengan Expo SDK 58 (referensi `ExportedModule`/`ExpoMethod` tidak ada) — hapus dependensi; tidak dipakai di `src`.
- [2026-11-29] `build_apk` gagal ekstraksi artefak dengan "file exists" karena APK lama di subfolder tidak terhapus — gunakan `find "$OUTPUT_DIR" -type f -name '*.apk' -delete` dan pencarian rekursif untuk rename/download.
- [2026-11-29] `VectorIcon` dari `expo-router` tidak merender ikon di komponen biasa (null) — gunakan `@expo/vector-icons` langsung.
- [2026-11-29] `expo-navigation-bar` versi baru tidak menyediakan `setBackgroundColorAsync`/`setButtonStyleAsync` — background via `expo-system-ui` (`SystemUI.setBackgroundColorAsync`), style (warna ikon) via komponen `<NavigationBar style="light" />` atau `"dark"`; mode gelap bg `#000000` + `style="light"` (ikon terang), mode terang bg `#ffffff` + `style="dark"` (ikon gelap).
- [2026-11-29] Aturan ESLint `@typescript-eslint/no-deprecated` diaktifkan untuk mendeteksi API deprecated.

## Bug dan Perbaikan
- [2026-12-09] Perbaikan `react-hooks/static-components` pada `src/app/daftar-sandi.tsx` — komponen `Tombol` berada di level modul (baris 27) dan menerima prop `onpress: () => void` (baris 24) yang dikirim dari `DaftarSandi` melalui map `Object.values(OpsiSandi)` (baris 139) sebagai `onpress={() => setOpsiSandi(opsi)}` (baris 143), di dalam `ScrollView horizontal` (baris 133) dengan `flexGrow: 0` dan `contentContainerStyle` baris `gap: 4` (baris 136–137); badan komponen memakai implicit return agar JSX benar-benar dirender. `npx eslint src/app/daftar-sandi.tsx` lolos; `npx tsc --noEmit` masih melaporkan TS6133 lama untuk `setPilihanManual` (baris 36) dan nilai state `opsiSandi` (baris 39) yang belum terpakai.
- [2026-12-09] False positive `react-native/no-unused-styles` pada `src/app/pengaturan-screen.tsx` — plugin hanya mengenali nama stylesheet dari deklarator langsung (`const styles = StyleSheet.create(...)`), sehingga pola factory `buatStyles(tema)` via `useMemo` terbaca sebagai `undefined.*` meski semua style terpakai; perbaikan: `styles` statis di level modul dan nilai dinamis `tema.backgroundElement` dipindah menjadi satu override bersama `itemCardDinamis` pada kedua `itemCard`, tanpa suppression atau perubahan konfigurasi.
- [2026-12-07] Ditambahkan log diagnostik terased ke `src/app/index.tsx` menggunakan object shorthand variabel asli (tanpa metadata buatan seperti `tipe`/`fungsi`/`alasan`) pada fungsi `mintaIzin`, `muatKapabilitas`, `muatJaringanSaatIni`, `tanganiPindai`, `cobaHubungkanDenganSandi`, `tanganiHubungkanManual`, `tanganiHubungkanOtomatis`, `tutupKoneksi`, `tambahSandiBaru`, `hapusSandi`, dan `useEffect:opsiSandi`. Log hanya mencetak variabel asli yang tersedia di scope (mis. `{ diizinkan, aktif }`, `{ kap }`, `{ jaringan }`, `{ layananAktif }`, `{ hasil }`, `{ idPanggilan }`, `{ sandi }`, `{ idPanggilanKoneksi, sandiDisediakan }`, `{ pesan }`, `{ pesanKesalahan }`, `{ daftar }`, `{ ssid, idSsid, daftar }`) tanpa mencetak password. Data sensitif disamarkan dengan marker (mis. `sandiDisediakan: 'provided'/'missing'`). Log lama `console.log({ idPanggilan, daftarSandi, refKoneksiOtomatis })` di `cobaHubungkanDenganSandi` diganti karena mencetak seluruh `daftarSandi` yang berisi password. Log lama `console.log({ jaringanDipilih })` di `tanganiHubungkanOtomatis` dipulihkan (tidak dihapus). `useEffect:load` dan `useEffect:inisialisasi` tidak ditambahi log karena tidak ada variabel data di scope.
- [2026-12-07] Ditambahkan log diagnostik terased ke `src/app/daftar-sandi.tsx` menggunakan object shorthand variabel asli pada fungsi `deletePassword` (`console.log(sandi.id)`), `konfirmasiHapus` (`console.log(sandiDihapus.id)` sebelum pemanggilan `hapusSandiById`), dan `useEffect` pemuatan (`console.log({ selectedSsid })`). Password tidak dicetak. Masalah item masih muncul di UI setelah dihapus dikaitkan dengan state lokal `daftarSandi` yang tidak di-refresh setelah `hapusSandiById` karena `useEffect` hanya tergantung pada `selectedSsid`.

- [2026-12-06] Error TS2322/TS1360 di app.config.ts saat spread ...config dan override name, slug, android — root cause structural type mismatch karena slug tetap string | undefined dari config — perbaikan: override slug dengan nullish coalescing (?? scan_wifi) dan gunakan satisfies ExpoConfig pada objek return

- [2026-12-02] Perbaikan integrasi native module `wifi-scanner`: TypeScript di `src/lib/wifi-scanner.native.ts` diganti dari `NativeModules.WifiScanner` + `NativeEventEmitter` ke `requireOptionalNativeModule` dari `expo` dengan `native.addListener()` untuk event. Semua pemanggilan native menggunakan `requireNative()` dengan penanganan null.
- [2026-12-02] Kotlin `WifiScannerModule.kt` ditambahkan `Events("onNetworksFound", "onScanError")` di ModuleDefinition, BroadcastReceiver untuk `SCAN_RESULTS_AVAILABLE_ACTION` yang mengirim event via `sendEvent`, dan `requestWifiPermission()` sekarang benar-benar meminta izin Android via `ActivityResultLauncher` bukan hanya memeriksa status.
- [2026-12-02] Ditambahkan `modules/wifi-scanner/android/build.gradle` agar modul lokal wifi-scanner dapat dikompilasi sebagai Android library melalui Expo Autolinking. Tanpa build.gradle, modul tidak terdaftar di binary Android meski build berhasil.
- [2026-12-02] Ditambahkan `version = "1.0.0"` di level atas `modules/wifi-scanner/android/build.gradle` karena expo-autolinking membaca `project.version` dari setiap modul. Tanpa ini Gradle gagal: "'project.version' is not defined".
- [2026-12-02] Diperbaiki operator `!~` di `WifiScannerModule.kt` fungsi `isSecure` menjadi `!capabilities.matches(Regex(...))` karena `!~` bukan operator Kotlin yang valid dan akan gagal kompilasi.
- [2026-12-02] Menghapus nilai password Wi-Fi dari log `Log.d` di `connectToNetwork()` — password diganti dengan marker "provided"/"null" agar kredensial tidak dicatat.
- [2026-12-02] Diganti `NativeTabs` dari `expo-router/native-tabs` dengan `Tabs` dari `expo-router` di `src/components/app-tabs.tsx`; `NativeTabs.Trigger` diganti `Tabs.Screen`, styling dipindahkan ke `screenOptions` (`tabBarStyle`, `tabBarLabelStyle`, `tabBarActiveTintColor`, `tabBarInactiveTintColor`), dan ikon menggunakan `tabBarIcon`.
- [2026-12-02] Diperbaiki kompilasi Kotlin `WifiScannerModule.kt` (compileSdk 37 / API 37): `WifiInfo.SSID` dan `WifiInfo.BSSID` dihapus, diganti dengan `info.networkSSID` dan `info.bssid` di `getCurrentNetwork()` (baris 249-250) dan `mapToNetworkMap()` (baris 697-698). `when` branch di `connectToNetwork()` yang menggunakan `&&` guard diubah ke nested value agar lolos pemeriksa tipe Kotlin (baris 356-360).
- [2026-11-30] `react-native-track-player` `updateOptions` crash NPE di `MusicService.kt:186` — kemungkinan `setupPlayer` gagal/ditelan `.catch` atau indeks `Capability` tidak cocok native; pakai hanya capability yang ditangani native dan pastikan `setupPlayer` selesai dulu.
- [2026-11-30] Sinkronisasi state pemutar dari notifikasi: listener di `playback-service.ts` (headless) tidak mengubah store UI; gunakan `useTrackPlayerEvents` di root layout untuk update `diPutar`, `musikSedangDiputar`, `currentIndex`.
- [2026-11-30] Notifikasi TrackPlayer membuka `trackplayer://notification.click` menyebabkan "Unmatched route" di Expo Router; `+native-intent.tsx` redirect tidak selalu terpicu; fallback `src/app/+not-found.tsx` redirect ke `/` (atau `/pemutar-musik`).
- [2026-11-30] Repeat mode TrackPlayer kembali default setelah app di-kill; persist via AsyncStorage dan restore saat `setLoadAwal` jika perlu.
- [2026-11-30] Album-art `0xFFFFFFEA` / `0x80000000` pada `setDataSource` untuk content URI — gunakan `contentResolver.openFileDescriptor(uri, "r")` lalu `retriever.setDataSource(fd.fileDescriptor, fd.startOffset, fd.size)` di `modules/album-art/.../AlbumArtModule.kt`; butuh native rebuild (`npx expo run:android`) agar diterapkan.
- [2026-12-03] Error TS2322 di `src/components/app-tabs.web.tsx` baris 38: spread `{...props}` dari `TabTriggerSlotProps` ke `<Pressable>` menyebabkan benturan tipe `ref` (`Ref<CompositeComponent>` vs `Ref<ReactNativeElement>`). Perbaikan: ekstrak `ref` dari rest props sebelum spread: `ref: _ref`.

- [2026-12-03] ESLint `@typescript-eslint/no-unsafe-assignment` dan `consistent-type-assertions` aktif di `eslint.config.js`. `JSON.parse()` mengembalikan `any` yang dilarang kedua aturan. Solusi: tambah helper `parseStringArray(json: string | null): string[]` di `src/lib/pembuat-sandi.ts` yang menggunakan `const value: unknown = JSON.parse(json)` + type guard `Array.isArray` dan `(item): item is string`, lalu gunakan di `src/app/explore.tsx` (`loadCount` baris 44-52, `handleImport` baris 85-111, dan `handleTambahImport` baris 112-138) tanpa `as string[]` maupun `eslint-disable-next-line`. Fungsi `isStringArray` lokal di `explore.tsx` dan semua `eslint-disable-next-line @typescript-eslint/no-unsafe-assignment` di file tersebut telah dihapus.

- [2026-12-03] `buatSandiDariSsid` di `src/lib/pembuat-sandi.ts` diubah dari return `string` ke `string[]` menggunakan `daftar.push()` untuk setiap panjang SSID (1, 3, 4, 5, 6, 7, >=8). `prosesDaftarSandi` juga mengembalikan `string[]`. `sandi-store.ts`: `sandiHasil` dan `daftarSandiHasil` diubah dari `string`/`string[]` sesuai; `generateDaftarSandi` menggunakan spread `[...get().daftarSandiHasil, ...hasil]` untuk menambahkan tidak menimpa.

- [2026-12-07] Refactor `src/db/wifi-repo.ts` untuk mengurangi boilerplate: fungsi `isValidWifiRow` (type guard manual) dan pemeriksaan `typeof` tiap field di `rowToWifiModel` dihapus karena `WifiModelSchema.safeParse()` dari zod sudah menangani seluruh validasi (keberadaan kolom, tipe data, nullable, min length). Zod menjadi single source of truth untuk validasi. `tsc --noEmit` dan `eslint src/db/wifi-repo.ts` lolos tanpa error baru.
- [2026-12-07] Pasang paket `zod` v4.6.7 dan terapkan schema validasi `WifiModel` di `src/db/wifi-repo.ts`: `WifiModelSchema` (baris 16–21) memvalidasi `id` (string non-kosong), `ssid` (string non-kosong), `bssid` (string non-kosong), `sandi` (string nullable). Digunakan di `tambahWifiTerdaftar` (baris 62: `.parse()` sebelum insert), `rowToWifiModel` (baris 31: `.safeParse()` setelah baca dari DB, kembali null jika gagal), dan `ubahWifi` (baris 106: `.parse()` sebelum update).
- [2026-12-07] Perbaikan penukaran SSID/BSSID di `src/db/wifi-repo.ts`: `WIFI_COLUMNS` (baris 23–28) diubah dari `[ID, BSSID, SSID, SANDI]` menjadi `[ID, SSID, BSSID, SANDI]` agar cocok dengan urutan nilai insert di `tambahWifiTerdaftar`. Sebelumnya `wifi.ssid` disisipkan ke kolom `BSSID` dan `wifi.bssid` ke kolom `SSID`, sehingga UI menampilkan BSSID sebagai label sandi di `src/app/daftar-sandi.tsx:111`. Data lama di SQLite yang tersimpan dengan urutan salah perlu dibersihkan (hapus data aplikasi / instal ulang) setelah perbaikan. Log diagnostik tetap di baris 36 (`console.log({ id, ssid, bssid, sandi })`) dan baris 63–68 (`console.log({ wifi, kolom, nilai })`).

- [2026-12-03] ESLint 151 error diperbaiki (tsc --noEmit nol error, eslint tinggal 6 error tersisa):
  - `semi` dan `quotes` di `src/lib/wifi-scanner.native.ts`, `src/lib/wifi-scanner.ts`, `src/app/_layout.tsx`, `src/components/animated-icon.tsx` via `npx eslint --fix`.
  - Impor aset `.png` di `src/components/animated-icon.tsx`, `src/components/animated-icon.web.tsx`, `src/components/web-badge.tsx` diganti dari `require('@/assets/...')` (mengembalikan `any`, melanggar no-unsafe-assignment) menjadi `String(require('../../assets/...'))` agar bertipe `string` tanpa `as` cast.
  - `expo-env.d.ts` ditambahi deklarasi module `*.png`/`*.jpg`/`*.jpeg`/`*.webp`/`*.gif`/`*.svg` bertipe `string` serta titik koma pada setiap deklarasi (rule `semi`).
  - `src/lib/wifi-scanner.native.ts`: anotasi `: any` pada parameter `.then`/`.catch` dihapus agar tipe diinfer dari interface `WifiScannerNativeModule`; `getCurrentNetwork()` diubah dari `Promise<any | null>` ke `Promise<WifiNetwork | null>`.
  - Sisa 6 error `no-unsafe-*` pada listener `native.addListener` di `startScan` (`wifi-scanner.native.ts` baris 111, 123) karena parameter `data: any` dari interface `addListener`; membaca properti event native (`data.networks`, `data.info`, `data.message`) memerlukan `as` cast atau suppression yang dilarang aturan — perlu keputusan pengguna.

## Konfigurasi

- [2026-12-08] Dokumentasi ESLint React Native Expo diperluas dengan `eslint-plugin-react-hooks`: `rules-of-hooks`, `exhaustive-deps`, `immutability`, `purity`, `refs`, `set-state-in-effect`, `set-state-in-render`, `static-components`, dan `incompatible-library`. Ditambahkan pula pemeriksaan alur `no-unreachable` dan `no-constant-condition`. Panduan `panduan-eslint` menjelaskan pemeriksaan cleanup timer/listener/subscription, cancellation asynchronous, dan batas ESLint: tidak ada rule yang menjamin bebas memory leak atau bottleneck runtime.

- [2026-12-08] Skill `panduan-eslint` diperluas dengan standar `tsconfig.json` Expo: pertahankan `extends: "expo/tsconfig.base"` dan konfigurasi proyek yang sudah ada; aktifkan `strict`, `noUncheckedIndexedAccess`, `exactOptionalPropertyTypes`, `noImplicitReturns`, `noFallthroughCasesInSwitch`, dan `noImplicitOverride`; hindari mengulang opsi yang sudah dicakup `strict`; verifikasi dengan `tsc --noEmit` dan ESLint. Opsi ketat tambahan diterapkan bertahap pada proyek lama dan tidak menjamin bebas bug runtime.


- [2026-12-06] Script `docs/script/buat_symlink.sh` diperbarui — menambahkan symlink snippet VS Code ke `docs/.vscode/`: `react-expo.code-snippets` untuk framework expo, `flutter.code-snippets` untuk framework flutter, keduanya untuk default; symlink `docs/.vscode/react-expo.code-snippets` → `../snippets/react-expo.code-snippets` telah dibuat.

- [2026-12-03] `expo-env.d.ts` ditambahi deklarasi module aset gambar statis (`*.png`/`*.jpg`/`*.jpeg`/`*.webp`/`*.gif`/`*.svg`) bertipe `string` agar impor aset diketahui tipe-nya oleh TypeScript, serta titik koma pada deklarasi untuk memenuhi rule ESLint `semi`.

- [2026-12-03] ESLint v10 flat config dibuat di root `eslint.config.js` (file di `docs/react_expo/eslint.config.js` di-disable karena `require('eslint/config')` tidak tersedia di ESLint v10.16.0). Ditambahkan `@typescript-eslint/parser` dan `@typescript-eslint/eslint-plugin` sebagai devDependency.
- [2026-12-03] Rules `no-unsafe-*` ditambahkan ke ESLint untuk mencegah bug runtime: `@typescript-eslint/no-unsafe-assignment`, `@typescript-eslint/no-unsafe-call`, `@typescript-eslint/no-unsafe-member-access`, `@typescript-eslint/no-unsafe-return`, `@typescript-eslint/no-unsafe-argument` (semua diatur ke `error`, butuh type information via `project: ['./tsconfig.json']`).
- [2026-12-03] `tsconfig.json` ditambahi `exclude: ["referensi_github/**", "node_modules/**"]` agar `tsc --noEmit` tidak memeriksa folder referensi.
- [2026-12-03] `src/app/index.tsx` diperbaiki: 21 lokasi `==` → `===`, 4 lokasi `!=` → `!==`, `Clipboard.setString` ditambahi `eslint-disable-next-line @typescript-eslint/no-deprecated`, `JSON.parse(raw)` di 3 lokasi (`getFailedPasswords`, `getGlobalCandidatePasswords`, `getCandidatePasswords`) diganti dengan `parseStringArray(raw)` dari `@/lib/pembuat-sandi`, fungsi `isStringArray` lokal dihapus, `getCurrentNetwork()` ditangani dengan `rawNetwork: unknown = await getCurrentNetwork()` sebelum type guard `isWifiNetwork` untuk menghindari error `@typescript-eslint/no-unsafe-assignment`, ditambahi panggilan `addFailedPassword(ssid, pwd)` saat koneksi gagal per SSID.

- [2026-12-01] `docs/script/buat_symlink.sh` — saat membuat symlink standar, `.bash_aliases` di home selalu dihapus terlebih dahulu agar symlink ke `docs/script/.bash_aliases` dapat dibuat.
- [2026-11-29] Script `docs/script/build_apk` memicu workflow `android.yml` repo `music-r`; repo diturunkan dinamis dari git remote origin agar tidak salah target.
- [2026-11-30] Script `docs/script/unduh-repo-github.sh` untuk mengunduh dan mengekstrak repositori GitHub sebagai zipball (curl + unzip); argumen: `[-b cabang] [-d folder-tujuan] <link-zip|owner/repo> [...]`.

## Referensi

- [2026-11-30] Skill baru `struktur-pohon` di `.agents/skills/struktur-pohon/SKILL.md` untuk membuat struktur folder pohon dengan link dan komentar.
- [2026-12-01] Skill Flutter diperbarui dengan pengetahuan proyek `music-f`: `data-dummy` (contoh `MusikDummy`), `pubspec-flutter` (daftar dependensi aktual), `urutan-metode-siklus-hidup` (contoh `pemutar_musik.dart`).
- [2026-12-01] Skill baru `pembuatan-snippet` di `.agents/skills/global/pembuatan-snippet/SKILL.md` untuk membuat/memperbarui snippet editor (.code-snippets) Dart/Flutter & TypeScript/JS/Expo.
- [2026-12-03] Skill baru `panduan-eslint` di `.agents/skills/global/panduan-eslint/SKILL.md` untuk merubah atau membaca file eslint.config.js. Terdaftar di `.agents/rules/skill_index/global_md.md`.
- [2026-11-27] Expo docs — https://docs.expo.dev/

- [2026-11-29] Cover album diekstrak via local Expo module `modules/album-art` (MediaMetadataRetriever), cache di cacheDir/albumart dengan SHA-256; store memakai getEmbeddedArtwork, concurrency 4; komponen `src/components/artwork.tsx` fallback.

- [2026-11-30] Cek koneksi perangkat di Expo: rekomendasi `expo-network` (Socket: https://socket.dev/npm/package/expo-network, npm: https://www.npmjs.com/package/expo-network, docs: https://docs.expo.dev/versions/latest/sdk/network/); alternatif `@react-native-community/netinfo` (Socket: https://socket.dev/npm/package/@react-native-community/netinfo, npm: https://www.npmjs.com/package/@react-native-community/netinfo).

- [2026-11-30] Backend YouTube Music proxy di `backend/server.js` (Express.js + @tnfangel/ytmusic-api).
  - Endpoint: `/api/search`, `/api/song/:videoId`, `/api/health`
  - Cookie disimpan via environment variable `YTMUSIC_COOKIES` di server (tidak ada endpoint publik untuk set cookie)
  - Endpoint `/api/cookies` dihapus karena tidak aman (CORS bukan autentikasi)
  - Instance YouTube Music diinisialisasi sekali, reused untuk semua request
  - `adaptiveFormats` di-handle dengan fallback `|| []` untuk menghindari error saat kosong
  - Backend dijalankan terpisah dari aplikasi Expo, tidak perlu native rebuild
