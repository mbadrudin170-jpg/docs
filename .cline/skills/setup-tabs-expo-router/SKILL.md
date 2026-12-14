---
name: setup-tabs-expo-router
description: Gunakan saat perlu menyiapkan/mengkonfigurasi bottom tab navigation dengan Expo Router (React Native Expo), termasuk pilihan komponen, ikon tab, opsi valid/invalid, custom tab bar button, pengaturan efek sentuh/ripple tab Android (tanpa efek, ripple terbatas pada tab, atau ripple bulat borderless), serta menyeragamkan semua ikon komponen proyek ke Ionicons dari @expo/vector-icons.
---

# Skill Setup Tabs Expo Router

## Tujuan

Menstandarkan penyiapan bottom tab navigation di aplikasi React Native Expo menggunakan `Tabs` dari `expo-router`, dengan kompatibilitas TypeScript, tema, dan custom tab bar button.

## Pemicu penggunaan

- Membuat atau memperbaiki bottom tab layout di `src/app/(tabs)/_layout.tsx`
- Memilih opsi `screenOptions` yang valid untuk `BottomTabNavigationOptions` expo-router
- Menambah, menghilangkan, membatasi, atau membulatkan efek sentuhan (ripple) pada tab Android, termasuk mendiagnosis tombol tab kustom yang tidak memberi feedback visual saat disentuh
- Mengintegrasikan tema (light/dark/auto) ke warna tab bar
- Debugging error TS2322 pada `ref` prop saat menggunakan `TabTrigger` dengan `asChild` di web dan spread slot props ke `Pressable` atau komponen native lainnya
- Menyeragamkan kelompok ikon di semua komponen proyek ke Ionicons atau memeriksa sisa ikon `MaterialIcons`/`MaterialCommunityIcons`

## File yang relevan

- `src/app/(tabs)/_layout.tsx` — layout tab utama (`Tabs` dari `expo-router`)
- `shared_react_native/src/tema/use-theme.ts` — hook `useTheme` untuk token warna tab bar
- `docs/MEMORI.md` — konvensi setup tabs (disimpan di bagian Konvensi)

Catatan: `src/components/app-tabs.tsx` yang memakai `NativeTabs` adalah komponen legacy yang tidak diimpor layout aktif mana pun. Jangan menjadikannya acuan layout tab aktif dan jangan hidupkan kembali tanpa keputusan; layout aktif adalah `src/app/(tabs)/_layout.tsx`.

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
7. **Efek sentuhan (ripple) pada tab Android** adalah perilaku native bawaan `@react-navigation/bottom-tabs`, tidak dapat dimatikan via `screenOptions`. Pengaturan efek sentuh lanjutan dilakukan pada komponen tombol tab kustom, bukan pada `screenOptions`.
8. Untuk tombol tab kustom tanpa efek press, gunakan opsi `tabBarButton` yang mengembalikan `Pressable` (bukan `PlatformPressable` bawaan). Tipenya adalah tipe resmi `BottomTabBarButtonProps` dari `expo-router/tabs` — runtime pemanggil `tabBarButton` tidak pernah mengirim prop `focused`/`color`, jadi jangan mendeklarasikan tipe lokal dengan prop tersebut atau memakai `any`; destrukturkan hanya yang benar-benar dipakai (`onPress`, `children`).
9. **Pressable kustom tanpa `android_ripple` tidak memberi feedback visual** — sentuhan tetap menjalankan `onPress`, tetapi tidak akan muncul ripple maupun perubahan tampilan saat ditekan bila `android_ripple` tidak diisi dan `style` bukan fungsi `({ pressed }) => ...`. Ketiadaan efek ini bukan kegagalan navigasi; periksa konfigurasi `Pressable` pada `TabButton` terlebih dahulu.
10. **Tampilkan ripple Android dengan `android_ripple`** — tambahkan `android_ripple={{ color: warnaRipple }}` pada `Pressable`. Warna dapat diturunkan dari prop `color` pada renderer `tabBarButton` (tint tab aktif/nonaktif), misalnya nilai `color` (dengan fallback `#808080`) ditambah akhiran alpha `40` menjadi variabel `warnaRipple` seperti pada contoh implementasi di bawah. Pola penambahan akhiran alpha ini hanya aman bila nilai `color` berformat hex 6 digit dari konfigurasi tema proyek; periksa format warna aktual sebelum menggunakannya. Secara default (`borderless` tidak diisi), ripple terpotong pada batas persegi `Pressable` sehingga tampil memenuhi area tab.
11. **Ripple bulat dengan `borderless` dan `radius`** — gunakan `android_ripple={{ borderless: true, color: warnaRipple, radius: 24 }}`. `borderless: true` membuat ripple menyebar dari titik sentuh melewati batas `Pressable` sebagai lingkaran, sedangkan `radius` membatasi ukuran lingkaran di sekitar titik sentuh/ikon agar tidak melebar ke tab lain; sesuaikan nilai `radius` dengan ukuran tab dan ikon pada proyek. Field yang tersedia pada konfigurasi ripple adalah `color`, `borderless`, `radius`, `foreground`, dan `alpha`. `android_ripple` hanya berlaku di Android; untuk feedback visual di platform lain gunakan fungsi `style` `({ pressed }) => ...` secara terpisah bila diperlukan.
12. Warna tab bar diambil dari `useTheme()` submodule tema (`shared_react_native/src/tema/use-theme.ts`), yang sudah me-resolve mode `light`/`dark`/`auto` ke token `Colors`. Jangan membuat hook `useColorScheme` kustom lokal hanya untuk tab bar bila `useTheme` sudah tersedia, dan jangan mengimpor tema dari alias host yang tidak ada (mis. `@/constants/theme`).
13. `headerShown: false` untuk menyembunyikan header pada tab layout.
14. Saat menggunakan `TabTrigger` dengan `asChild` di web (`expo-router/ui`), slot props termasuk `ref` akan dilewatkan ke komponen anak. Jika komponen anak (mis. `TabButton`) spread `{...props}` ke `Pressable` atau komponen native lain, properti `ref` akan menyebabkan error TS2322 karena tipe `ref` slot (`Ref<CompositeComponent>`) tidak kompatibel dengan tipe `ref` `Pressable` (`Ref<ReactNativeElement>`). **Selalu ekstrak `ref` dari rest props sebelum spread ke komponen native**, mis.:

```tsx
export function TabButton({ children, isFocused, ref: _ref, ...props }: TabTriggerSlotProps) {
  return (
    <Pressable {...props} ...>
```

Ini berlaku bila proyek benar-benar memakai `Tabs`/`TabTrigger` dari `expo-router/ui` untuk web dengan `asChild`; periksa dari file aktual proyek sebelum menerapkan, jangan berasumsi file komponen web tersebut ada (di repo ini layout aktif tidak memakainya).

15. Saat menggunakan ikon dari `@expo/vector-icons` (mis. `Ionicons`) di `tabBarIcon`, prop `color` dari callback bisa bernilai `null` (TypeScript error TS2322), dan `colors.text` dari theme bisa bertipe `string | number` sementara ikon hanya menerima `string`. Gunakan `String(color ?? colors.text)` untuk mengonversi ke string tanpa type assertion `as string`, yang dilarang oleh ESLint rule `@typescript-eslint/consistent-type-assertions`.

16. **Posisi `<Toaster>` dari `sonner-native` — hanya bila proyek memakainya.** Bila ada, tempatkan `Toaster` sebagai anak terakhir di dalam `GestureHandlerRootView` (setelah tab bar) agar toast tidak tertutupi komponen lain di Android. `sonner-native` menggunakan `elevation: 9999` pada `Positioner`, tetapi urutan rendering tetap memengaruhi z-order di Android: komponen yang dirender lebih akhir berada di atas. Periksa dulu dari layout aktual apakah `Toaster` dan `GestureHandlerRootView` benar-benar dipakai; jangan menambahkan pola ini ke proyek yang tidak memakai `sonner-native`.

17. **Semua ikon proyek memakai Ionicons** — impor bernama `import { Ionicons } from '@expo/vector-icons';` seperti pada ikon tab (aturan 3), termasuk ikon di luar tab bar seperti tombol kembali, placeholder gambar, dan ikon pencarian. Jangan memakai `MaterialIcons` atau `MaterialCommunityIcons` dari paket yang sama, baik untuk ikon baru maupun sisa ikon lama.
18. **Verifikasi nama ikon pengganti ke Ionicons pada glyphmap versi terpasang** — ejaan nama bisa berbeda dari Material, jadi periksa `node_modules/@expo/vector-icons/build/vendor/react-native-vector-icons/glyphmaps/Ionicons.json` pada versi terpasang; jangan menebak nama dari ingatan. Contoh yang sudah terverifikasi pada versi terpasang proyek ini: `arrow-back` tetap `arrow-back`, `search` tetap `search`, sedangkan `music-note` (Material) menjadi `musical-note` (Ionicons bentuk tunggal; `musical-notes` adalah bentuk ganda).
19. **Mock tes mengikuti bentuk impor** — bila komponen memakai impor bernama Ionicons dan tes perlu mengejeknya, gunakan `jest.mock('@expo/vector-icons', () => ({ Ionicons: () => null }));`. Jangan mengejek subpath `@expo/vector-icons/MaterialIcons` untuk komponen yang sudah memakai Ionicons.
20. **Buram Android pada `expo-blur` wajib memakai `blurTarget`** — metode `dimezisBlurView` dan `dimezisBlurViewSdk31Plus` hanya benar-benar mengaburkan konten bila prop `blurTarget` berisi ref ke vektor buram `BlurTargetView` yang membungkus konten aplikasi; tanpa itu library sendiri memperingatkan di konsol dan jatuh ke metode semi-transparan biasa, sehingga bubble hanya terlihat sebagai kotak berwarna, bukan kaca buram. Pola terpasang yang terverifikasi: vektor buram membungkus konten navigator di root layout, objek ref-nya disimpan di store overlay, dan `BlurView` menerimanya lewat prop `blurTarget` dengan bentuk `RefObject` atas instance `View` sesuai deklarasi paket versi terpasang — bukan instance komponen langsung. Karena prop tersebut bertipe opsional tanpa `null`, nilai dari store yang bisa kosong wajib diturunkan lewat *ternary* terhadap boolean yang sudah ada (`punyaTarget ? target : undefined`), bukan diteruskan apa adanya. Tint warnanya adalah lapisan terpisah di atas buram: menaikkan alpha `backgroundColor` saja membuat panel lebih pekat tanpa pernah memberi kesan kaca, jadi urutannya adalah pasang target buram dulu, baru sesuaikan tint.
21. **Impor dari `expo-router` hanya lewat subpath resminya** — ekspor resmi paket tersedia lewat entri utama `expo-router` dan subpath yang terdaftar di `exports` paketnya (mis. `expo-router/tabs` untuk `Tabs`, tipe `BottomTabBarButtonProps`, `useBottomTabBarHeight`, dan `BottomTabBarHeightContext`). Jangan mengimpor dari jalur build internal paket (mis. melalui folder `build` di dalam paket): lint bertipe proyek menolaknya sebagai nilai error-typed (`no-unsafe-assignment`/`no-unsafe-call`), dan jalur internal dapat berubah antar versi tanpa jaminan kompatibilitas. Bila sebuah nama tidak ditemukan pada subpath resmi, periksa berkas deklarasi subpath terpasang (`build/layouts/Tabs.d.ts` beserta re-ekspornya) sebelum menyimpulkan nama itu tidak tersedia.
22. **Komponen di luar navigator tab membaca tinggi tab bar lewat konteks, bukan hook-nya** — hook resmi `useBottomTabBarHeight` melempar error bila dipanggil di luar konteks tab, jadi komponen yang dipasang di root layout (di luar navigator) tidak boleh memanggilnya. Pola yang benar ada dua tahap: (1) dari dalam `TabLayout`, panggil hook resmi itu dan teruskan hasilnya ke store lewat efek — nilai dihitung navigator dari `tabBarStyle` aktual plus inset, jadi tidak perlu ada angka tinggi eksplisit di konfigurasi; (2) komponen luar membaca `BottomTabBarHeightContext` langsung lewat `useContext`, yang dibuat dengan nilai awal `undefined` sehingga aman di luar tab dan menghasilkan `undefined` pada layar tanpa tab. Dasar jarak bawah komponen luar kemudian berurutan: nilai konteks saat ini, lalu tinggi tersimpan di store, lalu inset bawah — hasilnya komponen menempel tepat di atas tab bar pada layar bertab dan kembali menempel pada inset bawah pada layar tanpa tab seperti pemutar. Panggilan hook apa pun (termasuk inset) wajib berada di luar cabang kondisional; simpan hasilnya sebagai variabel bernama sebelum perhitungan dan sebelum log.

## Contoh implementasi (`src/app/(tabs)/_layout.tsx`)

```tsx
import { Ionicons } from '@expo/vector-icons';
import { Tabs } from 'expo-router';
import type { BottomTabBarButtonProps } from 'expo-router/tabs';
import { Pressable, StyleSheet } from 'react-native';

import { useTheme } from '../../../shared_react_native/src/tema/use-theme';

function TabButton({ onPress, children }: BottomTabBarButtonProps) {
  return (
    <Pressable onPress={onPress} style={styles.tabButton}>
      {children}
    </Pressable>
  );
}

export default function TabLayout() {
  const colors = useTheme();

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
        lazy: true,
      }}
    >
      <Tabs.Screen
        name="index"
        options={{
          title: 'Home',
          tabBarIcon: ({ focused, color, size }) => (
            <Ionicons
              name="home"
              size={size}
              color={focused ? '#1DB954' : colors.textSecondary}
            />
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

`TabButton` aktif di atas sengaja sederhana tanpa `android_ripple` dan tanpa cabang `focused` (runtime pemanggil tidak mengirim kedua prop itu), sehingga tidak memberi feedback ripple kustom. Pola `android_ripple` pada aturan 10–11 tetap tersedia bila feedback visual diinginkan, tetapi terapkan sebagai tambahan sadar — bukan bagian dari contoh dasar ini.

## Verifikasi

- Jalankan `npx tsc --noEmit` — pastikan tidak ada error TS2307/TS2322 pada `_layout.tsx`.
- Jalankan `npx eslint "src/app/(tabs)/_layout.tsx"` — pastikan lolos tanpa error.
- Opsi invalid akan ditangkap oleh TypeScript karena tidak ada dalam tipe `BottomTabNavigationOptions`.
- Bila proyek benar-benar memakai tab web `expo-router/ui` dengan `asChild`, jalankan `npx tsc --noEmit` dan ESLint pada file komponen web tersebut — pastikan tidak ada error TS2322 terkait `ref` prop (aturan 14). Jangan menjalankan pemeriksaan pada file yang tidak ada di proyek.
- Periksa efek sentuh secara visual di Android: tanpa `android_ripple` tab tidak memberi feedback visual, dengan `android_ripple` biasa ripple terpotong pada batas tab, dan dengan `borderless: true` beserta `radius` ripple tampil sebagai lingkaran di sekitar titik sentuh.
- Bila menyeragamkan ikon (aturan 17–19), pencarian `MaterialIcons|MaterialCommunityIcons` di `src/` dan `test/` harus nol hasil, nama setiap ikon pengganti harus ada pada glyphmap Ionicons terpasang, dan tes komponen yang ikonnya diganti harus lulus.

## Referensi

- Expo Router docs — https://docs.expo.dev/router/
- `@react-navigation/bottom-tabs` `BottomTabNavigationOptions` type — `node_modules/expo-router/build/react-navigation/bottom-tabs/types.d.ts`
- Tipe konfigurasi ripple `Pressable` pada React Native terpasang — `PressableAndroidRippleConfig` (`color`, `borderless`, `radius`, `foreground`, `alpha`) di `node_modules/react-native/Libraries/Components/Pressable/useAndroidRippleForView.js` dan komentar `@platform android` pada `android_ripple` di `node_modules/react-native/Libraries/Components/Pressable/Pressable.js`
- Glyphmap Ionicons versi terpasang untuk memeriksa nama ikon yang valid — `node_modules/@expo/vector-icons/build/vendor/react-native-vector-icons/glyphmaps/Ionicons.json`
