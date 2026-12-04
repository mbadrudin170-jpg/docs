---
name: panduan-eslint
description: Gunakan saat mengonfigurasi atau memperbaiki ESLint v10 flat config pada proyek TypeScript/React Native Expo, termasuk diagnostic @typescript-eslint/no-unsafe-*, @typescript-eslint/no-unnecessary-condition, validasi type guard, dan pemeriksaan tipe.
---

# Panduan ESLint

## Tujuan

Menstandarkan konfigurasi ESLint v10 flat config (`eslint.config.js`) untuk proyek React Native Expo dengan TypeScript, yang mencakup:

- Rules `@typescript-eslint/no-unsafe-*` untuk mencegah bug runtime (`any` bocor)
- Penanganan `@typescript-eslint/no-unnecessary-condition` berdasarkan tipe aktual, termasuk pembedaan kondisi redundan dan false positive
- Larangan type assertion `as` melalui `@typescript-eslint/consistent-type-assertions` dengan `assertionStyle: 'never'`
- Type guard sebagai pengganti `as` untuk validasi tipe data
- Pengelompokan rules berdasarkan kategori dengan komentar

## File yang dikelola

- `eslint.config.js` — konfigurasi ESLint v10 flat config di root proyek
- `tsconfig.json` — konfigurasi TypeScript (untuk `project` pada ESLint type-checked linting)

## Pemicu penggunaan

- Pengguna ingin mengonfigurasi ESLint v10 flat config untuk proyek React Native Expo.
- Pengguna mendapatkan diagnostic `@typescript-eslint/no-unnecessary-condition` dan membutuhkan diagnosis serta perbaikan yang sesuai dengan tipe TypeScript.
- Pengguna ingin menambahkan atau memperbaiki rules `@typescript-eslint/no-unsafe-*` untuk mencegah bug runtime.
- Pengguna ingin melarang type assertion `as` dan menggunakan type guard sebagai penggantinya.
- Pengguna ingin mengelompokkan rules ESLint berdasarkan kategori dengan komentar.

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
        project: ['./tsconfig.json'],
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
      '@typescript-eslint/consistent-type-assertions': ['error', { assertionStyle: 'never' }],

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
  return Array.isArray(value) && value.every((item) => typeof item === 'string');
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
  return value !== null && typeof value === 'object' && 'ssid' in value && 'bssid' in value;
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

| Kategori                | Rule                                            | Level | Keterangan                                  |
| ----------------------- | ----------------------------------------------- | ----- | ------------------------------------------- |
| Runtime Safety          | `@typescript-eslint/no-unsafe-assignment`       | error | Mencegah assign `any` ke variable/property  |
| Runtime Safety          | `@typescript-eslint/no-unsafe-call`             | error | Mencegah panggil fungsi bertipe `any`       |
| Runtime Safety          | `@typescript-eslint/no-unsafe-member-access`    | error | Mencegah akses property pada `any`          |
| Runtime Safety          | `@typescript-eslint/no-unsafe-return`           | error | Mencegah return `any` dari fungsi           |
| Runtime Safety          | `@typescript-eslint/no-unsafe-argument`         | error | Mencegah pass `any` ke argumen fungsi       |
| Type Correctness        | `@typescript-eslint/no-unnecessary-condition`   | error | Menandai kondisi yang selalu truthy/falsy menurut tipe TypeScript; memerlukan informasi tipe |
| Type Assertition        | `@typescript-eslint/consistent-type-assertions` | error | Larang `as` (assertionStyle: 'never')       |
| Code Style              | `eqeqeq`                                        | error | Wajib `===` dan `!==`                       |
| Code Style              | `semi`                                          | error | Wajib titik koma                            |
| Code Style              | `quotes`                                        | error | Wajib single quotes                         |
| Deprecated API          | `@typescript-eslint/no-deprecated`              | warn  | Deteksi API deprecated                      |
| Unused/Console/Debugger | `no-unused-vars`                                | off   | Matikan peringatan variabel tidak digunakan |
| Unused/Console/Debugger | `no-console`                                    | off   | Izinkan `console.log`                       |
| Unused/Console/Debugger | `no-debugger`                                   | error | Larang `debugger` statement                 |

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

| Bentuk kode | Diagnosis | Tindakan yang tepat |
|---|---|---|
| `if (items)` ketika `items: Item[]` | Array selalu truthy, termasuk array kosong. | Hapus pemeriksaan keberadaan array bila kontraknya memang non-null. Bila maksudnya memeriksa isi, gunakan `items.length > 0`. |
| `if (mode)` ketika `mode: 'wifi' \| 'mobile'` | Semua anggota union selalu truthy. | Gunakan nilai langsung atau percabangan eksplisit seperti `switch (mode)` jika tiap nilai memiliki perilaku berbeda. |
| `value?.length` ketika `value: string` | String non-null menurut tipe; optional chaining tidak diperlukan. | Gunakan `value.length` setelah memastikan deklarasi tipe sesuai kenyataan. |
| `if (value)` ketika `value: string` | String dapat berupa string kosong, sehingga pemeriksaan truthiness masih bermakna. | Jangan menghapus pemeriksaan hanya karena nilainya bertipe `string`. |
| `if (value != null)` ketika `value: string \| null` | Pemeriksaan null masih diperlukan. | Pertahankan pemeriksaan dan pastikan union tipe mencakup nilai yang benar-benar mungkin. |
| `.filter(item => item)` pada elemen bertipe objek non-null | Objek selalu truthy; callback tidak menyaring apa pun. | Hapus filter jika memang tidak ada kriteria, atau gunakan properti/kondisi yang benar-benar menentukan elemen yang dipilih. |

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

| Opsi | Nilai bawaan | Panduan |
|---|---|---|
| `allowConstantLoopConditions` | `'never'` | Kondisi loop konstan ditolak secara bawaan. `'always'` mengizinkan kondisi loop konstan. `'only-allowed-literals'` mengizinkan literal `true`, `false`, `0`, dan `1` pada kondisi loop. Sesuaikan hanya bila pola loop konstan memang menjadi konvensi yang disengaja di proyek. |
| `checkTypePredicates` | `false` | Jika `true`, pemanggilan type predicate juga diperiksa. Pertimbangkan kebutuhan validasi runtime dan pengujian sebelum mengaktifkannya. |
| `allowRuleToRunWithoutStrictNullChecksIKnowWhatIAmDoing` | `false` | Opsi ini deprecated. Jangan menjadikannya jalan pintas. Gunakan `strictNullChecks: true` atau `strict: true` pada konfigurasi TypeScript agar analisis null/undefined bermakna. |

Jangan mengubah opsi rule secara otomatis hanya untuk menghilangkan error. Periksa konfigurasi proyek dan alasan teknis sebelum merekomendasikan perubahan.

### Batasan dan larangan

- Jangan menghapus pemeriksaan null/undefined jika data runtime memang dapat nullish.
- Jangan mengganti kondisi dengan truthiness yang berbeda makna. Contohnya, pemeriksaan `value !== undefined` tidak selalu setara dengan `if (value)`, karena nilai `0`, `false`, dan string kosong memiliki perilaku berbeda.
- Jangan menggunakan type assertion seperti `as boolean` untuk mengakali diagnostic, terutama karena konfigurasi skill ini melarang type assertion `as`.
- Jangan menambah `eslint-disable`, `@ts-ignore`, atau suppression sejenis. Jika false positive terbukti tidak dapat diperbaiki pada tipe/alur data, laporkan bukti dan minta persetujuan eksplisit sesuai aturan global.
- Jangan mematikan rule atau mengendurkan konfigurasi TypeScript untuk membuat lint lolos.
- Jangan mengklaim false positive hanya karena developer mengetahui bahwa fungsi lain memiliki efek samping; telusuri implementasi dan alur nilai terlebih dahulu.

## Aturan Wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill.
2. File `eslint.config.js` harus berada di root proyek (bukan di subfolder).
3. `tsconfig.json` harus memiliki `project: ['./tsconfig.json']` pada `parserOptions` agar type-checked linting berfungsi.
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

- [typescript-eslint consistent-type-assertions](https://typescript-eslint.io/rules/consistent-type-assertions/)
- [typescript-eslint no-unsafe-type-assertion](https://typescript-eslint.io/rules/no-unsafe-type-assertion/)
- [typescript-eslint no-unsafe-\* rules](https://typescript-eslint.io/rules/)
- [ESLint v10 Migration Guide](https://eslint.org/docs/latest/use/migrate-to-10.0.0)

