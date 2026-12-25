---
name: setup-tema-expo
description: Gunakan saat perlu menyiapkan/mengkonfigurasi tema mode (Terang/Gelap/Otomatis) lewat store tema submodule shared_react_native dan hook useTheme, termasuk label/ikon Mode.getLabel/Mode.getIcon, sinkronisasi NavigationBar dan StatusBar di aplikasi React Native Expo dengan Expo Router, serta menahan isi Modal React Native di dalam area aman layar lewat inset useSafeAreaInsets karena modal tidak mewarisi padding SafeArea layar induknya.
---

# Skill Setup Tema Expo

## Tujuan dan pemicu

Gunakan skill ini saat membuat, meninjau, atau memperbaiki sistem tema (Terang/Gelap/Otomatis) di aplikasi React Native Expo yang tema bersamanya berada di submodule `shared_react_native`, termasuk store mode tema, hook `useTheme`, label/ikon opsi tema, sinkronisasi NavigationBar dan StatusBar Android, dan UI pemilih tema di halaman pengaturan.

Pemicu:

- Membuat atau memperbaiki store mode tema (`useTemaStore`) dan `loadMode`/`setMode`
- Membuat atau memakai hook `useTheme` untuk mendapatkan token warna efektif
- Menambah opsi tema baru pada pemilih tema (label dan ikon dari `Mode.getLabel`/`Mode.getIcon`)
- Menyimpan/memuat mode tema ke `AsyncStorage`
- Menyinkronkan background dan warna ikon NavigationBar Android sesuai tema
- Menyetel latar belakang StatusBar di Android
- Membuat komponen daun yang membutuhkan warna tema
- Isi `Modal` React Native menutupi status bar, navigation bar, atau notch karena tidak tertahan area aman layar

## File yang relevan

- `shared_react_native/src/tema/tema-store.ts` — store Zustand `useTemaStore` (`mode`, `setMode`, `loadMode`), kunci `AsyncStorage`, dan kelas `Mode` (`getLabel`/`getIcon`)
- `shared_react_native/src/tema/use-theme.ts` — hook `useTheme` yang me-resolve mode ke token warna `Colors`
- `shared_react_native/src/tema/theme.ts` — definisi token warna `Colors.light`/`Colors.dark` dan `Spacing`
- `src/app/_layout.tsx` — root layout yang memuat `loadMode`, menyinkronkan `SystemUI`/`NavigationBar`, dan `ThemeProvider`
- `src/app/(tabs)/settings.tsx` — halaman Pengaturan dengan pemilih tema berbasis `Mode.getLabel`/`Mode.getIcon`
- `MEMORI.md` — konvensi tema proyek (bagian Konvensi)

Submodule tema mengimpor `@react-native-async-storage/async-storage`; paket runtime-nya dipasang di aplikasi utama dan wajib tercantum pada `peerDependencies` submodule. Jangan membuat `node_modules`/`package-lock.json` di dalam submodule hanya untuk itu.

## Aturan wajib

1. **Mode tema disimpan ke `AsyncStorage`** dengan kunci `openspot_theme_mode_v1` di `shared_react_native/src/tema/tema-store.ts:7`. Nilai valid: `'light'`, `'dark'`, `'auto'` (tipe `ThemeMode` di `shared_react_native/src/tema/tema-store.ts:5`).
2. **Store memakai Zustand** (`useTemaStore` di `shared_react_native/src/tema/tema-store.ts:43`) dengan nilai awal `mode: 'light'`; mode tersimpan dimuat lewat `loadMode()` yang dipanggil sekali dari root layout. Validasi nilai tersimpan terbatas pada tiga nilai valid di atas.
3. **Mode `auto` mengikuti skema sistem**, bukan jam. `useTheme` mengembalikan `Colors.dark` bila `useColorScheme` react-native bernilai `'dark'`, selain itu `Colors.light` (`shared_react_native/src/tema/use-theme.ts:15`). Jangan berasumsi `auto` berarti pergantian berdasarkan jam tanpa membaca implementasi terpasang.
4. **Komponen daun memanggil `useTheme()` sendiri** di dalam komponen dan tidak menerima tema sebagai prop dari screen. Mengirim prop tema berulang pada setiap item daftar (mis. per baris `LegendList`) membuat perbandingan props selalu berubah dan mematikan memo/daur ulang baris.
5. **Label dan ikon opsi tema berasal dari satu sumber**: `Mode.getLabel(mode)` (`shared_react_native/src/tema/tema-store.ts:14`) dan `Mode.getIcon(mode)` (`shared_react_native/src/tema/tema-store.ts:25`) yang mengembalikan nama ikon Ionicons `'sunny'`/`'moon'`/`'refresh-outline'`. Di layar pemanggil, turunkan tipe ikon dari `ReturnType<typeof Mode.getIcon>` agar nama ikon tidak diketik ulang sebagai string bebas.
6. **NavigationBar background** diatur via `expo-system-ui` (`SystemUI.setBackgroundColorAsync`), bukan via `expo-navigation-bar` (yang tidak menyediakan `setBackgroundColorAsync` di versi baru).
7. **StatusBar background** tidak dapat diatur via prop `backgroundColor` pada `StatusBar` dari `expo-status-bar` atau `react-native` di Expo SDK 58. Gunakan `expo-system-ui` (`SystemUI.setBackgroundColorAsync`) untuk latar belakang status bar di Android. Pilih warna yang kontras dengan `barStyle`:
   - Latar hitam (`#000000`) + `barStyle="light-content"` (ikon putih)
   - Latar putih (`#ffffff`) + `barStyle="dark-content"` (ikon hitam)
8. **NavigationBar icon style** diatur via komponen `<NavigationBar style="light" />` atau `"dark"`:
   - Mode gelap: background `#000000` + `style="light"` (ikon terang)
   - Mode terang: background `#ffffff` + `style="dark"` (ikon gelap)
   - Prop `style` hanya mengatur warna ikon tombol navigasi, bukan background; background tetap diatur via `SystemUI.setBackgroundColorAsync` dalam `useEffect` yang bergantung pada tema efektif.
   - Tema efektif dihitung sekali sebagai `mode === 'dark' || (mode === 'auto' && colorScheme === 'dark')` dari `useColorScheme` react-native.
9. **Jangan pakai** `ThemedView`/`ThemedText` expo-router untuk tema kustom; gunakan `useTheme()` dan token dari `Colors`.
10. Jangan membuat ulang `ThemeModeProvider`/`useColorScheme` kustom di aplikasi utama bila store tema submodule sudah menyediakan `useTemaStore` dan `useTheme`; ekstensi dilakukan di submodule agar dipakai semua proyek.
11. Perubahan yang menyentuh modul native (`expo-system-ui`, `expo-navigation-bar`, AsyncStorage) memerlukan rebuild APK/development build agar diterapkan; perubahan JavaScript tema saja cukup lewat Metro.
12. **Isi `Modal` React Native wajib menahan diri sendiri di dalam area aman.** `Modal` dirender di jendela terpisah oleh sistem, sehingga padding aman dari `SafeArea` layar induk tidak terbawa ke dalamnya; membungkus `<Modal>` dengan `SafeArea` dari luar tidak berpengaruh karena yang berada di jendela terpisah adalah isi modal. Baca inset lewat `useSafeAreaInsets` dari `react-native-safe-area-context` di komponen pemilik modal, lalu terapkan keempat sisinya sebagai padding pada penampung terdalam di dalam modal. Pola ini sudah dipakai `AppBar` proyek pada `shared_react_native/src/componen/appbar.tsx:18`. Nama properti resmi API (`top`, `bottom`, `left`, `right`) dipertahankan apa adanya; hanya nama variabel lokalnya yang boleh dialiaskan ke bahasa Indonesia.

## Contoh implementasi

### Store tema — `shared_react_native/src/tema/tema-store.ts`

```ts
import AsyncStorage from '@react-native-async-storage/async-storage';
import { create } from 'zustand';

export type ThemeMode = 'light' | 'dark' | 'auto';

const STORAGE_KEY = 'openspot_theme_mode_v1';

export class Mode {
  static getLabel(mode: ThemeMode): string {
    switch (mode) {
      case 'light':
        return 'Terang';
      case 'dark':
        return 'Gelap';
      case 'auto':
        return 'Otomatis';
    }
  }

  static getIcon(mode: ThemeMode): 'sunny' | 'moon' | 'refresh-outline' {
    switch (mode) {
      case 'light':
        return 'sunny';
      case 'dark':
        return 'moon';
      case 'auto':
        return 'refresh-outline';
    }
  }
}

interface TemaState {
  mode: ThemeMode;
  setMode: (mode: ThemeMode) => void;
  loadMode: () => Promise<void>;
}

export const useTemaStore = create<TemaState>((set) => ({
  mode: 'light',
  setMode: (nextMode) => {
    set({ mode: nextMode });
    AsyncStorage.setItem(STORAGE_KEY, nextMode).catch((error) => {
      console.error('Gagal menyimpan tema:', error);
    });
  },
  loadMode: async () => {
    const stored = await AsyncStorage.getItem(STORAGE_KEY);
    if (stored === 'light' || stored === 'dark' || stored === 'auto') {
      set({ mode: stored });
    }
  },
}));
```

### Hook tema — `shared_react_native/src/tema/use-theme.ts`

```ts
import { useColorScheme } from 'react-native';

import { useTemaStore } from './tema-store';
import { Colors } from './theme';

export function useTheme() {
  const { mode } = useTemaStore();
  const systemScheme = useColorScheme();
  if (mode === 'auto') {
    return systemScheme === 'dark' ? Colors.dark : Colors.light;
  }
  return Colors[mode];
}
```

### Root layout — sinkronisasi `src/app/_layout.tsx`

```tsx
import { NavigationBar } from 'expo-navigation-bar';
import * as SystemUI from 'expo-system-ui';
import { useEffect } from 'react';
import { useColorScheme } from 'react-native';

import { useTemaStore } from '../../shared_react_native/src/tema/tema-store';

export default function RootLayout() {
  const colorScheme = useColorScheme();
  const { mode, loadMode } = useTemaStore();
  const temaEfektifGelap =
    mode === 'dark' || (mode === 'auto' && colorScheme === 'dark');

  useEffect(() => {
    void loadMode();
  }, [loadMode]);

  useEffect(() => {
    void SystemUI.setBackgroundColorAsync(
      temaEfektifGelap ? '#000000' : '#ffffff'
    );
  }, [temaEfektifGelap]);

  return <NavigationBar style={temaEfektifGelap ? 'light' : 'dark'} />;
}
```

`barStyle="dark-content"` membuat ikon status bar berwarna hitam agar terlihat pada latar belakang putih. Untuk latar belakang hitam (`#000000`), gunakan `barStyle="light-content"` agar ikon putih. Jangan gunakan prop `backgroundColor` pada `<StatusBar>` — prop tersebut tidak dikenali oleh tipe `StatusBar` di Expo SDK 58.

### Pengaturan — pemilih tema `src/app/(tabs)/settings.tsx`

```tsx
import { Ionicons } from '@expo/vector-icons';

import {
  Mode,
  useTemaStore,
  type ThemeMode,
} from '../../../shared_react_native/src/tema/tema-store';
import { useTheme } from '../../../shared_react_native/src/tema/use-theme';

type ThemeOption = {
  value: ThemeMode;
  label: string;
  icon: ReturnType<typeof Mode.getIcon>;
};

export default function SettingsScreen() {
  const { mode, setMode } = useTemaStore();
  const tema = useTheme();
  const options: ThemeOption[] = [
    {
      value: 'light',
      label: Mode.getLabel('light'),
      icon: Mode.getIcon('light'),
    },
    { value: 'dark', label: Mode.getLabel('dark'), icon: Mode.getIcon('dark') },
    { value: 'auto', label: Mode.getLabel('auto'), icon: Mode.getIcon('auto') },
  ];
  // Render segment dengan onPress={() => setMode(option.value)};
  // ikon dirender: <Ionicons name={option.icon} ... />
}
```

## Langkah

1. **Periksa sumber tema aktual sebelum mengubah apa pun.** Baca store dan hook tema terpasang (di repo ini submodule `shared_react_native/src/tema/`), root layout pemanggil `loadMode`, dan layar pengaturan. Jangan menebak nama file (`src/hooks/theme-mode.tsx` dan sejenisnya) dari kebiasaan proyek lain.
2. **Tambahkan mode/opsi baru di satu tempat.** Nilai `ThemeMode` baru wajib ditambah pada validasi `loadMode`, `Mode.getLabel`, `Mode.getIcon`, dan cabang resolusi `useTheme` secara bersamaan; lalu daftarkan pada array opsi layar pengaturan.
3. **Ikuti pola komponen daun.** Komponen yang hanya butuh warna memanggil `useTheme()` sendiri; jangan menambahkan prop tema baru dari screen ke komponen daun.
4. **Sinkronkan bar sistem dari tema efektif.** Hitung tema efektif sekali di root layout, pakai untuk `SystemUI.setBackgroundColorAsync` (dalam `useEffect`) dan `style` `<NavigationBar>` secara konsisten.
5. **Verifikasi** dengan langkah di bagian Verifikasi, lalu catat keputusan pada `MEMORI.md` bila konvensi berubah.

## Pemicu penggunaan

- Pengguna meminta menambah/memperbaiki mode tema, opsi pemilih tema, atau warna dari token tema.
- `barStyle`, NavigationBar, atau StatusBar tidak kontras setelah ganti tema.
- Komponen baru membutuhkan token warna tetapi belum ada sumber temanya.
- Melihat impor `@/constants/theme` atau hook tema lokal yang tidak ada di repo.
- Gambar atau konten di dalam `Modal` React Native tampil di bawah status bar atau navigation bar karena isi modal tidak tertahan area aman layar.

## Yang tidak dilakukan

- Jangan meniru pola `ThemeModeProvider` dari proyek lama bila store submodule sudah ada.
- Jangan meneruskan tema sebagai prop ke komponen daun yang dipakai berulang dalam daftar.
- Jangan hardcode string label/ikon tema di layar bila `Mode.getLabel`/`Mode.getIcon` sudah menyediakannya.
- Jangan mengubah kunci `AsyncStorage` tema tanpa migrasi nilai tersimpan.

## Verifikasi

- Jalankan `npx tsc --noEmit` — pastikan tidak ada error TS pada file tema dan pemakainya.
- Jalankan `npx eslint` pada file tema yang diubah — pastikan lolos.
- Mode `auto` harus mengikuti skema sistem (`light`/`dark` dari `useColorScheme`), bukan jam.
- NavigationBar harus kontras: background gelap + ikon terang, atau background terang + ikon gelap.
- StatusBar background diterapkan via `SystemUI.setBackgroundColorAsync`, bukan via prop `backgroundColor` pada `<StatusBar>`.
- `barStyle` harus kontras dengan latar belakang: `#000000` + `light-content` (ikon putih), atau `#ffffff` + `dark-content` (ikon hitam).
- Pilihan tema harus persisten setelah app di-restart (via `AsyncStorage` dan `loadMode` di root layout).
- Impor tema dari submodule memakai path submodule yang benar; impor alias host (`@/constants/theme`, `@/hooks/...`) untuk tema submodule akan gagal bundling Metro.
- Isi `Modal` tidak menutupi status bar, navigation bar, atau notch: inset dibaca lewat `useSafeAreaInsets` dan diterapkan sebagai padding penampung terdalam di dalam modal. Tampilan ini tetap harus dibuktikan langsung di perangkat, karena keberhasilan pemeriksaan statis tidak membuktikan posisi gambar di dalam jendela modal.

## Referensi

- Expo SystemUI docs — https://docs.expo.dev/versions/latest/sdk/system-ui/
- Expo NavigationBar docs — https://docs.expo.dev/versions/latest/sdk/navigation-bar/
- AsyncStorage docs — https://docs.expo.dev/versions/latest/sdk/async-storage/
