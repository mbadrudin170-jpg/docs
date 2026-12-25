---
name: setup-tabs-expo-router
description: Gunakan saat perlu menyiapkan/mengkonfigurasi bottom tab navigation dengan Expo Router (React Native Expo), termasuk pilihan Tabs atau NativeTabs dari file aktual proyek, pendaftaran layar otomatis Expo Router pada layout induk dan batas kapan deklarasi layar boleh dihilangkan, ikon tab (Ionicons untuk Tabs, ikon sistem sf/md/src untuk NativeTabs.Trigger.Icon), pengaturan ukuran label dan ikon pada NativeTabs termasuk jalur Android lanjutan tabBarItemIconSize, opsi valid/invalid, custom tab bar button, pengaturan efek sentuh/ripple tab Android (tanpa efek, ripple terbatas pada tab, atau ripple bulat borderless), garis pembatas, lengkungan sudut atas, dan tinggi bilah NativeTabs Android lewat tambalan native patch-package bila field appearance resmi tidak menyediakannya, serta menyeragamkan ikon komponen proyek ke Ionicons dari @expo/vector-icons pada layout Tabs.
---

# Skill Setup Tabs Expo Router

## Tujuan

Menstandarkan penyiapan bottom tab navigation di aplikasi React Native Expo berdasarkan navigator yang benar-benar dipakai file aktual proyek: `Tabs` dari `expo-router` untuk layout Tabs berbasis JavaScript, atau `NativeTabs` dari `expo-router/native-tabs` untuk layout tab native, dengan kompatibilitas TypeScript, tema, custom tab bar button, dan ikon tab yang sesuai platform.

## Pemicu penggunaan

- Membuat atau memperbaiki bottom tab layout di `src/app/(tabs)/_layout.tsx`
- Memilih opsi `screenOptions` yang valid untuk `BottomTabNavigationOptions` expo-router
- Menambah, menghilangkan, membatasi, atau membulatkan efek sentuhan (ripple) pada tab Android, termasuk mendiagnosis tombol tab kustom yang tidak memberi feedback visual saat disentuh
- Mengintegrasikan tema (light/dark/auto) ke warna tab bar
- Debugging error TS2322 pada `ref` prop saat menggunakan `TabTrigger` dengan `asChild` di web dan spread slot props ke `Pressable` atau komponen native lainnya
- Menyeragamkan kelompok ikon di semua komponen proyek ke Ionicons atau memeriksa sisa ikon `MaterialIcons`/`MaterialCommunityIcons`
- Memilih atau mengganti ikon pada `NativeTabs.Trigger.Icon`, termasuk mengganti ikon PNG template (`src`) menjadi ikon sistem `sf` untuk iOS dan `md` untuk Android
- Mengatur ukuran label atau ikon pada `NativeTabs`, termasuk ikon Android yang hanya dapat diperbesar lewat jalur lanjutan `unstable_nativeProps` (aturan 28)
- Mengatur garis pembatas, lengkungan sudut atas, atau tinggi bilah tab pada `NativeTabs` Android yang tidak tersedia sebagai field appearance resmi, termasuk bila harus lewat tambalan native `patch-package` (aturan 29)
- Memutuskan apakah deklarasi layar pada layout induk Expo Router perlu ditulis satu per satu atau cukup `screenOptions` karena layar terdaftar otomatis dari berkas route

## File yang relevan

- `src/app/(tabs)/_layout.tsx` — layout tab utama (`Tabs` dari `expo-router`)
- `src/app/_layout.tsx` — layout induk bila memakai `Stack`; deklarasi layarnya hanya untuk kustomisasi per layar menurut aturan 27
- `shared_react_native/src/tema/use-theme.ts` — hook `useTheme` untuk token warna tab bar
- `docs/MEMORI.md` — konvensi setup tabs (disimpan di bagian Konvensi)

Catatan: jangan berasumsi navigator dari catatan lama; periksa file aktual. Pada layout lama berbasis `src/app/(tabs)/_layout.tsx`, `src/components/app-tabs.tsx` yang memakai `NativeTabs` pernah menjadi komponen legacy yang tidak diimpor layout aktif. Pada checkout template Expo SDK 58 lain, file yang sama justru aktif dipakai `src/app/_layout.tsx` dan folder `(tabs)` tidak ada. Jadikan pemakai aktual pada file layout sebagai acuan, dan jangan menghidupkan, mematikan, atau mengganti navigator hanya berdasarkan catatan ini tanpa keputusan pengguna.

- `src/components/app-tabs.tsx` — layout `NativeTabs` template bila benar-benar diimpor layout aktif
- `node_modules/expo-router/build/native-tabs/common/elements.d.ts` — tipe `NativeTabsTriggerIconProps` dan kombinasi ikon yang valid pada versi terpasang
- `patches/` — berkas tambalan `patch-package` atas dependency terpasang (aturan 29), diterapkan otomatis lewat script `postinstall` pada setiap `npm ci`

## Aturan wajib

1. **Navigator mengikuti file aktual proyek.** Bila layout aktif memakai `Tabs` dari `expo-router`, gunakan `Tabs` dan `Tabs.Screen`. Bila layout aktif memang memakai `NativeTabs` dari `expo-router/native-tabs` (submodule resmi Expo Router pada SDK 58), jangan memigrasi hanya untuk mengganti ikon; ikuti aturan 23 sampai 26 untuk `NativeTabs.Trigger.Icon`. Jangan memakai `NativeTabs` dari paket `react-navigation` yang terpisah.
2. **Pada layout `Tabs`, `NativeTabs.Trigger` tidak dipakai** — deklarasikan tab dengan `Tabs.Screen`. Sebaliknya, pada layout `NativeTabs` deklarasikan tab dengan `NativeTabs.Trigger` sesuai file aktual.
3. **Ikon tab pada layout `Tabs` berasal dari `@expo/vector-icons` langsung**, bukan dari expo-router (karena `VectorIcon` expo-router tidak merender ikon di komponen biasa). Pada layout `NativeTabs`, ikon tab berasal dari props `NativeTabs.Trigger.Icon` (aturan 23), bukan komponen ikon biasa.
4. Styling tab bar dipindahkan ke `screenOptions` (`tabBarStyle`, `tabBarLabelStyle`, `tabBarActiveTintColor`, `tabBarInactiveTintColor`), bukan sebagai props langsung pada komponen `Tabs`.
5. Pada layout `Tabs`, ikon tab dideklarasi via `tabBarIcon` di `options` masing-masing `Tabs.Screen`. Pada layout `NativeTabs`, ikon tab dideklarasi sebagai anak `NativeTabs.Trigger.Icon` pada trigger yang bersangkutan.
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
20. **Buram Android pada `expo-blur` wajib memakai `blurTarget`** — metode `dimezisBlurView` dan `dimezisBlurViewSdk31Plus` hanya benar-benar mengaburkan konten bila prop `blurTarget` berisi ref ke vektor buram `BlurTargetView` yang membungkus konten aplikasi; tanpa itu library sendiri memperingatkan di konsol dan jatuh ke metode semi-transparan biasa, sehingga bubble hanya terlihat sebagai kotak berwarna, bukan kaca buram. Pola terpasang yang terverifikasi: vektor buram membungkus konten navigator di root layout, objek ref-nya disimpan di store overlay, dan `BlurView` menerimanya lewat prop `blurTarget` dengan bentuk `RefObject` atas instance `View` sesuai deklarasi paket versi terpasang — bukan instance komponen langsung. Karena prop tersebut bertipe opsional tanpa `null`, nilai dari store yang bisa kosong wajib diturunkan lewat _ternary_ terhadap boolean yang sudah ada (`punyaTarget ? target : undefined`), bukan diteruskan apa adanya. Tint warnanya adalah lapisan terpisah di atas buram: menaikkan alpha `backgroundColor` saja membuat panel lebih pekat tanpa pernah memberi kesan kaca, jadi urutannya adalah pasang target buram dulu, baru sesuaikan tint.
21. **Impor dari `expo-router` hanya lewat subpath resminya** — ekspor resmi paket tersedia lewat entri utama `expo-router` dan subpath yang terdaftar di `exports` paketnya (mis. `expo-router/tabs` untuk `Tabs`, tipe `BottomTabBarButtonProps`, `useBottomTabBarHeight`, dan `BottomTabBarHeightContext`). Jangan mengimpor dari jalur build internal paket (mis. melalui folder `build` di dalam paket): lint bertipe proyek menolaknya sebagai nilai error-typed (`no-unsafe-assignment`/`no-unsafe-call`), dan jalur internal dapat berubah antar versi tanpa jaminan kompatibilitas. Bila sebuah nama tidak ditemukan pada subpath resmi, periksa berkas deklarasi subpath terpasang (`build/layouts/Tabs.d.ts` beserta re-ekspornya) sebelum menyimpulkan nama itu tidak tersedia.
22. **Komponen di luar navigator tab membaca tinggi tab bar lewat konteks, bukan hook-nya** — hook resmi `useBottomTabBarHeight` melempar error bila dipanggil di luar konteks tab, jadi komponen yang dipasang di root layout (di luar navigator) tidak boleh memanggilnya. Pola yang benar ada dua tahap: (1) dari dalam `TabLayout`, panggil hook resmi itu dan teruskan hasilnya ke store lewat efek — nilai dihitung navigator dari `tabBarStyle` aktual plus inset, jadi tidak perlu ada angka tinggi eksplisit di konfigurasi; (2) komponen luar membaca `BottomTabBarHeightContext` langsung lewat `useContext`, yang dibuat dengan nilai awal `undefined` sehingga aman di luar tab dan menghasilkan `undefined` pada layar tanpa tab. Dasar jarak bawah komponen luar kemudian berurutan: nilai konteks saat ini, lalu tinggi tersimpan di store, lalu inset bawah — hasilnya komponen menempel tepat di atas tab bar pada layar bertab dan kembali menempel pada inset bawah pada layar tanpa tab seperti pemutar. Panggilan hook apa pun (termasuk inset) wajib berada di luar cabang kondisional; simpan hasilnya sebagai variabel bernama sebelum perhitungan dan sebelum log.

23. **Ikon sistem pada `NativeTabs.Trigger.Icon` memakai `sf` untuk iOS dan `md` untuk Android.** Kombinasi yang diterima tipe terpasang antara lain `sf` dengan `md`, `sf` dengan `src`, `xcasset` dengan `md` atau `drawable`, `drawable` dengan `src`, dan `src` saja. Prioritasnya: iOS memakai `sf`, lalu `xcasset`, lalu `src`; Android memakai `drawable`, lalu `md`, lalu `src`. Contoh yang terverifikasi pada SDK 58: Home memakai `sf` object `{ default: 'house', selected: 'house.fill' }` dan `md` object `{ default: 'home', selected: 'home_filled' }`; Explore memakai `sf` object `{ default: 'safari', selected: 'safari.fill' }` dan `md` string `'explore'`. Pertahankan `renderingMode` bernilai `'template'` bila ikon lama digambar memakai warna ikon tab, karena mode template menggambar ikon dengan warna ikon tab sedangkan mode `'original'` mempertahankan warna asli ikon.
24. **Verifikasi nama simbol `sf` dan `md` pada tipe versi terpasang, jangan menebak.** Nama `sf` bertipe `SFSymbol` dari paket `sf-symbols-typescript` dan nama `md` bertipe `AndroidSymbol` dari `expo-symbols`, yang nilainya adalah kunci dari `symbols.json` paket tersebut pada folder build Android. Bentuk object `{ default, selected }` memakai ikon berbeda untuk keadaan tidak terpilih dan terpilih, dengan `selected` wajib; bentuk string tunggal boleh dipakai bila tidak ada varian terpilih, misalnya `md` bernilai `'explore'`. Jalankan pemeriksaan tipe untuk memastikan nama yang dipilih benar-benar ada, karena nama yang tidak ada ditolak compiler.
25. **Mengganti ikon PNG `src` menjadi ikon sistem.** Sebelum dan sesudah perubahan, cari seluruh referensi berkas PNG lama di folder `src` dan `assets` yang relevan. Berkas PNG yang sudah tidak direferensikan boleh dibiarkan sebagai aset tidak terpakai atau dihapus sebagai pekerjaan terpisah dengan izin pengguna; jangan menghapusnya dalam perubahan ikon tanpa memeriksa pemakai lain, termasuk file web dan konfigurasi splash atau ikon aplikasi.
26. **`NativeTabs.Trigger.VectorIcon` hanya sebagai jalan keluar.** Dokumentasi resmi menyarankan prop `sf` dan `md` pada `Icon` terlebih dahulu daripada komponen `VectorIcon`, dan hanya memakai `VectorIcon` bila perlu memuat ikon dari family vector tertentu. Sebelum mengimpor family dari `@expo/vector-icons`, pastikan paket itu benar-benar terpasang pada `package.json` dan folder `node_modules` proyek; bila tidak terpasang, jangan menambahkan impor yang akan gagal dibundel, laporkan kebutuhan dependensinya dan ikuti skill pengelolaan-dependensi.
27. **Layar layout induk terdaftar otomatis dari berkas route; deklarasi layar hanya untuk kustomisasi.** Pada Expo Router versi terpasang, anak navigator layout yang bukan komponen `Screen` diabaikan runtime, dengan peringatan dev berbunyi "Layout children must be of type Screen, all other children are ignored". Karena itu jangan me-render komponen layout anak secara manual di dalam navigator induk sebagai cara mendaftarkan layarnya — misalnya mengimpor lalu merender komponen default dari `(tabs)/_layout` sebagai anak `<Stack>` pada root layout tidak mendaftarkan grup `(tabs)`. Grup route dan layout anaknya dipasang otomatis oleh Expo Router untuk segmennya. Deklarasikan `Stack.Screen` atau `Tabs.Screen` hanya bila layar itu perlu opsi khusus, urutan tertentu, listener, atau id khusus; deklarasi yang hanya berisi `name` tanpa opsi dan tanpa maksud mengurutkan bersifat redundan dan boleh dihilangkan. Untuk opsi global cukup satu `screenOptions` pada navigator, misalnya `<Stack screenOptions={{ headerShown: false }} />` tanpa anak, dan layar yang tidak dideklarasikan tetap ditambahkan dari filesystem route node. Contoh terpasang sebagai kasus yang harus diperbaiki bila ditemui, bukan pola yang ditiru: impor dan render manual `TabLayout` pada `src/app/_layout.tsx:16` dan `src/app/_layout.tsx:56` di dalam `<Stack>` pada `src/app/_layout.tsx:55`; dalam pola itu impor dan render manualnya dihapus dan navigatornya disisakan dengan `screenOptions` yang sama.
28. **Ukuran label dan ikon pada `NativeTabs`.** Label diperbesar lewat `fontSize` pada `labelStyle` bentuk `{ default, selected }` di `NativeTabs` atau `selectedStyle` per label, karena `NativeTabsLabelStyle` hanya memilih `fontFamily`, `fontSize`, `fontStyle`, `fontWeight`, dan `color` dari `TextStyle` pada `node_modules/expo-router/build/native-tabs/types.d.ts` versi terpasang; pada Android nilai itu diteruskan Expo Router menjadi ukuran label kecil dan besar (`tabBarItemTitleSmallLabelFontSize` dan `tabBarItemTitleLargeLabelFontSize`) pada `node_modules/expo-router/build/native-tabs/appearance.android.js`. Ikon resmi tidak mempunyai pengaturan ukuran: `NativeTabsTriggerIconProps` hanya berisi sumber ikon, `selectedColor`, dan `renderingMode`, dan `VectorIcon` pada `NativeTabs` menggambar ikon pada ukuran tetap 24 pada `node_modules/expo-router/build/native-tabs/utils/icon.js`, jadi berkas gambar atau vektor yang sumbernya lebih besar tidak memperbesar tampilan. Di Android ukuran ikon hanya dapat diubah lewat jalur lanjutan `unstable_nativeProps` pada `NativeTabs.Trigger` dengan `android.standardAppearance.tabBarItemIconSize` dalam dp pada `node_modules/react-native-screens/src/components/tabs/screen/TabsScreen.android.types.ts` versi terpasang; Expo Router meneruskan nilai itu per tab dan menggabungkannya dengan penyebaran sesudah appearance hasil hitungannya pada `node_modules/expo-router/build/native-tabs/NativeTabsView.android.js`, sehingga `standardAppearance` dari pengguna menimpa penuh appearance tersebut, bukan tergabung per kunci. Karena penimpaan penuh itu, `standardAppearance` dari pengguna wajib mengulang seluruh isi appearance yang setara dengan pengaturan resmi saat ini (warna latar, warna indikator beserta keadaan aktifnya, warna ikon dan label untuk keadaan `normal` dan `selected`, serta ukuran huruf label kecil dan besar); kalau tidak, bagian yang tidak diulang kembali ke bawaan. Bidang yang pada pengaturan resmi memang kosong, misalnya ripple, jenis dan ketebalan huruf, serta warna badge, dibiarkan kosong dan tidak diisi nilai baru. Ukuran ikon efektif di Android hanya satu untuk semua item (nilai per tab terbesar yang berlaku, diterapkan pada `node_modules/react-native-screens/android/src/main/java/com/swmansion/rnscreens/gamma/tabs/appearance/TabsAppearanceApplicator.kt`), jadi satu objek appearance bersama yang sama dipasang pada semua trigger. Jalur ini khusus Android dan bersifat tidak stabil menurut dokumentasi tipe `unstable_nativeProps` sendiri pada `node_modules/expo-router/build/native-tabs/types.d.ts` (dapat berubah atau hilang pada versi kecil berikutnya), tidak ditemukan padanannya pada tipe iOS `react-native-screens` versi terpasang, dan `prominent` bukan pengatur ukuran melainkan penonjolan satu tab khusus iOS 27 ke atas. Contoh terpasang yang terverifikasi pada SDK 58: satu objek appearance bersama berisi `tabBarItemIconSize: 28` beserta ulangan lengkapnya dipasang pada ketiga trigger lewat pola `unstable_nativeProps={{ android: { standardAppearance: penampilanAndroid } }}`, dengan `npx tsc --noEmit` dan ESLint lolos; ukuran tampil di perangkat tetap wajib diperiksa setelah build manual pengguna karena pemeriksaan statis tidak membuktikannya.
29. **Garis pembatas, lengkungan sudut atas, dan tinggi bilah `NativeTabs` Android di luar field appearance resmi wajib lewat tambalan native `patch-package`, bukan dicoba lewat props JavaScript.** Model appearance `TabsAppearanceModel` pada `react-native-screens` versi terpasang hanya berisi field warna latar, warna serta ukuran ikon, warna label, indikator, dan badge; tidak ada field garis pemisah, tepi, elevasi, radius sudut, atau tinggi bilah, jadi kelimanya tidak dapat dibuat dari JavaScript maupun jalur lanjutan aturan 28. Mekanisme `patch-package` yang terverifikasi pada proyek ini: pasang paket tersebut sebagai devDependency lewat terminal, tambahkan script `postinstall` berisi `patch-package` pada `package.json`, dan simpan hasil tambalan sebagai berkas `patches/<nama-paket>+<versi-terpasang>.patch` yang ikut ter-commit; setiap `npm ci`, baik lokal maupun di GitHub Actions, memasang ulang dependency bersih dari lockfile lalu menerapkan tambalan lewat script `postinstall` tersebut, sehingga perubahan pada kode library di `node_modules` menjadi permanen hanya di proyek ini tanpa mengubah paket aslinya di registry. Nama berkas patch terikat versi persis, jadi setiap dependency yang ditambal diperbarui, tambalannya wajib ditinjau atau dibuat ulang, dan kegagalan `postinstall` sesudah pembaruan adalah tanda tambalan sudah tidak cocok, bukan untuk diabaikan atau dilewati. Pembuatan berkas patch dilakukan dengan mengubah salinan terpasang di `node_modules` lalu menjalankan `npx patch-package <nama-paket>`; generator versi terpasang gagal pada npm 12 lokal dengan status 1 dan output kosong, tetapi berhasil dijalankan lewat npm 10, sedangkan penerapan patch saat `npm ci` di CI yang memakai Node 22 dengan npm 10 berjalan normal, jadi kegagalan pembuatan patch di lingkungan lokal tidak berarti jalur penerapannya rusak di CI. Siklus wajib sebelum tambalan dinyatakan selesai: kembalikan berkas `node_modules` yang ditambal ke keadaan asli, pastikan `git apply --check` pada berkas patch lolos, terapkan dengan `npx patch-package`, dan periksa isi tambalan hanya memuat perubahan yang dimaksud; folder `patches/` juga wajib terdaftar pada filter pemicu workflow build yang memakai patch tersebut dengan pola `patches/**`, agar push yang hanya mengubah tambalan tetap memicu build. Contoh terpasang yang terverifikasi pada SDK 58 dengan `react-native-screens` 4.31.0: garis pembatas 0,5dp beralpha 60% digambar mengikuti tepi atas termasuk lengkungannya pada `CustomBottomNavigationView`, sudut atas bilah dilengkungkan 16dp pada `MaterialShapeDrawable` bawaannya, dan pemasangan warna latar pada `TabsAppearanceApplicator` dialihkan ke metode pada bilah kustom karena panggilan `setBackgroundColor` bawaan menimpa latar bentuk menjadi kotak polos setiap appearance diterapkan; jalur gambar garis digeser masuk setengah tebal garis agar ketebalan penuhnya berada di dalam bilah. Tinggi bilah tidak dapat diturunkan dari JavaScript karena gaya Material3 menetapkan tinggi minimum 80dp lewat token `m3_bottom_nav_min_height` dan pengukuran `BottomNavigationView` mengambil nilai terbesar antara tinggi isi dan tinggi minimum tersebut; menurunkannya hanya dapat dilakukan lewat tambalan native yang menurunkan tinggi minimum sekaligus mengurangi padding atas bawah item, dan nilai yang terlalu rendah berisiko memotong ikon serta label yang sudah diperbesar menurut aturan 28, pola penurunan tinggi ini belum diterapkan dan belum terverifikasi tampil di perangkat. Tampilan garis, lengkungan, dan tinggi hasil tambalan wajib diperiksa di perangkat setelah build manual pengguna melalui GitHub Actions; patch yang bersih dan pemeriksaan statis tidak membuktikannya. Rincian kunci cache Gradle dan pemicu workflow untuk script `postinstall` yang mengubah `node_modules` mengikuti skill penyiapan-workflow-android, pemasangan paketnya mengikuti skill pengelolaan-dependensi, dan penilaian paket barunya mengikuti skill pencari-paket.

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

Contoh ikon sistem pada layout `NativeTabs` yang aktual memakai `sf` dan `md`, tanpa berkas PNG dan tanpa dependensi `@expo/vector-icons`:

```tsx
import { NativeTabs } from 'expo-router/native-tabs';

export default function AppTabs() {
  return (
    <NativeTabs>
      <NativeTabs.Trigger name="index">
        <NativeTabs.Trigger.Label>Home</NativeTabs.Trigger.Label>
        <NativeTabs.Trigger.Icon
          sf={{ default: 'house', selected: 'house.fill' }}
          md={{ default: 'home', selected: 'home_filled' }}
          renderingMode="template"
        />
      </NativeTabs.Trigger>

      <NativeTabs.Trigger name="explore">
        <NativeTabs.Trigger.Label>Explore</NativeTabs.Trigger.Label>
        <NativeTabs.Trigger.Icon
          sf={{ default: 'safari', selected: 'safari.fill' }}
          md="explore"
          renderingMode="template"
        />
      </NativeTabs.Trigger>
    </NativeTabs>
  );
}
```

Contoh di atas hanya berlaku bila layout aktif proyek memang memakai `NativeTabs`. Bila layout aktif memakai `Tabs`, pakai contoh `Tabs` sebelumnya dan jangan mencampur kedua pola ikon dalam satu layout.

## Verifikasi

- Jalankan `npx tsc --noEmit` — pastikan tidak ada error TS2307/TS2322 pada `_layout.tsx`.
- Jalankan `npx eslint "src/app/(tabs)/_layout.tsx"` — pastikan lolos tanpa error.
- Opsi invalid akan ditangkap oleh TypeScript karena tidak ada dalam tipe `BottomTabNavigationOptions`.
- Pastikan navigator layout tidak memuat anak bukan `Screen` (aturan 27); render manual komponen layout anak di dalam navigator induk diabaikan runtime dan memicu peringatan dev.
- Bila proyek benar-benar memakai tab web `expo-router/ui` dengan `asChild`, jalankan `npx tsc --noEmit` dan ESLint pada file komponen web tersebut — pastikan tidak ada error TS2322 terkait `ref` prop (aturan 14). Jangan menjalankan pemeriksaan pada file yang tidak ada di proyek.
- Periksa efek sentuh secara visual di Android: tanpa `android_ripple` tab tidak memberi feedback visual, dengan `android_ripple` biasa ripple terpotong pada batas tab, dan dengan `borderless: true` beserta `radius` ripple tampil sebagai lingkaran di sekitar titik sentuh.
- Bila menyeragamkan ikon (aturan 17–19), pencarian `MaterialIcons|MaterialCommunityIcons` di `src/` dan `test/` harus nol hasil, nama setiap ikon pengganti harus ada pada glyphmap Ionicons terpasang, dan tes komponen yang ikonnya diganti harus lulus.
- Bila memakai `NativeTabs.Trigger.Icon` dengan `sf` dan `md`, pastikan `npx tsc --noEmit` tidak melaporkan error tipe pada file trigger; nama `sf` dan `md` yang tidak ada pada tipe `SFSymbol` dan `AndroidSymbol` versi terpasang akan ditolak compiler. Bila `src` PNG diganti penuh menjadi ikon sistem, pencarian referensi nama berkas PNG lama di `src/` harus nol hasil.
- Bila ukuran label atau ikon `NativeTabs` diubah (aturan 28), pastikan `npx tsc --noEmit` menerima `fontSize` pada `labelStyle` dan bentuk `unstable_nativeProps`, dan seluruh `standardAppearance` pengguna setara dengan appearance resmi saat ini (warna latar, warna indikator, warna ikon dan label per keadaan, serta ukuran huruf label kecil dan besar); ukuran tampil ikon dan label wajib diperiksa di perangkat setelah build manual pengguna, dan tidak boleh diklaim terverifikasi hanya dari pemeriksaan statis.
- Bila garis pembatas, lengkungan sudut atas, atau tinggi bilah `NativeTabs` Android diubah lewat tambalan `patch-package` (aturan 29), pastikan berkas patch hanya memuat perubahan yang dimaksud, `git apply --check` lolos dari keadaan asli, folder `patches/` terdaftar pada filter pemicu workflow build yang relevan, dan tampilan hasil tambalan diperiksa di perangkat setelah build manual pengguna; jangan mengklaim garis, lengkungan, atau tinggi baru sudah terverifikasi hanya dari patch yang bersih.

## Referensi

- Expo Router docs — https://docs.expo.dev/router/
- `@react-navigation/bottom-tabs` `BottomTabNavigationOptions` type — `node_modules/expo-router/build/react-navigation/bottom-tabs/types.d.ts`
- Tipe konfigurasi ripple `Pressable` pada React Native terpasang — `PressableAndroidRippleConfig` (`color`, `borderless`, `radius`, `foreground`, `alpha`) di `node_modules/react-native/Libraries/Components/Pressable/useAndroidRippleForView.js` dan komentar `@platform android` pada `android_ripple` di `node_modules/react-native/Libraries/Components/Pressable/Pressable.js`
- Glyphmap Ionicons versi terpasang untuk memeriksa nama ikon yang valid — `node_modules/@expo/vector-icons/build/vendor/react-native-vector-icons/glyphmaps/Ionicons.json`
- Dokumentasi resmi Native tabs Expo Router SDK 58 — https://docs.expo.dev/versions/v58.0.0/sdk/router/native-tabs.md
- Tipe ikon `NativeTabs.Trigger.Icon` versi terpasang — `node_modules/expo-router/build/native-tabs/common/elements.d.ts`, dengan prioritas iOS `sf` di atas `xcasset` dan `src`, serta Android `drawable` di atas `md` dan `src`
- Tipe ukuran ikon Android `tabBarItemIconSize` pada `TabsScreenAppearanceAndroid` versi terpasang — `node_modules/react-native-screens/src/components/tabs/screen/TabsScreen.android.types.ts`, diterapkan native pada `node_modules/react-native-screens/android/src/main/java/com/swmansion/rnscreens/gamma/tabs/appearance/TabsAppearanceApplicator.kt`
- Konversi appearance Android Expo Router dari `labelStyle` dan warna resmi menjadi ukuran huruf label kecil dan besar serta warna per keadaan — `node_modules/expo-router/build/native-tabs/appearance.android.js`
- Mekanisme tambalan kode dependency terpasang — paket `patch-package` pada npm https://www.npmjs.com/package/patch-package dan Socket.dev https://socket.dev/npm/package/patch-package; periksa lisensi, umur rilis, serta status alert versi terpasang sebelum mengadopsi paket baru mengikuti skill pencari-paket
- Sintaks dan filter pemicu workflow GitHub Actions, termasuk pola `paths` — https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax
- Tinggi minimum bilah navigasi Material3 — token `m3_bottom_nav_min_height` pada paket `com.google.android.material:material` versi terpasang, yang versinya dipatok di `node_modules/react-native-screens/android/build.gradle`
