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
import { requireOptionalNativeModule } from 'expo'
import { Platform } from 'react-native'

interface NamaModulNative {
  fungsiContoh(param: string): Promise<void>
  addListener(eventName: string, listener: (data: any) => void): { remove(): void }
  removeListeners(eventName?: string): void
}

const NamaModul = requireOptionalNativeModule<NamaModulNative>('NamaModul')

function requireNative(): NamaModulNative {
  if (!NamaModul) {
    const msg = 'Native module NamaModul tidak ditemukan dalam binary Android.'
    console.error('[native] ' + msg)
    throw new Error(msg)
  }
  return NamaModul
}

export function fungsiContoh(param: string): Promise<void> {
  if (Platform.OS !== 'android') {
    return Promise.resolve()
  }
  const native = requireNative()
  return native.fungsiContoh(param)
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

## Langkah integrasi

1. **Periksa konfigurasi autolinking**
   - Pastikan `package.json` di root Expo memiliki `expo.autolinking.nativeModulesDir` yang mengarah ke direktori modul native (mis. `"./modules"`).
   - Pastikan `expo-module.config.json` di dalam direktori modul mendaftarkan platform Android dan nama kelas Kotlin lengkap.
   - Pastikan file `META-INF/services/expo.modules.kotlin.modules.Module` mencantumkan nama kelas Kotlin.
   - **Pastikan direktori Android modul memiliki `build.gradle`** dengan `apply plugin: 'com.android.library'` dan `apply plugin: 'expo-module-gradle-plugin'`. Tanpa file ini, modul tidak akan dikompilasi oleh Gradle dan tidak akan terdaftar di binary Android.

2. **Verifikasi kecocokan nama modul**
   - `Name("NamaModul")` di Kotlin harus sama dengan string yang dikirim ke `requireOptionalNativeModule('NamaModul')` di TypeScript.
   - Nama kelas Kotlin di `expo-module.config.json` harus sama dengan class yang diimplementasikan.

3. **Implementasi Kotlin**
   - Tambahkan `Events(...)` untuk setiap event yang akan dikirim ke JavaScript.
   - Implementasikan fungsi native sebagai `AsyncFunction`.
   - Implementasikan `BroadcastReceiver` jika perlu menerima hasil broadcast sistem.
   - Implementasikan permintaan izin via `ActivityResultLauncher` jika diperlukan.

4. **Implementasi TypeScript**
   - Ganti `NativeModules.NamaModul` dengan `requireOptionalNativeModule<...>('NamaModul')`.
   - Ganti `new NativeEventEmitter()` dengan `native.addListener('namaEvent', listener)`.
   - Setiap fungsi publik memanggil `requireNative()` sebelum mengakses native module.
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
  ID_SSID: 'id_ssid',    // snake_case di DB, camelCase di TS (idSsid)
  SANDI: 'sandi',
  STATUS: 'status',
} as const;
```

### Repository Pattern

Gunakan helper `selectColumns`, `insertColumns`, `deleteWhere`, `deleteAll` dari `schema.ts` untuk membangun query — hindari magic string.

```typescript
// src/db/wifi-repo.ts
import { WIFI_TABLE, WifiColumn, selectColumns, insertColumns } from './schema';

const WIFI_COLUMNS = [WifiColumn.ID, WifiColumn.SSID, WifiColumn.BSSID, WifiColumn.SANDI] as const;

const sql = selectColumns(WIFI_TABLE, WIFI_COLUMNS) + ' ORDER BY ssid';
// → "SELECT id, ssid, bssid, sandi FROM wifi_networks ORDER BY ssid"
```

### Type Guard Mapping

Di type guard (`rowToWifiModel`, `rowToSandiModel`), akses kolom via `WifiColumn.ID` dll agar konsisten:

```typescript
WifiColumn.SANDI in row && typeof row[WifiColumn.SANDI] === 'string'
```

### Keuntungan

- Single source of truth untuk nama kolom
- TypeScript error kalau typo nama kolom
- Ganti nama kolom → ubah 1 tempat (`schema.ts`)
- IDE autocomplete untuk nama kolom
- Pisah konvensi DB (snake_case) dari TS (camelCase)
