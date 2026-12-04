---
name: panduan-eslint
description: Gunakan saat mengonfigurasi ESLint v10 flat config, menambahkan rules @typescript-eslint/no-unsafe-*, dan menerapkan type guard sebagai pengganti type assertion `as` untuk validasi tipe data di React Native Expo.
---

# Panduan ESLint

## Tujuan

Menstandarkan konfigurasi ESLint v10 flat config (`eslint.config.js`) untuk proyek React Native Expo dengan TypeScript, yang mencakup:

- Rules `@typescript-eslint/no-unsafe-*` untuk mencegah bug runtime (`any` bocor)
- Larangan type assertion `as` melalui `@typescript-eslint/consistent-type-assertions` dengan `assertionStyle: 'never'`
- Type guard sebagai pengganti `as` untuk validasi tipe data
- Pengelompokan rules berdasarkan kategori dengan komentar

## File yang dikelola

- `eslint.config.js` — konfigurasi ESLint v10 flat config di root proyek
- `tsconfig.json` — konfigurasi TypeScript (untuk `project` pada ESLint type-checked linting)

## Pemicu penggunaan

- Pengguna ingin mengonfigurasi ESLint v10 flat config untuk proyek React Native Expo.
- Pengguna ingin menambahkan rules `@typescript-eslint/no-unsafe-*` untuk mencegah bug runtime.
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
| Type Assertition        | `@typescript-eslint/consistent-type-assertions` | error | Larang `as` (assertionStyle: 'never')       |
| Code Style              | `eqeqeq`                                        | error | Wajib `===` dan `!==`                       |
| Code Style              | `semi`                                          | error | Wajib titik koma                            |
| Code Style              | `quotes`                                        | error | Wajib single quotes                         |
| Deprecated API          | `@typescript-eslint/no-deprecated`              | warn  | Deteksi API deprecated                      |
| Unused/Console/Debugger | `no-unused-vars`                                | off   | Matikan peringatan variabel tidak digunakan |
| Unused/Console/Debugger | `no-console`                                    | off   | Izinkan `console.log`                       |
| Unused/Console/Debugger | `no-debugger`                                   | error | Larang `debugger` statement                 |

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

