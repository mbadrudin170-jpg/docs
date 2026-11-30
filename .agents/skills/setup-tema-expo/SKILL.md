---
name: setup-tema-expo
description: Gunakan saat perlu menyiapkan/mengkonfigurasi tema mode (Light/Dark/Auto), custom useColorScheme, dan sinkronisasi NavigationBar di aplikasi React Native Expo dengan Expo Router.
---

# Skill Setup Tema Expo

## Tujuan dan pemicu

Gunakan skill ini saat membuat, meninjau, atau memperbaiki sistem tema (Light/Dark/Auto) di aplikasi React Native Expo, termasuk custom `useColorScheme`, `ThemeModeProvider`, sinkronisasi NavigationBar Android, dan UI toggle tema di halaman pengaturan.

Pemicu:
- Membuat atau memperbaiki `ThemeModeProvider` dan `useThemeMode` hook
- Membuat atau memperbaiki custom `useColorScheme` yang mengembalikan `resolvedScheme`
- Menyimpan/memuat tema mode ke `AsyncStorage`
- Menyinkronkan background dan warna ikon NavigationBar Android sesuai tema
- Membuat UI toggle tema (Light/Dark/Auto) di halaman pengaturan

## File yang relevan

- `src/hooks/theme-mode.tsx` — `ThemeModeProvider` dan `useThemeMode`
- `src/hooks/use-color-scheme.ts` — custom `useColorScheme` yang mengembalikan `resolvedScheme`
- `src/app/_layout.tsx` — root layout dengan `ThemeModeProvider` dan `NavigationBarSync`
- `src/app/(tabs)/settings.tsx` — halaman pengaturan dengan toggle tema
- `docs/MEMORI.md` — konvensi tema (bagian Konvensi)

## Aturan wajib

1. **Tema mode disimpan ke `AsyncStorage`** dengan kunci `openspot_theme_mode_v1`. Nilai valid: `'light'`, `'dark'`, `'auto'`.
2. **Mode `auto`** berganti otomatis berdasarkan jam: light pukul 07:00–19:00, di luar itu dark.
3. **`resolvedScheme`** adalah hasil resolusi mode ke `'light'` atau `'dark'`, digunakan untuk menentukan warna UI.
4. **NavigationBar background** diatur via `expo-system-ui` (`SystemUI.setBackgroundColorAsync`), bukan via `expo-navigation-bar` (yang tidak menyediakan `setBackgroundColorAsync` di versi baru).
5. **NavigationBar icon style** diatur via komponen `<NavigationBar style="light" />` atau `"dark"`:
   - Mode gelap: background `#000000` + `style="light"` (ikon terang)
   - Mode terang: background `#ffffff` + `style="dark"` (ikon gelap)
6. **Jangan pakai** `ThemedView`/`ThemedText` expo-router untuk tema kustom; gunakan manual colors atau custom hook.
7. **Custom `useColorScheme`** dari `@/hooks/use-color-scheme` (bukan dari expo-router) untuk konsistensi dengan `ThemeModeProvider`.
8. Perubahan tema memerlukan native rebuild (`npx expo run:android`) agar `NavigationBar` dan `expo-system-ui` diterapkan dengan benar.

## Contoh implementasi

### `src/hooks/theme-mode.tsx`

```tsx
import AsyncStorage from '@react-native-async-storage/async-storage';
import React, { createContext, useContext, useEffect, useMemo, useState } from 'react';

type ResolvedScheme = 'light' | 'dark';
export type ThemeMode = 'light' | 'dark' | 'auto';

interface ThemeModeContextValue {
  mode: ThemeMode;
  setMode: (mode: ThemeMode) => void;
  resolvedScheme: ResolvedScheme;
}

const STORAGE_KEY = 'openspot_theme_mode_v1';
const ThemeModeContext = createContext<ThemeModeContextValue | undefined>(undefined);

function getAutoSchemeByTime(date: Date = new Date()): ResolvedScheme {
  const hour = date.getHours();
  return hour >= 7 && hour < 19 ? 'light' : 'dark';
}

export function ThemeModeProvider({ children }: { children: React.ReactNode }) {
  const [mode, setModeState] = useState<ThemeMode>('auto');
  const [tick, setTick] = useState(0);

  useEffect(() => {
    let mounted = true;
    const loadMode = async () => {
      try {
        const stored = await AsyncStorage.getItem(STORAGE_KEY);
        if (!mounted || !stored) return;
        if (stored === 'light' || stored === 'dark' || stored === 'auto') {
          setModeState(stored);
        }
      } catch (error) {
        console.error('Failed to load theme mode:', error);
      }
    };
    void loadMode();
    return () => { mounted = false; };
  }, []);

  useEffect(() => {
    if (mode !== 'auto') return;
    const timer = setInterval(() => setTick((prev) => prev + 1), 60000);
    return () => clearInterval(timer);
  }, [mode]);

  const setMode = (nextMode: ThemeMode) => {
    setModeState(nextMode);
    AsyncStorage.setItem(STORAGE_KEY, nextMode).catch((error) => {
      console.error('Failed to save theme mode:', error);
    });
  };

  const resolvedScheme: ResolvedScheme = useMemo(() => {
    void tick;
    if (mode === 'light') return 'light';
    if (mode === 'dark') return 'dark';
    return getAutoSchemeByTime();
  }, [mode, tick]);

  return (
    <ThemeModeContext.Provider value={{ mode, setMode, resolvedScheme }}>
      {children}
    </ThemeModeContext.Provider>
  );
}

export function useThemeMode() {
  const context = useContext(ThemeModeContext);
  if (!context) {
    throw new Error('useThemeMode must be used within ThemeModeProvider');
  }
  return context;
}
```

### `src/hooks/use-color-scheme.ts`

```tsx
import { useThemeMode } from './theme-mode';

export function useColorScheme() {
  return { resolvedScheme: useThemeMode().resolvedScheme };
}
```

### `src/app/_layout.tsx` — NavigationBarSync

```tsx
import { NavigationBar } from 'expo-navigation-bar';
import * as SystemUI from 'expo-system-ui';
import { ThemeModeProvider, useThemeMode } from '@/hooks/theme-mode';

function NavigationBarSync() {
  const { resolvedScheme } = useThemeMode();
  void SystemUI.setBackgroundColorAsync(resolvedScheme === 'dark' ? '#000000' : '#ffffff');
  return <NavigationBar style={resolvedScheme === 'dark' ? 'light' : 'dark'} />;
}
```

### `src/app/(tabs)/settings.tsx` — Toggle tema

```tsx
import { useThemeMode } from '@/hooks/theme-mode';
import { useColorScheme } from '@/hooks/use-color-scheme';
// ...
const { mode, setMode } = useThemeMode();
const resolvedScheme = useColorScheme();
const options = [
  { value: 'light', label: 'Light', icon: 'sunny' },
  { value: 'dark', label: 'Dark', icon: 'moon' },
  { value: 'auto', label: 'Auto', icon: 'refresh-outline' },
];
// Render segment toggle dengan onPress={() => setMode(option.value)}
```

## Verifikasi

- Jalankan `npx tsc --noEmit` — pastikan tidak ada error TS pada file tema.
- Jalankan `npx eslint` pada file tema — pastikan lolos.
- Mode `auto` harus berganti light/dark sesuai jam sistem (07:00–19:00 light).
- NavigationBar harus kontras: background gelap + ikon terang, atau background terang + ikon gelap.
- Pilihan tema harus persisten setelah app di-restart (via `AsyncStorage`).

## Referensi

- Expo SystemUI docs — https://docs.expo.dev/versions/latest/sdk/system-ui/
- Expo NavigationBar docs — https://docs.expo.dev/versions/latest/sdk/navigation-bar/
- AsyncStorage docs — https://docs.expo.dev/versions/latest/sdk/async-storage/
