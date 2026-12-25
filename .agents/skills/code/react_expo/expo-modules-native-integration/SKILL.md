---
name: expo-modules-native-integration
description: Gunakan saat mengintegrasikan native module Expo Modules API (Kotlin) dengan TypeScript di React Native Expo, termasuk requireOptionalNativeModule, Events/sendEvent/addListener, BroadcastReceiver, ActivityResultLauncher, dan verifikasi autolinking serta kecocokan nama modul.
---

# Skill Integrasi Native Module Expo Modules API (React Native Expo)

## Tujuan dan pemicu

Gunakan skill saat membuat, meninjau, atau memperbaiki integrasi antara native module yang dibangun dengan Expo Modules API (Kotlin, `Module()` / `ModuleDefinition`) dan wrapper TypeScript di aplikasi React Native Expo.

Pemicu penggunaan:

- TypeScript memanggil native module melalui `NativeModules.NamaModul` sementara native menggunakan Expo Modules API (`Name("NamaModul")`).
- Perlu komunikasi event dua arah antara Kotlin dan TypeScript (`Events`, `sendEvent`, `addListener`).
- Perlu menerima hasil broadcast sistem Android (mis. `SCAN_RESULTS_AVAILABLE_ACTION`) dan mengirimkannya ke JavaScript.
- Perlu meminta izin runtime Android (mis. Wi-Fi, lokasi) melalui `ActivityResultLauncher`.
- Memverifikasi autolinking dan kecocokan nama modul antara `Name()` di Kotlin, `expo-module.config.json`, dan `requireOptionalNativeModule('NamaModul')` di TypeScript.
- Log native (Kotlin) perlu tampil di terminal Metro/TypeScript pada sesi tanpa emulator/adb, termasuk log yang berasal dari kelas pembantu non-`Module` (mis. downloader HTTP atau klien jaringan internal).

Di luar cakupan: Hybrid Object (react-native-nitro-modules), TurboModule lama (React Native bridge non-Expo), dan modul native iOS/Web tanpa implementasi Android.

## Arsitektur yang harus dipertahankan

Pisahkan tanggung jawab berikut:

1. **TypeScript wrapper** — mengambil native module via `requireOptionalNativeModule` dari paket `expo`, mengekspos fungsi publik, menangani null jika modul tidak tersedia, dan mendengarkan event via `native.addListener()`.
2. **Kotlin Module** — class `Module()` dengan `ModuleDefinition`, mendaftarkan `Name("NamaModul")`, `Events(...)` untuk event, dan `AsyncFunction(...)` untuk fungsi native.
3. **BroadcastReceiver** — menerima hasil broadcast sistem Android dan mengirim data ke JavaScript via `sendEvent()`.
4. **Autolinking** — `expo-module.config.json` mendaftarkan class Kotlin, `package.json` memiliki `nativeModulesDir` yang mengarah ke direktori modul.
5. **Android build.gradle** — setiap modul lokal dengan kode Android harus memiliki `build.gradle` dengan `apply plugin: 'com.android.library'`, `apply plugin: 'expo-module-gradle-plugin'`, dan `version = "<x.y.z>"` di level atas (bukan di dalam blok `android`). expo-autolinking membaca `project.version` dari setiap modul; tanpa ini Gradle gagal: "'project.version' is not defined".

**Prinsip utama:** `NativeModules` dan `NativeEventEmitter` dari `react-native` adalah mekanisme React Native bridge lama, bukan Expo Modules API. Keduanya tidak boleh dicampur dalam satu integrasi native module Expo Modules API.

## Pola TypeScript (Expo Modules API)

```ts
import { requireOptionalNativeModule } from 'expo';
import { Platform } from 'react-native';

import { log } from '<jalur-relatif-ke-root-proyek>/shared_react_native/src/log/logger';

interface NamaModulNative {
  fungsiContoh(param: string): Promise<void>;
  addListener(
    eventName: string,
    listener: (data: any) => void
  ): { remove(): void };
  removeListeners(eventName?: string): void;
}

const NamaModul = requireOptionalNativeModule<NamaModulNative>('NamaModul');

function requireNative(): NamaModulNative {
  if (!NamaModul) {
    const pesanKesalahan =
      'Native module NamaModul tidak ditemukan dalam binary Android.';
    log.error({ pesanKesalahan });
    throw new Error(pesanKesalahan);
  }
  return NamaModul;
}

export function fungsiContoh(param: string): Promise<void> {
  if (Platform.OS !== 'android') {
    return Promise.resolve();
  }
  const native = requireNative();
  return native.fungsiContoh(param);
}
```

Aturan:

- Setiap pemanggilan native harus melalui hasil `requireNative()`, bukan memanggil `NamaModul` secara langsung di luar fungsi pemeriksa null.
- Event diakses via `native.addListener('namaEvent', listener)` alih-alih `new NativeEventEmitter()`.
- Simpan subscription dalam map dan panggil `remove()` saat cleanup (mis. `stopScan`, `useEffect` cleanup).
- Jangan mencatat rahasia (password Wi-Fi, token, kredensial) dalam log native atau TypeScript.

## Pola Kotlin (Expo Modules API)

```kotlin
class NamaModul : Module() {

  private val TAG = "NamaModul"

  private lateinit var permissionLauncher: ActivityResultLauncher<Array<String>>
  private var pendingPromise: Promise? = null

  init {
    val activity = appContext.currentActivity
    if (activity != null) {
      permissionLauncher = activity.registerForActivityResult(
        ActivityResultContracts.RequestMultiplePermissions()
      ) { results ->
        val granted = results.values.all { it == true }
        pendingPromise?.resolve(granted)
        pendingPromise = null
      }
    }
  }

  override fun definition() = ModuleDefinition {
    Name("NamaModul")
    Events("onHasilDitemukan", "onError")

    AsyncFunction("fungsiContoh") { param: String, promise: Promise ->
      // Implementasi native
      promise.resolve(Unit)
    }

    AsyncFunction("requestIzin") { promise: Promise ->
      val permissions = arrayOf(
        android.Manifest.permission.ACCESS_FINE_LOCATION,
        android.Manifest.permission.NEARBY_WIFI_DEVICES
      )
      val allGranted = permissions.all {
        appContext.checkSelfPermission(it) == PackageManager.PERMISSION_GRANTED
      }
      if (allGranted) {
        promise.resolve(true)
        return@AsyncFunction
      }
      pendingPromise = promise
      permissionLauncher.launch(permissions)
    }
  }

  private fun kirimEvent(nama: String, data: Map<String, Any?>) {
    sendEvent(nama, data)
  }
}
```

Aturan:

- Daftarkan event di `ModuleDefinition` dengan `Events("namaEvent1", "namaEvent2")`.
- Kirim event ke JavaScript via `sendEvent("namaEvent", mapOf("kunci" to nilai))`.
- Nama event dan struktur payload harus sama persis di Kotlin dan TypeScript.
- `requestIzin` (atau setara) harus benar-benar meminta izin via `ActivityResultLauncher`, bukan sekadar memeriksa `checkSelfPermission`.
- Gunakan `BroadcastReceiver` untuk menangkap hasil broadcast sistem (mis. `SCAN_RESULTS_AVAILABLE_ACTION`), daftarkan saat memulai operasi, dan batalkan pendaftaran saat berhenti.
- Operator `!~` **tidak valid di Kotlin**. Gunakan `!capabilities.matches(Regex("pattern"))` sebagai penggantinya.
- Jangan mencatat password Wi-Fi, token, atau kredensial lainnya dalam `Log.d` native. Ganti nilai sebenarnya dengan marker seperti `"provided"` atau `"null"`.
- **Satu kelas Kotlin hanya boleh punya satu companion object.** Menambah companion object kedua untuk konstanta fitur baru menggagalkan kompilasi dengan `Only one companion object is allowed per class`, dan semua rujukan ke anggota companion lama lalu muncul sebagai `Unresolved reference`. Perbaikannya menggabungkan kedua blok menjadi satu companion object (konstanta dan penanda inisialisasi boleh tinggal bersama); jangan membuat companion kedua dan jangan memindahkan anggota antar-blok tanpa menyatukannya.
- **Pencarian NewPipe hanya memakai satu filter konten per panggilan.** `getSearchExtractor` pada layanan YouTube hanya membaca filter pertama dari daftar yang diberikan, sehingga lagu (`MUSIC_SONGS`) dan video (`VIDEOS`) tidak bisa digabung dalam satu pencarian; keduanya harus dibuka sebagai dua pencarian dengan sesi terpisah. Paginasi yang memakai satu sesi terakhir di memori wajib menyimpan satu sesi per jenis pencarian dan hanya melanjutkan halaman dari sesi yang sesuai, dengan kunci yang sama agar kedua sesi tidak pernah dimutasi bersamaan. Godaan menambahkan filter kedua ke daftar yang sama hanya menghasilkan pencarian filter pertama saja.
- **Halaman tangga lagu YouTube Music tidak disediakan extractor mana pun.** NewPipeExtractor tidak punya extractor untuk halaman tangga lagu musik; yang tersedia adalah extractor trending video umum yang isinya tercampur konten non-musik. Pola yang terbukti bekerja adalah permintaan browse anonim `FEmusic_charts` memakai OkHttp langsung dengan konteks klien `WEB_REMIX`, header origin yang sama dengan situs musik, dan penguraian respons secara toleran: kumpulkan setiap renderer baris lagu secara rekursif, ambil `videoId` dari data playlist atau tombol putar, buang duplikat per `videoId` dengan urutan asli dipertahankan, lewati baris tanpa `videoId` atau tanpa judul, dan tandai baris video dari kata tipe subjudul atau sampul tidak persegi. Kegagalan HTTP wajib dilempar sebagai exception agar pemanggil membedakan gagal memuat dari daftar yang memang kosong, dan id pengunjung dari respons pertama dipakai ulang dari memori untuk permintaan berikutnya. Batasannya: API dalam layanan tidak resmi sehingga bentuk responsnya bisa berubah; parser toleran terhadap baris baru yang tidak dikenal.

## Meneruskan Log Native ke TypeScript

Pola ini **wajib** untuk setiap fungsi Kotlin/Java baru atau yang diubah pada modul native: log wajib ditempatkan pada titik masuk, sebelum/sesudah operasi native/I/O, cabang sukses/gagal/tanpa data, dan setiap catch/exception (termasuk exception yang semula ditelan diam-diam), lalu diteruskan ke TypeScript lewat event di bawah agar bug terlihat dari terminal Metro dalam satu APK, bukan hanya dari logcat. `Log.d`/`println` Kotlin hanya masuk logcat dan tidak muncul di Metro tanpa adb, jadi log yang targetnya terminal Metro wajib lewat event Expo Modules API. Pola ini terdiri dari tiga lapis:

1. **Kelas pembantu tidak mengenal Expo.** Kelas non-`Module` (downloader, klien jaringan, dsb.) menerima callback log lewat constructor dan memanggilnya di titik-titik penting:

   ```kotlin
   class PembantuLog(
     private val kirimLog: (titik: String, pesan: String) -> Unit = { _, _ -> }
   ) {
     // di titik penting:
     kirimLog("httpMulai", "metode=$metodeHttp host=$host path=$path")
   }
   ```

   Default `{ _, _ -> }` adalah no-op: bila kelas ini dibangun tanpa callback, log hilang diam-diam. Pastikan titik konstruksi satu-satunya meneruskan callback modul.

2. **Kotlin `Module()` meneruskan callback ke `sendEvent`.** Daftarkan event log di `ModuleDefinition` dengan `Events("onLog")` (wajib; tanpa pendaftaran ini `sendEvent` tidak sampai ke JavaScript), sediakan method penerus yang kegagalannya tidak menggagalkan fitur utama, lalu teruskan method itu saat kelas pembantu dibuat:

   ```kotlin
   override fun definition() = ModuleDefinition {
     Name("NamaModul")
     Events("onLog")
     // ...
   }

   private fun kirimLog(titik: String, pesan: String) {
     try {
       sendEvent("onLog", mapOf("titik" to titik, "pesan" to pesan))
     } catch (_: Exception) {
       // Log tidak boleh menggagalkan fitur utama.
     }
   }

   // Saat kelas pembantu dibuat (mis. diteruskan ke fungsi init library):
   PembantuLog { titik, pesan -> kirimLog(titik, pesan) }
   ```

3. **TypeScript mendengarkan satu kali di level modul.** Definisikan tipe payload log (mis. `{ titik: string; pesan: string }`) dengan kunci yang sama persis dengan map Kotlin, lalu daftarkan listener di level atas file wrapper — sekali saat modul dimuat, sebelum fungsi native mana pun dipanggil — dan cetak lewat logger bersama `log` agar tampil di Metro. Cara mencetak log (bentuk object shorthand berisi variabel saja, tanpa label teks, tanpa argumen kedua, dan tanpa `console.*` baru) mengikuti skill `panduan-log`; bagian ini hanya mengatur mekanisme penerusan event, bukan bentuk pencetakannya:

   ```ts
   try {
     nativeModule?.addListener('onLog', (data) => {
       const { titik, pesan } = data;
       log.info({ titik, pesan });
     });
   } catch (e) {
     const pesanKesalahan = ambilPesanKesalahan(e);
     log.error({ pesanKesalahan });
   }
   ```

Aturan dan batasan pola ini:

- Listener log bersifat global dan sengaja hidup selama aplikasi berjalan, jadi subscription-nya tidak perlu disimpan/dihapus dan **tidak dipasang ulang pada setiap pemanggilan fungsi**. Ini pengecualian dari aturan penyimpanan subscription di bagian Pola TypeScript, yang tetap berlaku untuk listener hasil operasi (mis. hasil scan) yang harus dibersihkan.
- Pembungkus `try/catch` pada pendaftaran listener menjaga binary lama tanpa event `onLog` tetap bisa dimuat normal; pada binary lama itu log tidak muncul, tetapi fitur dan jalur fallback tetap berjalan.
- Setiap pesan log wajib menyertakan variabel yang relevan dengan kejadian (nama dan nilai); jangan mencatat payload lengkap, objek besar, isi cookie, URL penuh yang memuat tanda tangan/kedaluwarsa, token, atau password. Cukup ciri ringkasnya, misalnya nama cookie, jumlah item, panjang body, metode/host/path, kode respons, dan durasi.
- Perubahan Kotlin dan pendaftaran `Events` hanya berlaku setelah APK/development build dibuat ulang; reload Metro/JavaScript saja tidak cukup.
- Contoh pola ini di repo ini: callback downloader di `modules/newpipe-yt/android/src/main/java/expo/modules/newpipeyt/NewPipeHttpDownloader.kt:23`, titik log `httpMulai` di baris 41, `httpSelesai` di baris 65, `httpGagal` di baris 80, dan `cookieDisimpan` di baris 98; pendaftaran `Events("onLog")`, `sendEvent`, dan penerusan callback saat init di `modules/newpipe-yt/android/src/main/java/expo/modules/newpipeyt/NewPipeYtModule.kt:20`, `:36`, dan `:146`; tipe payload dan listener TypeScript di `modules/newpipe-yt/src/NewPipeYt.types.ts:12` serta `modules/newpipe-yt/index.ts:14`. Status verifikasi contoh tersebut adalah kode terverifikasi dari file aktual; tampilnya log di perangkat tetap memerlukan APK baru yang dipasang pengguna.

## Pola fallback wrapper bila modul tidak tersedia

Tidak semua modul wajib ada di setiap binary: binary lama (sebelum rebuild), platform non-Android, atau modul opsional membuat `requireOptionalNativeModule` mengembalikan `null`. Untuk modul **opsional** yang pemakainya punya jalur cadangan (mis. pencarian/stream jatuh ke backend), wrapper TypeScript mengembalikan nilai aman kosong (`[]` untuk daftar, `null` untuk URL tunggal) alih-alih melempar error, agar pemanggil bisa jatuh ke jalur cadangan:

```ts
const nativeModule = requireOptionalNativeModule<NewPipeYtModule>('NewPipeYt');

export async function cariLaguNewPipe(
  query: string
): Promise<HasilCariNewPipe[]> {
  const modulTersedia = Platform.OS === 'android' && nativeModule !== null;
  if (!modulTersedia) return [];
  try {
    return await nativeModule.cariLagu(query);
  } catch (e) {
    const pesanKesalahan = ambilPesanKesalahan(e);
    log.error({ query, pesanKesalahan });
    return [];
  }
}
```

Contoh terpasang: `cariLaguNewPipe` di `modules/newpipe-yt/index.ts:24` dan `ambilUrlStreamNewPipe` di `modules/newpipe-yt/index.ts:43` (URL kosong dari native juga dinormalkan menjadi `null` di `modules/newpipe-yt/index.ts:62`, agar pemanggil tidak perlu membedakan string kosong). Bedakan dari modul **wajib**: untuk modul yang tidak punya jalur cadangan tetap pakai `requireNative()` yang melempar saat modul absen, supaya kegagalan terlihat jelas dan tidak tertelan sebagai data kosong. Kegagalan native pada jalur opsional tetap dicatat dengan variabel relevan (query, jumlah hasil, ada/tidaknya stream) sesuai aturan log proyek.

## Langkah integrasi

1. **Periksa konfigurasi autolinking**
   - Pastikan `package.json` di root Expo memiliki `expo.autolinking.nativeModulesDir` yang mengarah ke direktori modul native (mis. `"./modules"`).
   - Pastikan `expo-module.config.json` di dalam direktori modul mendaftarkan platform Android dan nama kelas Kotlin lengkap.
   - Pastikan file `META-INF/services/expo.modules.kotlin.modules.Module` mencantumkan nama kelas Kotlin.
   - **Pastikan direktori Android modul memiliki `build.gradle`** dengan `apply plugin: 'com.android.library'` dan `apply plugin: 'expo-module-gradle-plugin'`. Tanpa file ini, modul tidak akan dikompilasi oleh Gradle dan tidak akan terdaftar di binary Android.
   - Bila library Java yang dipakai modul memanggil API Java baru yang belum ada di Android API rendah (mis. `URLEncoder.encode(String, Charset)`) sehingga runtime melempar `NoSuchMethodError` pada API < 33, perbaikan persistennya adalah core library desugaring di level aplikasi — ikuti bagian desugaring pada skill `proguard-r8-android`, bukan patch kelas library di dalam modul.

2. **Verifikasi kecocokan nama modul**
   - `Name("NamaModul")` di Kotlin harus sama dengan string yang dikirim ke `requireOptionalNativeModule('NamaModul')` di TypeScript.
   - Nama kelas Kotlin di `expo-module.config.json` harus sama dengan class yang diimplementasikan.

3. **Implementasi Kotlin**
   - Tambahkan `Events(...)` untuk setiap event yang akan dikirim ke JavaScript.
   - Implementasikan fungsi native sebagai `AsyncFunction`.
   - Untuk log native yang harus tampil di Metro, ikuti bagian "Meneruskan Log Native ke TypeScript" (callback kelas pembantu → `Events("onLog")`/`sendEvent` → listener `addListener` sekali di level modul wrapper). Setiap fungsi Kotlin/Java baru atau yang diubah wajib berlog pada titik masuk, sebelum/sesudah operasi native/I/O, cabang sukses/gagal/tanpa data, dan setiap catch, dengan variabel relevan pada setiap pesan.
   - Implementasikan `BroadcastReceiver` jika perlu menerima hasil broadcast sistem.
   - Implementasikan permintaan izin via `ActivityResultLauncher` jika diperlukan.

4. **Implementasi TypeScript**
   - Ganti `NativeModules.NamaModul` dengan `requireOptionalNativeModule<...>('NamaModul')`.
   - Ganti `new NativeEventEmitter()` dengan `native.addListener('namaEvent', listener)`.
   - Setiap fungsi publik memanggil `requireNative()` sebelum mengakses native module — kecuali modul opsional berpola fallback (bagian "Pola fallback wrapper bila modul tidak tersedia"), yang memeriksa `nativeModule !== null` dan platform lalu mengembalikan nilai aman kosong.
   - Simpan dan hapus subscription event dengan benar.

5. **Verifikasi**
   - Pastikan tidak ada sisa `NativeModules` atau `NativeEventEmitter` yang merujuk ke modul Expo Modules API.
   - Pastikan `tsc --noEmit` tidak menghasilkan error di file wrapper TypeScript.
   - Pastikan build native (via GitHub Actions, bukan lokal) berhasil mendaftarkan modul.

## Pemicu penggunaan

- TypeScript menggunakan `NativeModules` untuk modul yang seharusnya pakai Expo Modules API.
- Event native tidak sampai ke JavaScript atau nama event tidak cocok antara Kotlin dan TypeScript.
- `requestWifiPermission` / `requestIzin` tidak memunculkan dialog izin sistem Android.
- Hasil pemindaian atau broadcast sistem tidak diterima oleh TypeScript.
- Error "Native module X tidak ditemukan" saat runtime meski build berhasil.
- Modul native tidak tersedia saat aplikasi berjalan meski `expo-module.config.json` sudah terdaftar — periksa apakah `build.gradle` Android modul sudah ada.
- Log Kotlin (`Log.d`/`println`) tidak terlihat di terminal Metro pada sesi tanpa emulator/adb, atau log dari kelas pembantu non-`Module` perlu diteruskan ke TypeScript.

## Yang tidak dilakukan

- Jangan mencampur `NativeModules` / `NativeEventEmitter` (React Native bridge lama) dengan `requireOptionalNativeModule` / `addListener` (Expo Modules API) dalam satu integrasi modul.
- Jangan memanggil fungsi native secara langsung tanpa melalui `requireNative()` dengan penanganan null.
- Jangan mencatat password Wi-Fi, token, atau kredensial lainnya dalam log.
- Jangan mengubah workflow GitHub Actions atau melakukan build lokal (ikut aturan `build_hanya_github_actions.md`).
- Jangan membuat skill baru secara otomatis tanpa instruksi pengguna.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill.
2. Nama skill hanya boleh huruf kecil, angka, dan tanda hubung (tanpa underscore).
3. Setiap skill wajib memiliki file `SKILL.md` dengan frontmatter `name` dan `description`.
4. Setiap skill baru wajib terdaftar di `.agents/rules/skill_index` sesuai foldernya.
5. Deskripsi di skill index harus sama persis dengan frontmatter `description` di `SKILL.md`.

## Referensi resmi

- Expo Modules API — https://docs.expo.dev/modules/get-started/
- Expo Module API (`AsyncFunction` dan Kotlin Coroutine) — https://docs.expo.dev/modules/module-api/
- Konfigurasi `expo-module.config.json` — https://docs.expo.dev/modules/module-config/
- Android `BroadcastReceiver` — https://developer.android.com/reference/android/content/BroadcastReceiver
- Android `ActivityResultContracts.RequestMultiplePermissions` — https://developer.android.com/training/activity-result

## Konvensi Skema Database (SQLite)

Proyek ini menggunakan **snake_case** untuk nama kolom dan tabel di SQLite, dipisahkan dari camelCase TypeScript melalui file `src/db/schema.ts`.

### Aturan

1. **Nama tabel**: snake_case (contoh: `wifi_networks`, `sandi_wifi`)
2. **Nama kolom**: snake_case (contoh: `id_ssid`, `frequency`, `level`, `timestamp`)
3. **Mapping ke TypeScript**: Definisi terpusat di `src/db/schema.ts` dengan object `WifiColumn` / `SandiColumn` yang memetakan konstanta TypeScript (UPPER_SNAKE_CASE) ke nama kolom snake_case.

### Contoh Implementasi

```typescript
// src/db/schema.ts
export const WifiColumn = {
  ID: 'id',
  SSID: 'ssid',
  BSSID: 'bssid',
  SANDI: 'sandi',
  CAPABILITIES: 'capabilities',
  FREQUENCY: 'frequency',
  LEVEL: 'level',
  TIMESTAMP: 'timestamp',
} as const;

export const SandiColumn = {
  ID: 'id',
  ID_SSID: 'id_ssid', // snake_case di DB, camelCase di TS (idSsid)
  SANDI: 'sandi',
  STATUS: 'status',
} as const;
```

### Repository Pattern

Gunakan helper `selectColumns`, `insertColumns`, `deleteWhere`, `deleteAll` dari `schema.ts` untuk membangun query — hindari magic string.

```typescript
// src/db/wifi-repo.ts
import { WIFI_TABLE, WifiColumn, selectColumns, insertColumns } from './schema';

const WIFI_COLUMNS = [
  WifiColumn.ID,
  WifiColumn.SSID,
  WifiColumn.BSSID,
  WifiColumn.SANDI,
] as const;

const sql = selectColumns(WIFI_TABLE, WIFI_COLUMNS) + ' ORDER BY ssid';
// → "SELECT id, ssid, bssid, sandi FROM wifi_networks ORDER BY ssid"
```

### Type Guard Mapping

Di type guard (`rowToWifiModel`, `rowToSandiModel`), akses kolom via `WifiColumn.ID` dll agar konsisten:

```typescript
WifiColumn.SANDI in row && typeof row[WifiColumn.SANDI] === 'string';
```

### Keuntungan

- Single source of truth untuk nama kolom
- TypeScript error kalau typo nama kolom
- Ganti nama kolom → ubah 1 tempat (`schema.ts`)
- IDE autocomplete untuk nama kolom
- Pisah konvensi DB (snake_case) dari TS (camelCase)
