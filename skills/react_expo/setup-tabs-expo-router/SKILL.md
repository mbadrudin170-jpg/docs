---
name: setup-tabs-expo-router
description: Gunakan saat perlu menyiapkan/mengkonfigurasi bottom tab navigation dengan Expo Router (React Native Expo), termasuk pilihan komponen, ikon, opsi valid/invalid, dan custom tab bar button tanpa efek press.
---

# Skill Setup Tabs Expo Router

## Tujuan

Menstandarkan penyiapan bottom tab navigation di aplikasi React Native Expo menggunakan `Tabs` dari `expo-router`, dengan kompatibilitas TypeScript, tema, dan custom tab bar button.

## Pemicu penggunaan

- Membuat atau memperbaiki bottom tab layout di `src/app/(tabs)/_layout.tsx`
- Memilih opsi `screenOptions` yang valid untuk `BottomTabNavigationOptions` expo-router
- Menghilangkan atau mengubah efek sentuhan (ripple) pada tab Android
- Mengintegrasikan tema (light/dark/auto) ke warna tab bar

## File yang relevan

- `src/app/(tabs)/_layout.tsx` — layout tab utama
- `src/hooks/use-color-scheme.ts` — custom hook resolved scheme
- `src/hooks/theme-mode.tsx` — ThemeModeProvider (light/dark/auto)
- `docs/MEMORI.md` — konvensi setup tabs (disimpan di bagian Konvensi)

## Aturan wajib

1. **Gunakan `Tabs` dari `expo-router`**, bukan `NativeTabs` dari `react-navigation` atau `expo-router/native-tabs`.
2. **`NativeTabs` dan `NativeTabs.Trigger` tidak valid** — ganti dengan `Tabs` dan `Tabs.Screen`.
3. **Ikon tab dari `@expo/vector-icons` langsung**, bukan dari expo-router (karena `VectorIcon` expo-router tidak merender ikon di komponen biasa).
4. Styling tab bar dipindahkan ke `screenOptions` (`tabBarStyle`, `tabBarLabelStyle`, `tabBarActiveTintColor`, `tabBarInactiveTintColor`), bukan sebagai props langsung pada komponen `Tabs`.
5. Ikon tab dideklarasi via `tabBarIcon` di `options` masing-masing `Tabs.Screen`.
6. Opsi berikut **TIDAK VALID** di `BottomTabNavigationOptions` expo-router — jangan pakai:
   - `tabBarPressOpacity`
   - `tabBarPressColor`
   - `tabBarPressedColor`
   - `tabBarPressColorAndroid`
   - `unloadOnBlur`
7. **Efek sentuhan (ripple) pada tab Android** adalah perilaku native bawaan `@react-navigation/bottom-tabs`, tidak dapat dimatikan via `screenOptions`.
8. Untuk tombol tab kustom tanpa efek press, gunakan opsi `tabBarButton` yang mengembalikan `Pressable` (bukan `PlatformPressable` bawaan).
9. Warna tab bar diambil dari `Colors[scheme === 'dark' ? 'dark' : 'light']` via custom `useColorScheme` dari `@/hooks/use-color-scheme`.
10. `headerShown: false` untuk menyembunyikan header pada tab layout.

## Contoh implementasi (`src/app/(tabs)/_layout.tsx`)

```tsx
import { Colors } from '@/constants/theme';
import { useColorScheme } from '@/hooks/use-color-scheme';
import { Platform, Pressable, StyleSheet } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { Tabs } from 'expo-router';

type TabButtonProps = {
  focused?: boolean;
  color?: string;
  onPress?: (e: any) => void;
  children: React.ReactNode;
  style?: any;
  [key: string]: any;
};

function TabButton({ focused, color, onPress, children, style }: TabButtonProps) {
  return (
    <Pressable
      onPress={onPress}
      style={[
        styles.tabButton,
        focused && { backgroundColor: Platform.OS === 'android' ? 'transparent' : undefined },
      ]}
    >
      {children}
    </Pressable>
  );
}

export default function TabLayout() {
  const scheme = useColorScheme();
  const colors = Colors[scheme === 'dark' ? 'dark' : 'light'];

  return (
    <Tabs
      screenOptions={{
        tabBarActiveTintColor: '#1DB954',
        tabBarInactiveTintColor: colors.textSecondary,
        tabBarButton: TabButton,
        tabBarStyle: {
          backgroundColor: colors.background,
          borderTopColor: colors.backgroundElement,
          borderTopWidth: 1,
          elevation: 0,
          shadowOpacity: 0,
        },
        headerShown: false,
      }}
    >
      <Tabs.Screen
        name="index"
        options={{
          title: 'Home',
          tabBarIcon: ({ focused, color, size }) => (
            <Ionicons name="home" size={size} color={focused ? '#1DB954' : colors.textSecondary} />
          ),
        }}
      />
      {/* ... screen lainnya */}
    </Tabs>
  );
}

const styles = StyleSheet.create({
  tabButton: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    paddingVertical: 10,
  },
});
```

## Verifikasi

- Jalankan `npx tsc --noEmit` — pastikan tidak ada error TS2307/TS2322 pada `_layout.tsx`.
- Jalankan `npx eslint "src/app/(tabs)/_layout.tsx"` — pastikan lolos tanpa error.
- Opsi invalid akan ditangkap oleh TypeScript karena tidak ada dalam tipe `BottomTabNavigationOptions`.

## Referensi

- Expo Router docs — https://docs.expo.dev/router/
- `@react-navigation/bottom-tabs` `BottomTabNavigationOptions` type — `node_modules/expo-router/build/react-navigation/bottom-tabs/types.d.ts`
