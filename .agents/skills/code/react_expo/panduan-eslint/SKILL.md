---
name: panduan-eslint
description: Gunakan saat mengonfigurasi atau memperbaiki ESLint v10 flat config pada proyek TypeScript/React Native Expo, termasuk diagnostic @typescript-eslint/no-explicit-any, @typescript-eslint/no-unsafe-*, @typescript-eslint/no-unnecessary-condition, validasi type guard, dan pemeriksaan tipe.
---

# Panduan ESLint

## Tujuan

Menstandarkan konfigurasi ESLint v10 flat config (`eslint.config.js`) untuk proyek React Native Expo dengan TypeScript, yang mencakup:

- Larangan penggunaan tipe eksplisit `any` melalui `@typescript-eslint/no-explicit-any`, dengan pemilihan alternatif tipe yang sesuai
- Rules `@typescript-eslint/no-unsafe-*` untuk mencegah bug runtime (`any` bocor)
- Penanganan `@typescript-eslint/no-unnecessary-condition` berdasarkan tipe aktual, termasuk pembedaan kondisi redundan dan false positive
- Larangan type assertion `as` melalui `@typescript-eslint/consistent-type-assertions` dengan `assertionStyle: 'never'`
- Type guard sebagai pengganti `as` untuk validasi tipe data
- Pengelompokan rules berdasarkan kategori dengan komentar

## File yang dikelola

- `eslint.config.js` — konfigurasi ESLint v10 flat config di root proyek
- `tsconfig.json` — konfigurasi TypeScript (untuk `projectService` pada ESLint type-checked linting)

## Pemicu penggunaan

- Pengguna ingin mengonfigurasi ESLint v10 flat config untuk proyek React Native Expo.
- Pengguna mendapatkan diagnostic `@typescript-eslint/no-explicit-any` dan membutuhkan penggantian `any` dengan tipe yang aman dan sesuai kontrak data.
- Pengguna mendapatkan diagnostic `@typescript-eslint/no-unnecessary-condition` dan membutuhkan diagnosis serta perbaikan yang sesuai dengan tipe TypeScript.
- Pengguna ingin menambahkan atau memperbaiki rules `@typescript-eslint/no-unsafe-*` untuk mencegah bug runtime.
- Pengguna ingin melarang type assertion `as` dan menggunakan type guard sebagai penggantinya.
- Pengguna ingin mengelompokkan rules ESLint berdasarkan kategori dengan komentar.

## Standar konfigurasi `tsconfig.json` untuk Expo

Periksa `tsconfig.json` sebagai bagian dari penyiapan TypeScript dan ESLint type-checked linting. Tujuannya memperketat pemeriksaan saat kompilasi agar kesalahan tipe, nilai nullable, akses indeks, dan alur return lebih cepat terdeteksi.

### Prinsip perubahan

- Pertahankan `extends: "expo/tsconfig.base"` pada proyek Expo. Jangan mengganti konfigurasi dasar Expo dengan konfigurasi TypeScript generik.
- Baca konfigurasi yang sudah ada sebelum mengubahnya. Pertahankan `paths`, `baseUrl`, `include`, `exclude`, `types`, dan opsi proyek lain yang masih diperlukan.
- Gabungkan opsi baru ke dalam `compilerOptions`; jangan menimpa seluruh file atau menghapus konfigurasi alias/path.
- Jangan menambahkan opsi yang sudah dicakup oleh `strict: true` hanya untuk menggandakan konfigurasi. `strict` sudah mengaktifkan antara lain `noImplicitAny`, `strictNullChecks`, `strictFunctionTypes`, dan `strictPropertyInitialization`.
- Terapkan opsi yang lebih ketat secara bertahap pada proyek lama. Perbaiki diagnostic yang muncul; jangan menyembunyikannya dengan `any`, type assertion, atau suppression tanpa alasan yang terverifikasi.

### Baseline yang direkomendasikan

Gabungkan opsi berikut ke `compilerOptions` yang sudah ada:

```json
{
  "extends": "expo/tsconfig.base",
  "compilerOptions": {
    "strict": true,
    "noUncheckedIndexedAccess": true,
    "exactOptionalPropertyTypes": true,
    "noImplicitReturns": true,
    "noFallthroughCasesInSwitch": true,
    "noImplicitOverride": true
  }
}
```

Makna opsi tambahan:

| Opsi                         | Perlindungan                                                                                                                                      |
| ---------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- |
| `noUncheckedIndexedAccess`   | Akses array atau index signature dianggap mungkin menghasilkan `undefined`; wajib tangani indeks di luar rentang atau key yang tidak tersedia.    |
| `exactOptionalPropertyTypes` | Membedakan properti opsional yang tidak diberikan dari properti yang secara eksplisit diberi `undefined`; sesuaikan tipe dan object construction. |
| `noImplicitReturns`          | Memastikan seluruh jalur fungsi mengembalikan nilai ketika return type mengharuskannya.                                                           |
| `noFallthroughCasesInSwitch` | Mendeteksi cabang `switch` yang jatuh ke case berikutnya tanpa penanda alur yang benar.                                                           |
| `noImplicitOverride`         | Mewajibkan modifier `override` ketika method/property menimpa anggota class induk.                                                                |

`noImplicitAny`, `strictNullChecks`, `strictFunctionTypes`, dan `strictPropertyInitialization` tidak perlu ditulis ulang jika `strict: true` sudah aktif. `forceConsistentCasingInFileNames` boleh dipertahankan bila sudah ada atau diperlukan oleh konfigurasi proyek.

### Verifikasi setelah perubahan

1. Jalankan pemeriksaan tipe proyek, misalnya `npx tsc --noEmit`, sesuai package manager dan script proyek.
2. Jalankan ESLint pada cakupan yang relevan, terutama jika parser memakai `projectService: true`.
3. Periksa bahwa konfigurasi Expo, alias import, deklarasi tipe aset, serta `include`/`exclude` tetap berfungsi.
4. Catat diagnostic baru yang disebabkan opsi ketat. Jangan menyatakan konfigurasi valid sebelum pemeriksaan benar-benar dijalankan.

Catatan: `tsconfig` memperkuat pemeriksaan statis, tetapi tidak menjamin bebas memory leak, crash native, kesalahan lifecycle, atau bottleneck performa. Tetap perlukan ESLint, pemeriksaan implementasi, dan pengujian runtime.

## Dokumentasi Resmi Rule Wajib Dibaca

Setiap rule yang diaktifkan atau dikonfigurasi di eslint.config.js wajib memiliki tautan dokumentasi resmi yang spesifik untuk rule tersebut. Letakkan tautan pada komentar tepat di dekat deklarasi rule agar mudah ditemukan, misalnya:

```js
rules: {
  // https://typescript-eslint.io/rules/no-unsafe-assignment/
  '@typescript-eslint/no-unsafe-assignment': 'error',

  // https://eslint.org/docs/latest/rules/no-debugger
  'no-debugger': 'error',
}
```

Ketentuan:

1. Gunakan halaman resmi rule yang tepat, bukan beranda dokumentasi, halaman daftar rules, atau dokumentasi umum plugin.
2. Berlaku untuk rule ESLint core dan seluruh plugin, termasuk TypeScript ESLint, React, React Hooks, React Native, import, dan plugin lain yang digunakan proyek.
3. Satu rule satu tautan; jangan menggabungkan banyak rule di bawah satu tautan dokumentasi umum.
4. Saat menambah atau mengubah konfigurasi rule, pertahankan tautan rule lain dan perbarui tautan bila rule ID atau sumber dokumentasinya berubah.
5. Jika rule tidak memiliki halaman resmi khusus, gunakan referensi resmi terdekat yang secara langsung menjelaskan rule tersebut dan beri keterangan bahwa halaman khusus tidak tersedia. Jangan mengarang URL.
6. **Saat diagnostic muncul, Kilo Code maupun ChatGPT wajib mengambil dan membaca isi dokumentasi untuk rule yang bersangkutan sebelum menganalisis penyebab atau memperbaiki kode.** Kilo Code wajib memakai tool `webfetch` pada tautan rule yang tepat; ChatGPT memakai alat penelusuran web yang tersedia. Komentar URL, hasil pencarian, cuplikan, judul halaman, atau sekadar membuka tautan tanpa membaca isinya tidak memenuhi kewajiban ini. Jika tautan belum ada, cari dokumentasi resmi rule tersebut, ambil dan baca isinya, kemudian usulkan penambahan tautan pada konfigurasi.
7. Membaca tautan tidak menggantikan pemeriksaan kode, konfigurasi efektif, versi plugin, dan konteks pemanggil; dokumentasi harus digunakan bersama bukti dari proyek.

Tautan dokumentasi yang hanya dicantumkan pada bagian Referensi umum atau daftar plugin tidak memenuhi kewajiban tautan individual di konfigurasi.

## Format konfigurasi `eslint.config.js`

```js
// ESLint v10 flat config for scan_wifi (React Native Expo SDK 58)

const parser = require('@typescript-eslint/parser');
const plugin = require('@typescript-eslint/eslint-plugin');

module.exports = [
  {
    ignores: ['referensi_github/**', 'node_modules/**', 'android/**', 'ios/**'],
  },
  {
    files: ['**/*.ts', '**/*.tsx'],
    languageOptions: {
      parser,
      parserOptions: {
        projectService: true,
      },
    },
    plugins: {
      '@typescript-eslint': plugin,
    },
    rules: {
      /* === TypeScript Runtime Safety (mencegah bug runtime) === */
      '@typescript-eslint/no-unsafe-assignment': 'error',
      '@typescript-eslint/no-unsafe-call': 'error',
      '@typescript-eslint/no-unsafe-member-access': 'error',
      '@typescript-eslint/no-unsafe-return': 'error',
      '@typescript-eslint/no-unsafe-argument': 'error',

      /* === Type Assertition (larang 'as' untuk type safety) === */
      '@typescript-eslint/consistent-type-assertions': [
        'error',
        { assertionStyle: 'never' },
      ],

      /* === Code Style === */
      eqeqeq: ['error', 'always'],
      semi: ['error', 'always'],
      quotes: ['error', 'single'],

      /* === Deprecated API === */
      '@typescript-eslint/no-deprecated': 'warn',

      /* === Unused / Console / Debugger === */
      'no-unused-vars': 'off',
      'no-console': 'off',
      'no-debugger': 'error',
    },
  },
];
```

## Penggunaan Type Guard sebagai Pengganti `as`

Karena `assertionStyle: 'never'` melarang semua type assertion `as`, gunakan type guard untuk validasi tipe data:

### Contoh: Mengganti `JSON.parse(raw) as string[]`

```tsx
function isStringArray(value: unknown): value is string[] {
  return (
    Array.isArray(value) && value.every((item) => typeof item === 'string')
  );
}

export async function getFailedPasswords(ssid: string): Promise<string[]> {
  const raw = await SecureStore.getItemAsync(failedKey(ssid));
  if (!raw) {
    return [];
  }
  try {
    const parsed: unknown = JSON.parse(raw);
    return isStringArray(parsed) ? parsed : [];
  } catch {
    return [];
  }
}
```

### Contoh: Mengganti `(await getCurrentNetwork()) as WifiNetwork | null`

```tsx
function isWifiNetwork(value: unknown): value is WifiNetwork {
  return (
    value !== null &&
    typeof value === 'object' &&
    'ssid' in value &&
    'bssid' in value
  );
}

export async function loadCurrentNetwork() {
  const rawNetwork: unknown = await getCurrentNetwork();
  const network = isWifiNetwork(rawNetwork) ? rawNetwork : null;
  setCurrentNetwork(network);
}
```

### Contoh: Mengganti `data: any` dari native event listener dengan type guard

Saat `native.addListener` dari Expo Modules API memberikan parameter `data: any`, jangan langsung mengakses properti atau melewatkan ke callback yang mengharapkan tipe spesifik. Buat type guard untuk memvalidasi bentuk data sebelum digunakan:

```ts
function isScanNetworksEventData(
  value: unknown
): value is { networks: WifiNetwork[]; info: ScanResultInfo } {
  if (value === null || typeof value !== 'object') return false;
  if (!('networks' in value) || !('info' in value)) return false;
  return isWifiNetworkArray(value.networks) && isScanResultInfo(value.info);
}

// Dalam listener:
native.addListener('onNetworksFound', (data: unknown) => {
  if (isScanNetworksEventData(data)) {
    onNetworks(data.networks, data.info);
  }
});
```

Ini diterapkan di `src/lib/wifi-scanner.native.ts:152–157` untuk memperbaiki 3 error `@typescript-eslint/no-unsafe-argument` dan 3 error `@typescript-eslint/no-unsafe-member-access` tanpa menggunakan `as` cast atau komentar `eslint-disable`.

## Rules yang Digunakan

| Kategori                | Rule                                            | Level | Keterangan                                                                                   |
| ----------------------- | ----------------------------------------------- | ----- | -------------------------------------------------------------------------------------------- |
| Type Safety             | `@typescript-eslint/no-explicit-any`            | error | Melarang anotasi tipe eksplisit `any`; gunakan tipe spesifik atau `unknown` sesuai kebutuhan |
| Runtime Safety          | `@typescript-eslint/no-unsafe-assignment`       | error | Mencegah assign `any` ke variable/property                                                   |
| Runtime Safety          | `@typescript-eslint/no-unsafe-call`             | error | Mencegah panggil fungsi bertipe `any`                                                        |
| Runtime Safety          | `@typescript-eslint/no-unsafe-member-access`    | error | Mencegah akses property pada `any`                                                           |
| Runtime Safety          | `@typescript-eslint/no-unsafe-return`           | error | Mencegah return `any` dari fungsi                                                            |
| Runtime Safety          | `@typescript-eslint/no-unsafe-argument`         | error | Mencegah pass `any` ke argumen fungsi                                                        |
| Type Correctness        | `@typescript-eslint/no-unnecessary-condition`   | error | Menandai kondisi yang selalu truthy/falsy menurut tipe TypeScript; memerlukan informasi tipe |
| Type Assertition        | `@typescript-eslint/consistent-type-assertions` | error | Larang `as` (assertionStyle: 'never')                                                        |
| Code Style              | `eqeqeq`                                        | error | Wajib `===` dan `!==`                                                                        |
| Code Style              | `semi`                                          | error | Wajib titik koma                                                                             |
| Code Style              | `quotes`                                        | error | Wajib single quotes                                                                          |
| Deprecated API          | `@typescript-eslint/no-deprecated`              | warn  | Deteksi API deprecated                                                                       |
| Unused/Console/Debugger | `no-unused-vars`                                | off   | Matikan peringatan variabel tidak digunakan                                                  |
| Unused/Console/Debugger | `no-console`                                    | off   | Izinkan `console.log`                                                                        |
| Unused/Console/Debugger | `no-debugger`                                   | error | Larang `debugger` statement                                                                  |
| React Hooks             | `react-hooks/rules-of-hooks`                    | error | Memastikan Hooks dipanggil sesuai urutan dan lokasi yang sah                                 |
| React Hooks             | `react-hooks/exhaustive-deps`                   | error | Mendeteksi dependency Hooks yang hilang dan stale closure                                    |
| React Hooks             | `react-hooks/immutability`                      | error | Mencegah mutasi props, state, dan nilai immutable                                            |
| React Hooks             | `react-hooks/purity`                            | error | Mendeteksi operasi tidak murni saat render                                                   |
| React Hooks             | `react-hooks/refs`                              | error | Mencegah pembacaan/penulisan ref pada fase render yang tidak tepat                           |
| React Hooks             | `react-hooks/set-state-in-effect`               | error | Mendeteksi setState sinkron di effect yang memicu render tambahan                            |
| React Hooks             | `react-hooks/set-state-in-render`               | error | Mencegah pembaruan state saat render                                                         |
| React Hooks             | `react-hooks/static-components`                 | error | Mencegah pembuatan definisi komponen dinamis saat render                                     |
| React Hooks             | `react-hooks/incompatible-library`              | warn  | Menandai library yang tidak kompatibel dengan optimisasi React Compiler                      |
| Correctness             | `no-unreachable`                                | error | Mendeteksi kode yang tidak mungkin dijalankan                                                |
| Correctness             | `no-constant-condition`                         | error | Mendeteksi kondisi konstan yang berpotensi membuat alur salah atau loop tak berujung         |

## Perlindungan Lifecycle, Memory Leak, dan Performa React

### Plugin React Hooks

Gunakan `eslint-plugin-react-hooks` bersama konfigurasi flat ESLint. Plugin resmi React memeriksa Rules of Hooks dan sejumlah pola yang dapat mengganggu correctness serta optimisasi React.

Tambahkan plugin pada konfigurasi:

```js
import reactHooksPlugin from 'eslint-plugin-react-hooks';

// Di dalam object konfigurasi yang sesuai:
plugins: {
  'react-hooks': reactHooksPlugin,
},
rules: {
  'react-hooks/rules-of-hooks': 'error',
  'react-hooks/exhaustive-deps': 'error',
  'react-hooks/immutability': 'error',
  'react-hooks/purity': 'error',
  'react-hooks/refs': 'error',
  'react-hooks/set-state-in-effect': 'error',
  'react-hooks/set-state-in-render': 'error',
  'react-hooks/static-components': 'error',
  'react-hooks/incompatible-library': 'warn',
},
```

Pastikan `eslint-plugin-react-hooks` terpasang sebagai devDependency pada proyek yang memakai konfigurasi tersebut. Jangan menyalin konfigurasi plugin ke beberapa blok jika preset `reactHooksPlugin.configs.flat.recommended` sudah digunakan; pilih satu pendekatan dan periksa konfigurasi efektif.

### Deteksi pola lifecycle yang berisiko

ESLint tidak dapat membuktikan bahwa semua resource sudah dilepas. Gunakan rule Hooks sebagai pemeriksaan pendukung, lalu telusuri implementasi cleanup secara eksplisit.

Saat memeriksa `useEffect` atau custom Hook yang mengelola resource eksternal, pastikan:

- `setInterval` dan `setTimeout` dibersihkan dengan `clearInterval` / `clearTimeout`.
- Listener yang dipasang dengan `addEventListener` dilepas dengan `removeEventListener` menggunakan callback yang sama.
- Subscription store, event emitter, AppState, NetInfo, dan native module memiliki mekanisme unsubscribe/remove yang dipanggil saat cleanup.
- Koneksi WebSocket atau resource native ditutup/dilepas ketika tidak lagi digunakan.
- Request asynchronous yang sudah tidak relevan dibatalkan dengan `AbortController` jika API mendukungnya; jika tidak, cegah hasil lama memperbarui state setelah lifecycle tidak lagi aktif.
- Dependency effect akurat. Jangan mengosongkan dependency array atau menonaktifkan `exhaustive-deps` hanya untuk mencegah effect berjalan ulang.

Contoh cleanup:

```tsx
useEffect(() => {
  const intervalId = setInterval(perbaruiData, 1000);
  const langganan = sumberData.subscribe(tanganiData);

  return () => {
    clearInterval(intervalId);
    langganan.unsubscribe();
  };
}, [perbaruiData, sumberData, tanganiData]);
```

Catatan penting: `Promise.race()` yang dipakai sebagai timeout tidak membatalkan Promise atau operasi native yang kalah dalam race. Pembatalan harus diteruskan ke API asal melalui mekanisme cancellation yang benar-benar didukung.

### Perlindungan performa render

- Utamakan data turunan langsung dari props/store daripada menyalin hasil perhitungan ke state melalui effect.
- Hindari mutasi array/objek state; buat nilai baru agar perubahan dapat dilacak React.
- Jangan mendefinisikan komponen atau custom Hook di dalam render komponen lain.
- Jangan membaca atau mengubah ref untuk memengaruhi hasil render.
- Jangan menambahkan `useMemo` atau `useCallback` secara membabi buta. Gunakan saat ada kebutuhan stabilitas referensi atau perhitungan mahal yang terukur.
- Jangan menganggap `no-inline-styles` otomatis mempercepat React Native. Rule gaya bukan bukti bahwa render atau layout menjadi lebih cepat.
- Ukur performa pada perangkat dan alur yang relevan; linter hanya mendeteksi pola statis tertentu.

### Batas kemampuan linter

Tidak ada rule ESLint yang menjamin bebas memory leak, crash, atau bottleneck performa. Linter tidak selalu dapat mengetahui apakah cleanup benar-benar melepaskan resource yang sama, apakah native callback tertinggal, atau apakah request yang dibatalkan masih berjalan di sisi native. Temuan lifecycle harus dilengkapi pemeriksaan kode, pengujian alur mount/unmount, dan observasi runtime.

## Penanganan `@typescript-eslint/no-explicit-any`

### Makna diagnostic

Rule ini melarang penggunaan kata kunci tipe `any` secara eksplisit pada anotasi TypeScript. Contohnya termasuk:

- Deklarasi variabel atau properti: `const result: any`.
- Parameter fungsi: `function parse(value: any)`.
- Return type: `function load(): any`.
- Array atau koleksi: `any[]`, `Array<any>`, dan tipe bersarang yang mengandung `any`.
- Signature callback atau constructor yang memakai `any` pada parameter.

`any` merupakan jalan pintas yang menonaktifkan banyak pemeriksaan tipe. Rule ini berbeda dari `noImplicitAny`: `noImplicitAny` menangani `any` yang tersirat, sedangkan `no-explicit-any` menangani anotasi `any` yang ditulis secara langsung.

### Urutan diagnosis wajib

1. Baca baris diagnostic dan identifikasi setiap posisi `any` yang dilaporkan.
2. Telusuri asal nilai dan cara nilai tersebut digunakan: API, JSON, native module, event listener, storage, database, callback, atau fungsi internal.
3. Tentukan apakah bentuk data sudah diketahui. Jangan mengganti `any` secara membabi buta tanpa memahami operasi yang dilakukan terhadap nilai itu.
4. Pilih pengganti berdasarkan kontrak:
   - Bentuk data diketahui: buat atau gunakan `type` atau `interface` yang tepat.
   - Bentuk data belum diketahui dan harus divalidasi: gunakan `unknown`, kemudian lakukan narrowing/type guard.
   - Hubungan tipe perlu dipertahankan antara input dan output: gunakan generic dengan batasan yang sesuai.
   - Objek menerima key dinamis: gunakan index signature atau `Record< string, T >` dengan tipe nilai yang benar-benar sesuai.
   - Callback/fungsi sudah memiliki kontrak: tulis signature fungsi yang spesifik, bukan `Function` atau `any`.
5. Telusuri diagnostic lanjutan setelah penggantian. Error baru pada akses properti, pemanggilan fungsi, assignment, atau return sering menunjukkan bagian yang sebelumnya tersembunyi oleh `any`.
6. Validasi nilai eksternal saat runtime sebelum menganggapnya sebagai tipe domain.
7. Jalankan ESLint dan TypeScript checker pada cakupan yang relevan. Jangan menyatakan perbaikan selesai hanya karena diagnostic `no-explicit-any` hilang.

### Memilih pengganti `any`

| Kondisi                                                  | Pilihan                                                                                  | Alasan                                                                                                     |
| -------------------------------------------------------- | ---------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| Struktur objek sudah diketahui                           | `interface User { id: string; name: string }` atau `type User = ...`                     | Kontrak tipe menjelaskan properti dan operasi yang diperbolehkan.                                          |
| Bentuk nilai belum diketahui                             | `unknown`                                                                                | Nilai harus diperiksa sebelum properti atau operasi tertentu digunakan.                                    |
| Kumpulan nilai yang belum diketahui                      | `unknown[]` atau `Array<unknown>`                                                        | Setiap elemen harus divalidasi sebelum digunakan sebagai tipe domain.                                      |
| Salah satu dari beberapa bentuk data                     | Union type, misalnya `string \| number \| null`                                          | Semua variasi data yang sah dinyatakan secara eksplisit.                                                   |
| Objek memiliki key dinamis dan nilai bertipe seragam     | `Record<string, string>`, `Record<string, unknown>`, atau index signature yang tepat     | Key dinamis tidak berarti nilai harus `any`. Pilih tipe nilai sesuai kontrak.                              |
| Fungsi generik mempertahankan tipe input                 | `function identity<T>(value: T): T`                                                      | Relasi input-output dipertahankan tanpa melepas pemeriksaan tipe.                                          |
| Fungsi menerima callback tertentu                        | Signature seperti `(event: ScanEvent) => void`                                           | Parameter dan hasil callback memiliki kontrak yang jelas.                                                  |
| Tipe generik hanya perlu merepresentasikan sebuah fungsi | Pertimbangkan `type AnyFunction = (...args: never[]) => unknown` sebagai batasan generik | Mengikuti pola dokumentasi resmi tanpa memakai `any`; sesuaikan dengan operasi yang benar-benar dilakukan. |

Jangan menganggap `unknown` selalu menjadi pengganti langsung yang selesai dengan satu perubahan. `unknown` sengaja mewajibkan pemeriksaan sebelum digunakan. Itu bukan hambatan yang harus diakali, melainkan titik tempat validasi tipe perlu ditambahkan.

### Contoh perbaikan

#### 1. Data belum diketahui: gunakan `unknown` dan type guard

Sebelum:

```ts
function logValue(value: any): void {
  console.log(value.name);
}
```

Sesudah, bila nilai memang dapat berasal dari sumber eksternal yang bentuknya belum dipercaya:

```ts
function isNamedValue(value: unknown): value is { name: string } {
  return (
    typeof value === 'object' &&
    value !== null &&
    'name' in value &&
    typeof value.name === 'string'
  );
}

function logValue(value: unknown): void {
  if (!isNamedValue(value)) {
    return;
  }

  console.log(value.name);
}
```

#### 2. Bentuk data sudah diketahui: gunakan tipe domain

Sebelum:

```ts
function displayUser(user: any): string {
  return user.name;
}
```

Sesudah:

```ts
interface User {
  id: string;
  name: string;
}

function displayUser(user: User): string {
  return user.name;
}
```

Gunakan pendekatan ini hanya jika pemanggil fungsi memang menjamin nilai sesuai kontrak `User`. Untuk data dari jaringan atau penyimpanan, validasi terlebih dahulu sebelum memasukkannya ke tipe domain.

#### 3. Array dengan elemen belum diketahui

Sebelum:

```ts
function getNames(values: any[]): string[] {
  return values.map((value) => value.name);
}
```

Sesudah, jika elemen harus divalidasi:

```ts
function getNames(values: unknown[]): string[] {
  return values.flatMap((value) => {
    if (
      typeof value === 'object' &&
      value !== null &&
      'name' in value &&
      typeof value.name === 'string'
    ) {
      return [value.name];
    }

    return [];
  });
}
```

Jika struktur elemen sudah diketahui dari kontrak yang tepercaya, gunakan `User[]` daripada `unknown[]`.

#### 4. Pertahankan relasi tipe dengan generic

Sebelum:

```ts
function identity(value: any): any {
  return value;
}
```

Sesudah:

```ts
function identity<T>(value: T): T {
  return value;
}
```

Jangan menggunakan generic tanpa kebutuhan. Gunakan generic saat tipe hasil memang bergantung pada tipe argumen.

#### 5. Nilai dari API atau native module

Jika deklarasi API mengembalikan `any`, terima nilai di batas integrasi sebagai `unknown`, lalu validasi bentuknya sebelum diteruskan ke logika aplikasi.

```ts
const rawEvent: unknown = nativeResult;

if (isScanNetworksEventData(rawEvent)) {
  onNetworks(rawEvent.networks, rawEvent.info);
}
```

Contoh ini hanya berlaku bila `nativeResult` memang merupakan nilai yang belum divalidasi. Jika API atau package menyediakan generic, interface, atau tipe hasil resmi, utamakan tipe resmi tersebut setelah memeriksa deklarasi versi yang dipakai.

### Penanganan array argumen rest dan tipe fungsi

Rule ini juga melaporkan `any[]` pada parameter rest secara bawaan karena opsi `ignoreRestArgs` bernilai `false`.

- Jangan mengaktifkan `ignoreRestArgs: true` hanya untuk menghilangkan diagnostic.
- Jika fungsi menerima parameter dengan struktur yang sudah diketahui, tulis parameter secara eksplisit atau gunakan tuple/generic yang mewakili kontrak pemanggilan.
- Jika fungsi meneruskan argumen dari fungsi lain, pertimbangkan `Parameters<T>` agar tipe argumen tetap mengikuti fungsi sumber.
- Jangan mengganti semua `any[]` dengan `unknown[]` tanpa memeriksa apakah fungsi perlu memanggil atau meneruskan argumen tersebut. `unknown` tidak dapat diperlakukan sebagai tipe tertentu sebelum divalidasi.

### Opsi konfigurasi rule

| Opsi             | Nilai bawaan | Panduan                                                                                                                                                                                                                                                                                              |
| ---------------- | ------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `fixToUnknown`   | `false`      | Jika `true`, ESLint menyediakan perbaikan otomatis untuk mengganti anotasi `any` menjadi `unknown`. Penggantian ini lebih aman, tetapi dapat memunculkan error tipe lanjutan karena kode belum melakukan narrowing. Jangan mengaktifkan atau menjalankan perbaikan massal tanpa memeriksa dampaknya. |
| `ignoreRestArgs` | `false`      | Jika `true`, penggunaan `any` pada array parameter rest diabaikan. Pertahankan nilai bawaan kecuali ada alasan desain yang kuat dan persetujuan pengguna.                                                                                                                                            |

Konfigurasi rule sederhana pada flat config:

```js
{
  rules: {
    '@typescript-eslint/no-explicit-any': 'error',
  },
}
```

Jangan menambahkan rule ini secara terpisah jika preset yang digunakan sudah mengaktifkannya. Periksa konfigurasi efektif dan versi plugin terlebih dahulu.

### Hubungan dengan rule lain

- `no-unsafe-assignment`: mendeteksi nilai `any` yang mengalir ke variabel atau properti bertipe lain.
- `no-unsafe-member-access`: mendeteksi akses properti pada nilai `any`.
- `no-unsafe-call`: mendeteksi pemanggilan nilai bertipe `any`.
- `no-unsafe-argument`: mendeteksi argumen `any` yang diteruskan ke parameter bertipe lebih aman.
- `no-unsafe-return`: mendeteksi nilai `any` yang dikembalikan dari fungsi.

Satu anotasi `any` dapat menjadi sumber beberapa diagnostic `no-unsafe-*`. Perbaiki sumber `any` jika memungkinkan, lalu evaluasi semua diagnostic turunannya. Jangan memperbaiki satu per satu dengan suppression.

### Batasan dan larangan

- Jangan mengganti semua `any` dengan `unknown` secara otomatis tanpa menelusuri operasi yang dilakukan.
- Jangan mengganti `any` dengan `object`, `{}`, atau `Function` hanya untuk membungkam linter; tipe tersebut tidak otomatis mewakili kontrak yang benar.
- Jangan memperkenalkan tipe domain yang tidak sesuai dengan data runtime.
- Jangan menggunakan type assertion `as` untuk memaksa `unknown` menjadi tipe tertentu tanpa validasi; skill ini juga melarang type assertion melalui `consistent-type-assertions`.
- Jangan menggunakan `eslint-disable`, `@ts-ignore`, atau suppression untuk menghindari diagnostic. Jika ada batasan eksternal yang benar-benar tidak dapat dimodelkan, jelaskan bukti, dampak, dan pilihan yang tersedia; minta persetujuan eksplisit sebelum pengecualian sesuai aturan global.
- Jangan mengaktifkan `fixToUnknown`, `ignoreRestArgs`, atau menurunkan level rule hanya demi membuat lint lolos.
- Jangan mengklaim tipe data sudah valid hanya karena TypeScript berhasil dikompilasi; validasi runtime tetap diperlukan pada batas data tidak tepercaya.

## Penanganan `@typescript-eslint/no-unnecessary-condition`

### Makna diagnostic

Rule ini menandai ekspresi kondisi yang menurut tipe TypeScript selalu bernilai truthy atau selalu falsy. Kondisi yang diperiksa dapat berupa `if`, operator ternary, `&&`/`||`, optional chaining, callback predicate, dan kondisi perulangan.

Rule ini membutuhkan informasi tipe (type-aware linting), sehingga konfigurasi ESLint harus dapat memuat TypeScript project yang benar. Pemeriksaan ini memiliki biaya analisis tambahan. Jangan memperlakukannya sebagai pemeriksaan sintaks biasa.

**Prinsip utama:** jangan langsung menghapus kondisi hanya untuk menghilangkan diagnostic. Tentukan dahulu apakah deklarasi tipe memang menggambarkan nilai runtime yang mungkin diterima.

### Urutan diagnosis wajib

1. Baca diagnostic lengkap dan buka lokasi kode yang ditunjuk.
2. Telusuri deklarasi tipe ekspresi, tipe parameter/return, generic, union, narrowing, dan sumber nilainya. Jangan menilai hanya dari bentuk ekspresi.
3. Telusuri asal data sampai batas sistem: respons API, JSON, native module, storage, event, database, atau input pengguna. TypeScript tidak memvalidasi nilai runtime dan tipe dapat tidak sesuai dengan data sebenarnya.
4. Tentukan apakah kondisi memang mustahil berdasarkan kontrak tipe yang benar, atau tipe sumber terlalu sempit/tidak akurat.
5. Perbaiki akar masalah pada tipe atau alur data. Hapus pemeriksaan hanya jika kontrak tipe dan perilaku runtime memang menjamin kondisi tersebut tidak diperlukan.
6. Jalankan ESLint kembali pada file terkait dan TypeScript checker. Periksa bahwa perbaikan tidak menghilangkan validasi runtime yang masih diperlukan.

### Pola kasus yang umum

| Bentuk kode                                                | Diagnosis                                                                          | Tindakan yang tepat                                                                                                           |
| ---------------------------------------------------------- | ---------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------- |
| `if (items)` ketika `items: Item[]`                        | Array selalu truthy, termasuk array kosong.                                        | Hapus pemeriksaan keberadaan array bila kontraknya memang non-null. Bila maksudnya memeriksa isi, gunakan `items.length > 0`. |
| `if (mode)` ketika `mode: 'wifi' \| 'mobile'`              | Semua anggota union selalu truthy.                                                 | Gunakan nilai langsung atau percabangan eksplisit seperti `switch (mode)` jika tiap nilai memiliki perilaku berbeda.          |
| `value?.length` ketika `value: string`                     | String non-null menurut tipe; optional chaining tidak diperlukan.                  | Gunakan `value.length` setelah memastikan deklarasi tipe sesuai kenyataan.                                                    |
| `if (value)` ketika `value: string`                        | String dapat berupa string kosong, sehingga pemeriksaan truthiness masih bermakna. | Jangan menghapus pemeriksaan hanya karena nilainya bertipe `string`.                                                          |
| `if (value != null)` ketika `value: string \| null`        | Pemeriksaan null masih diperlukan.                                                 | Pertahankan pemeriksaan dan pastikan union tipe mencakup nilai yang benar-benar mungkin.                                      |
| `.filter(item => item)` pada elemen bertipe objek non-null | Objek selalu truthy; callback tidak menyaring apa pun.                             | Hapus filter jika memang tidak ada kriteria, atau gunakan properti/kondisi yang benar-benar menentukan elemen yang dipilih.   |

Contoh kondisi array yang salah dan perbaikannya:

```ts
function getFirstItem(items: string[]) {
  // Salah: array selalu truthy, meskipun kosong.
  if (items) {
    return items[0];
  }
}
```

Jika maksudnya memeriksa apakah array berisi elemen, gunakan:

```ts
function getFirstItem(items: string[]) {
  if (items.length === 0) {
    return undefined;
  }

  return items[0];
}
```

Jika array sebenarnya boleh tidak tersedia, jangan menyamarkan kontrak itu sebagai `string[]`. Gunakan tipe yang mencerminkan kondisi sebenarnya, misalnya `string[] | null`, lalu pertahankan pemeriksaan null.

### False positive dan keterbatasan analisis tipe

Dokumentasi typescript-eslint menjelaskan sejumlah keterbatasan. Periksa kasus-kasus berikut sebelum mengubah logika:

#### 1. Akses indeks array atau Record yang mungkin tidak memiliki nilai

TypeScript secara default dapat menganggap `array[index]` atau pembacaan key dari `Record<string, T>` selalu menghasilkan `T`, padahal indeks/key tersebut mungkin tidak ada. Akibatnya, pemeriksaan `undefined` dapat salah ditandai sebagai tidak diperlukan.

Contoh:

```ts
const firstName = names[0];

if (firstName !== undefined) {
  useName(firstName);
}
```

Periksa dan pertimbangkan dua cara berikut:

- Aktifkan `noUncheckedIndexedAccess: true` di `tsconfig.json` agar akses indeks/key yang tidak pasti direpresentasikan sebagai kemungkinan `undefined`. Perhatikan bahwa opsi ini dapat menimbulkan diagnostic tambahan di banyak lokasi karena tipe akses indeks menjadi lebih akurat.
- Gunakan `array.at(index)` ketika sesuai dengan target JavaScript/runtime proyek; hasilnya bertipe mungkin `undefined` dan menggambarkan kemungkinan indeks di luar batas.

Jangan menghapus pemeriksaan `undefined` jika indeks atau key memang dapat tidak ditemukan. Pastikan dukungan runtime untuk `.at()` sesuai dengan target proyek.

#### 2. Variabel yang diubah melalui efek samping pemanggilan fungsi

TypeScript dapat mempertahankan hasil narrowing sebelum pemanggilan fungsi dan tidak selalu menyadari bahwa fungsi tersebut mengubah variabel melalui closure atau efek samping. Diagnostic pada kondisi setelah pemanggilan semacam ini dapat menjadi false positive.

Contoh pola yang berisiko:

```ts
let isReady = false;

function refreshState() {
  // Mengubah isReady melalui closure/efek samping.
  isReady = Math.random() > 0.5;
}

refreshState();

if (isReady) {
  startWork();
}
```

Jangan langsung menambahkan type assertion untuk memaksa tipe menjadi `boolean`. Utamakan alur data eksplisit: buat fungsi mengembalikan nilai yang diperbarui, lalu tetapkan hasilnya secara langsung.

```ts
function refreshState(): boolean {
  return Math.random() > 0.5;
}

const isReady = refreshState();

if (isReady) {
  startWork();
}
```

Jika arsitektur mengharuskan perubahan melalui efek samping, telusuri kontrak fungsi dan jelaskan mengapa analisis kontrol alur TypeScript tidak menangkap perubahan tersebut. Jangan mengarang bahwa diagnostic pasti salah sebelum membuktikannya.

#### 3. Tipe objek struktural yang terlalu longgar

TypeScript dapat mengizinkan nilai primitif seperti string atau number memenuhi tipe objek struktural yang hanya mensyaratkan method umum seperti `toString()`. Rule dapat menganggap nilai selalu truthy, padahal nilai runtime primitif seperti `''` atau `0` dapat falsy.

Jangan menganggap mengganti tipe menjadi `object` otomatis menyelesaikan masalah. Perbaiki kontrak tipe agar menggambarkan struktur yang benar-benar dibutuhkan, misalnya mewajibkan properti data yang relevan, bukan hanya method umum. Untuk data eksternal yang belum dipercaya, terima sebagai `unknown` lalu validasi dengan type guard sebelum memasukkannya ke tipe domain.

Jika tipe berasal dari dependensi atau kontrak eksternal dan tidak dapat diperbaiki pada sumbernya, dokumentasikan bukti ketidaksesuaian tipe/runtime dan laporkan diagnostic yang tersisa. Ikuti aturan global integritas linter; jangan menambahkan suppression tanpa persetujuan eksplisit pengguna.

#### 4. Type predicate dan validasi runtime

Opsi `checkTypePredicates` secara bawaan bernilai `false`. Jika diaktifkan, rule juga memeriksa pemanggilan type predicate yang argumennya sudah memiliki tipe hasil yang dijanjikan predicate tersebut.

Jangan menghapus validasi pada batas data tidak tepercaya hanya karena tipe statis menyatakan nilainya sudah benar. Perbaiki tipe di batas input—misalnya gunakan `unknown` sebelum validasi—agar pemeriksaan runtime dan kontrak tipe selaras. Bedakan validasi data eksternal dari pemeriksaan berulang yang benar-benar redundan.

### Opsi konfigurasi rule

Opsi yang didokumentasikan typescript-eslint meliputi:

| Opsi                                                     | Nilai bawaan | Panduan                                                                                                                                                                                                                                                                          |
| -------------------------------------------------------- | ------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `allowConstantLoopConditions`                            | `'never'`    | Kondisi loop konstan ditolak secara bawaan. `'always'` mengizinkan kondisi loop konstan. `'only-allowed-literals'` mengizinkan literal `true`, `false`, `0`, dan `1` pada kondisi loop. Sesuaikan hanya bila pola loop konstan memang menjadi konvensi yang disengaja di proyek. |
| `checkTypePredicates`                                    | `false`      | Jika `true`, pemanggilan type predicate juga diperiksa. Pertimbangkan kebutuhan validasi runtime dan pengujian sebelum mengaktifkannya.                                                                                                                                          |
| `allowRuleToRunWithoutStrictNullChecksIKnowWhatIAmDoing` | `false`      | Opsi ini deprecated. Jangan menjadikannya jalan pintas. Gunakan `strictNullChecks: true` atau `strict: true` pada konfigurasi TypeScript agar analisis null/undefined bermakna.                                                                                                  |

Jangan mengubah opsi rule secara otomatis hanya untuk menghilangkan error. Periksa konfigurasi proyek dan alasan teknis sebelum merekomendasikan perubahan.

### Batasan dan larangan

- Jangan menghapus pemeriksaan null/undefined jika data runtime memang dapat nullish.
- Jangan mengganti kondisi dengan truthiness yang berbeda makna. Contohnya, pemeriksaan `value !== undefined` tidak selalu setara dengan `if (value)`, karena nilai `0`, `false`, dan string kosong memiliki perilaku berbeda.
- Jangan menggunakan type assertion seperti `as boolean` untuk mengakali diagnostic, terutama karena konfigurasi skill ini melarang type assertion `as`.
- Jangan menambah `eslint-disable`, `@ts-ignore`, atau suppression sejenis. Jika false positive terbukti tidak dapat diperbaiki pada tipe/alur data, laporkan bukti dan minta persetujuan eksplisit sesuai aturan global.
- Jangan mematikan rule atau mengendurkan konfigurasi TypeScript untuk membuat lint lolos.
- Jangan mengklaim false positive hanya karena developer mengetahui bahwa fungsi lain memiliki efek samping; telusuri implementasi dan alur nilai terlebih dahulu.

## Prosedur Wajib Saat Menangani Diagnostic ESLint

Sebelum menganalisis atau memperbaiki error ESLint:

1. Baca file konfigurasi ESLint yang berlaku pada repository aktif (`eslint.config.js` atau `.eslintrc.*`).
2. Ambil rule ID persis dari diagnostic dan cari deklarasinya di file konfigurasi.
3. Baca tautan yang dipasangkan dengan rule pemicu, lalu jalankan `webfetch` Kilo Code untuk mengambil isi halaman tersebut. ChatGPT menggunakan alat penelusuran web yang tersedia. Jangan memakai komentar URL, hasil pencarian, cuplikan, atau judul halaman sebagai pengganti isi dokumentasi.
4. Baca bagian halaman yang menjelaskan tujuan rule, kondisi pemicu, opsi, contoh, dan batasannya. Jika beberapa rule berbeda menghasilkan diagnostic, ambil dan baca dokumentasi hanya untuk rule-rule yang benar-benar muncul, masing-masing satu kali.
5. Jika tautan rule yang memicu diagnostic belum ada, cari dokumentasi resmi khusus rule tersebut, ambil dan baca isinya, lalu usulkan penambahan tautan pada deklarasi rule setelah perubahan konfigurasi disetujui.
6. Jika `webfetch` gagal atau tidak tersedia, coba alat pembaca halaman web resmi lain yang tersedia. Jika isi halaman tetap tidak dapat diambil, hentikan diagnosis dan perubahan untuk diagnostic tersebut; laporkan `rule ID`, URL, dan error akses yang nyata tanpa menebak perbaikan.
7. Cocokkan dokumentasi rule dengan diagnostic, konfigurasi efektif, dan kode sebelum memilih perbaikan.

Jangan mulai diagnosis atau pengeditan ESLint sebelum isi dokumentasi rule yang tepat berhasil diambil dan dibaca pada sesi tersebut.

## Aturan Wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill.
2. File `eslint.config.js` harus berada di root proyek (bukan di subfolder).
3. `parserOptions` harus memakai `projectService: true` agar type-checked linting berfungsi. Jangan memakai `project: ['./tsconfig.json']` pada TypeScript 6.0: saat ESLint menerapkan perbaikan otomatis (`--fix`/`--fix-dry-run`) lalu file di-parse ulang, program single-run dari `project` membuat internal TypeScript crash `Cannot read properties of undefined (reading 'includes')` di `normalizeSlashes`/`getLocalModuleSpecifier` (microsoft/TypeScript#64412, ditutup _not planned_; terverifikasi pada typescript 6.0.3 + typescript-estree 8.74.0, sedangkan `projectService: true` tidak crash).
4. `as const` dan `as unknown` masih diizinkan oleh `consistent-type-assertions` (tidak override type checker).
5. `as any` ditangani oleh rules `no-unsafe-*` (tidak perlu pengecualian tambahan).
6. Setiap `JSON.parse()` harus divalidasi dengan type guard sebelum digunakan.
7. Setiap panggilan native yang mengembalikan `any` harus divalidasi dengan type guard.
8. Jangan menggunakan `eslint-disable-next-line` atau suppression untuk melewati `no-unsafe-assignment`. Terima nilai dari `JSON.parse()` atau API native yang bertipe `any` sebagai `unknown`, lalu validasi dengan type guard sebelum digunakan. Jika diagnostic tetap muncul karena false positive yang terbukti, ikuti aturan global `integritas_linter.md` dan tunggu persetujuan eksplisit pengguna sebelum pengecualian.

## Yang tidak dilakukan

- Jangan menggunakan `as T` untuk memaksa tipe data tanpa validasi runtime.
- Jangan menggunakan `as any` untuk menyembunyikan error tipe.
- Jangan menempatkan `eslint.config.js` di subfolder (ESLint v10 mencari konfigurasi dari direktori file yang di-lint).
- Jangan mengubah `name` skill tanpa alasan perubahan identitas yang jelas.

## Verifikasi

Setelah mengonfigurasi ESLint, jalankan:

```bash
npx eslint src/app/index.tsx
```

Hasil yang diharapkan: 0 errors, 0 warnings.

Untuk TypeScript:

```bash
npx tsc --noEmit
```

Pastikan tidak ada error dari file yang dikonfigurasi ESLint.

## Referensi

- [typescript-eslint no-explicit-any](https://typescript-eslint.io/rules/no-explicit-any/)
- [typescript-eslint consistent-type-assertions](https://typescript-eslint.io/rules/consistent-type-assertions/)
- [typescript-eslint no-unsafe-type-assertion](https://typescript-eslint.io/rules/no-unsafe-type-assertion/)
- [typescript-eslint no-unsafe-\* rules](https://typescript-eslint.io/rules/)
- [ESLint v10 Migration Guide](https://eslint.org/docs/latest/use/migrate-to-10.0.0)
