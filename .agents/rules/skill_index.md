# Indeks Skill Proyek

Aturan ini wajib dibaca bersama `.agents/rules/kustom.md` dan `docs/MEMORI.md`.

## Tujuan

Menjadi indeks skill yang tersedia agar sebelum bekerja, skill yang relevan dikenali dan dimuat. Jangan mengerjakan tugas yang sudah dicakup skill tanpa memuat skill tersebut terlebih dahulu.

## Aturan wajib

1. Sebelum bekerja, periksa daftar skill yang tersedia (`.agents/skills/*/SKILL.md`).
2. Jika tugas menyentuh topik yang dicakup skill, muat skill tersebut dengan tool `skill` sebelum bertindak.
3. Jangan menyalin isi skill ke aturan atau kode; rujuk dan muat skill.
4. Jika skill tidak ada untuk topik yang dibutuhkan, pertimbangkan membuat skill baru (lihat pola skill yang ada).
5. Setelah memuat skill, ikuti aturannya secara ketat; aturan skill mengalahkan asumsi umum.
6. Perbarui indeks ini setiap ada skill baru atau perubahan pemicu skill.

## Skill yang tersedia

### musik-lokal

- Path: `.agents/skills/musik-lokal/SKILL.md`
- Pemicu: menampilkan, memutar, atau mengelola musik lokal dari perangkat di aplikasi Flutter, termasuk query lagu, izin akses media/storage, pemetaan ke MusikModel, dan pemutaran dengan just_audio.
- Tindakan: ikuti pola lokasi, dependensi, query lagu, dan pemutaran yang terstandar.
- Rujukan: `lib/model/musik_model.dart`, `lib/state/musik_state.dart`, `lib/notifier/musik_notifier.dart`.

### memori-proyek

- Path: `.agents/skills/global/memori-proyek/SKILL.md`
- Pemicu: menemukan info berguna yang perlu dipertahankan antar sesi (keputusan, konvensi, batasan, root cause bug, konfigurasi, referensi).
- Tindakan: perbarui `docs/MEMORI.md` secara aman, ringkas, dan tanpa duplikasi.
- Rujukan: `docs/MEMORI.md` (dimuat otomatis via instructions).

### penyiapan-workflow-android

- Path: `.agents/skills/global/penyiapan-workflow-android/SKILL.md`
- Pemicu: membuat/memperbaiki/menganalisis GitHub Actions dan build APK Android (Flutter atau React Native Expo), termasuk Expo Development Build, EAS, ABI, SDK, cache, artefak.
- Tindakan: ikuti prosedur khusus framework; jangan mencampur Flutter dan Expo.

### data-dummy

- Path: `.agents/skills/flutter/data-dummy/SKILL.md`
- Pemicu: membuat, memperbarui, atau memeriksa data dummy/mock untuk model Flutter (file di lib/dummy/*_dummy.dart).
- Tindakan: ikuti pola lokasi, penamaan, import, dan tipe List yang terstandar.

### pubspec-flutter

- Path: `.agents/skills/flutter/pubspec-flutter/SKILL.md`
- Pemicu: menambah, memperbarui, atau memeriksa dependensi di pubspec.yaml (runtime/dev, generator).
- Tindakan: ikuti pola dependensi dan jalanan pub get/build_runner.

### git-submodule

- Path: `.agents/skills/global/git-submodule/SKILL.md`
- Pemicu: membuat, memeriksa, memperbarui, sinkronisasi, atau menghapus git submodule (gitmodul), termasuk pointer commit dan status working tree.
- Tindakan: ikuti prosedur submodule dan jaga konsistensi pointer commit.

### ripgrep

- Path: `.agents/skills/global/ripgrep/SKILL.md`
- Pemicu: mencari teks/kode di repositori dengan ripgrep (rg), termasuk pola, filter file/tipe, konteks output, dan performa.
- Tindakan: ikuti pola perintah dan batasan output.
- Rujukan: `.agents/skills/global/ripgrep/SKILL.md`.

### musik-artwork

- Path: `.agents/skills/react_expo/musik-artwork/SKILL.md`
- Pemicu: menangani artwork/cover album pada pemutar musik React Native Expo, termasuk ekstraksi embedded cover, cache file, fallback placeholder, dan batasan expo-media-library bucket id.
- Tindakan: ikuti pola ekstraksi, cache, dan fallback yang terstandar.
- Rujukan: `src/store/musik-store.ts`, `src/app/(tabs)/index.tsx`, `src/app/pemutar-musik.tsx`.

### pencari-paket

- Path: `.agents/skills/global/pencari-paket/SKILL.md`
- Pemicu: mencari, membandingkan, atau menganalisis paket npm/dependensi (keamanan, popularitas, maintenance, lisensi) via Socket.dev/registry sebelum menambahkan dependensi.
- Tindakan: ikuti langkah pencarian, penilaian kelayakan, dan verifikasi kompatibilitas.
- Rujukan: `.agents/skills/global/pencari-paket/SKILL.md`.


### setup-tabs-expo-router

- Path: `.agents/skills/react_expo/setup-tabs-expo-router/SKILL.md`
- Pemicu: menyiapkan/mengkonfigurasi bottom tab navigation dengan Expo Router (React Native Expo), termasuk pilihan komponen, ikon, opsi valid/invalid, dan custom tab bar button tanpa efek press.
- Tindakan: gunakan `Tabs` dari `expo-router` (bukan `NativeTabs`); ikon dari `@expo/vector-icons` langsung; hindari opsi `tabBarPressOpacity`, `tabBarPressColor`, `tabBarPressedColor`, `tabBarPressColorAndroid`, `unloadOnBlur` (tidak valid); gunakan `tabBarButton` dengan `Pressable` untuk tombol kustom tanpa efek press; warna via custom `useColorScheme` dari `@/hooks/use-color-scheme`.
- Rujukan: `src/app/(tabs)/_layout.tsx`, `docs/MEMORI.md` (Konvensi).


### setup-tema-expo

- Path: `.agents/skills/react_expo/setup-tema-expo/SKILL.md`
- Pemicu: menyiapkan/mengkonfigurasi tema mode (Light/Dark/Auto), custom useColorScheme, dan sinkronisasi NavigationBar di React Native Expo dengan Expo Router.
- Tindakan: `ThemeModeProvider` + `useThemeMode` dengan penyimpanan ke `AsyncStorage` kunci `openspot_theme_mode_v1`; mode `auto` berganti light pukul 07:00–19:00, dark di luar itu; custom `useColorScheme` dari `@/hooks/use-color-scheme`; NavigationBar background via `expo-system-ui` (`SystemUI.setBackgroundColorAsync`), style ikon via `<NavigationBar style="light" />` atau `"dark"`; mode gelap bg `#000000` + icon terang, mode terang bg `#ffffff` + icon gelap.
- Rujukan: `src/hooks/theme-mode.tsx`, `src/hooks/use-color-scheme.ts`, `src/app/_layout.tsx`, `src/app/(tabs)/settings.tsx`, `docs/MEMORI.md` (Konvensi).


### struktur-pohon

- Path: `.agents/skills/global/struktur-pohon/SKILL.md`
- Pemicu: membuat, menampilkan, atau memperbarui struktur folder (pohon) dengan link yang bisa ditekan dan komentar ringkas di samping setiap folder.
- Tindakan: ikuti pola skrip Python, kedalaman maksimal, dan tautan relatif.
- Rujukan: `referensi_github/struktur_file_referensi.md`.

## Menambah skill baru

1. Buat direktori `.agents/skills/<slug>/` dan file `SKILL.md` dengan frontmatter `name` dan `description`.
2. Tambahkan entri skill di bagian "Skill yang tersedia" pada file ini.
3. Jika skill terkait memori/konteks lintas sesi, pastikan `docs/MEMORI.md` dan `.kilo/kilo.jsonc` (instructions) tetap konsisten.
4. Jaga deskripsi skill singkat dan jelas agar mudah dikenali saat memilih skill.
