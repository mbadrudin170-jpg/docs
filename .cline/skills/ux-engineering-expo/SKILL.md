---
name: ux-engineering-expo
description: Gunakan saat menerapkan prinsip pengalaman pengguna pada React Native Expo, termasuk hierarki layar, token tema dan jarak, area sentuh, aksesibilitas komponen, formulir, umpan balik, dan peninjauan antarmuka dengan komponen bersama proyek.
---

# UX Engineering Expo

## Tujuan

Menerapkan prinsip `ux-engineering` lapis global pada React Native Expo dengan token, komponen bersama, dan properti yang benar-benar ada di proyek. Skill ini berada di folder `react_expo` sebagai pasangan lapis globalnya, dan wajib dimuat bersama pasangannya di folder `global`; bila hanya satu yang dimuat, muat pasangannya terlebih dahulu. Skill ini tidak memiliki prinsip sendiri dan tidak melonggarkan prinsip global.

## Pemetaan prinsip global ke pola proyek

| Prinsip global | Penerapan Expo pada proyek ini |
| --- | --- |
| Hierarki dan satu aksi utama | Teks memakai `ThemedText` dengan tipe sesuai peran (`title`, `subtitle`, `default`, `small`, `smallBold`) di `shared_react_native/src/componen/themed-text.tsx:7`; jangan menambah skala huruf baru di layar. |
| Warna konsisten | Warna teks dan permukaan berasal dari `useTheme()` di `shared_react_native/src/tema/use-theme.ts:12` atau prop `themeColor` pada `ThemedText`; awalan hex baru di layar hanya untuk warna khusus yang beralasan tertulis. |
| Jarak konsisten | `gap`, `padding`, dan `margin` memakai token `Spacing` di `shared_react_native/src/tema/theme.ts:52`. Ukuran ikon, ketebalan batas, dan rasio aspek bukan jarak dan tetap boleh memakai angka langsung. |
| Area sentuh minimum 44 | Tinggi atau lebar efektif tombol minimal 44 unit layar melalui isi tombol atau `hitSlop`. Tambahan `hitSlop={Spacing.one}` (4) saja tidak memenuhi untuk tombol ikon kecil; tambahkan isi area sentuh atau `hitSlop` yang cukup. |
| Nama aksesibilitas kontrol ikon | Setiap `Pressable` ikon wajib `accessibilityRole="button"` dan `accessibilityLabel` berisi tindakan pengguna, mengikuti contoh `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:57` dan `shared_react_native/src/componen/appbar.tsx:29`. |
| Formulir berlabel | Kolom memakai `InputTeks` dari `shared_react_native/src/componen/input-text/input-teks.tsx:29`; untuk kolom penting prop `label` wajib diisi karena `label` bersifat opsional pada `shared_react_native/src/componen/input-text/input-teks.tsx:21`. Placeholder bukan pengganti label, dan pesan galat ditempatkan dekat kolomnya. Pada Android, pembaca layar dapat menautkan label teks ke kolomnya dengan `accessibilityLabelledBy`: beri `nativeID` yang sama pada teks label dan pada kolom dengan nilai `accessibilityLabelledBy` yang sama; karena `InputTeks` meneruskan sisa prop ke `TextInput` pada `shared_react_native/src/componen/input-text/input-teks.tsx:71`, pola ini hanya perlu diterapkan pada pemanggil selama label visualnya terlihat, atau dipasang di dalam komponen bersama bila komponennya menopang penautan itu. |
| Umpan balik proses | Proses memakai komponen `Loading` bersama (`progressBar` aksesibilitas sudah benar pada `shared_react_native/src/componen/loading/loading.tsx:51`); jangan membuat spinner lokal baru. |
| Aksi berisiko | Aksi destruktif melewati `DialogKonfirmasi` bersama dengan peran `destructive` pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:14`, termasuk tombol batal dan penanganan tombol kembali Android pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:128`. |
| Tahan teks membesar | Hindari tinggi tetap dan `numberOfLines` yang memotong isi penting; komponen tidak boleh mengunci tinggi teks secara kaku. |

## Langkah

1. Muat `ux-engineering` lapis global (folder `global`) terlebih dahulu, lalu baca layar target, komponen bersama yang dipakai, `shared_react_native/src/tema/theme.ts`, dan `ThemedText` aktual; jangan menebak token dari proyek lain.
2. Petakan setiap prinsip global ke baris pola pada tabel di atas; untuk prinsip yang tidak berlaku, catat alasannya.
3. Terapkan perubahan terkecil yang memakai token dan komponen bersama yang sudah ada; tanpa token, komponen, atau pustaka baru kecuali pengguna menyetujuinya secara eksplisit.
4. Bila perubahan menyentuh makna data kosong/gagal/belum dimuat, ikuti `penanganan-data-null-expo`; bila menyentuh konfigurasi tab, ikuti `setup-tabs-expo-router`; bila menyentuh mekanisme daftar/gulir, ikuti `scrollview-layout`; bila menyentuh nilai/pemilih tema, ikuti `setup-tema-expo`.
5. Periksa ulang berkas yang diubah: tidak ada jarak angka ajaib baru, setiap `Pressable` ikon berlabel dan berperan tombol, dan area sentuhnya memenuhi minimum.
6. Jalankan gerbang selesai repository (Prettier pada berkas yang diubah bila berkas kode berubah, lalu ESLint dan `npx tsc --noEmit`), serta pencarian `accessibilityLabel`/`hitSlop` pada berkas yang diubah.
7. Laporkan hasil pemeriksaan kode dan statis secara terpisah dari perilaku perangkat yang belum terverifikasi.

## Pemicu penggunaan

- Pengguna meminta membuat atau meninjau antarmuka, layar, komponen interaktif, atau formulir pada proyek React Native Expo.
- Keluhan UX pada aplikasi Expo: tombol sulit ditekan, ikon tanpa nama, formulir tanpa label, atau umpan balik tidak jelas.
- Menambah layar atau komponen `Pressable` baru di aplikasi Expo.

## Yang tidak dilakukan

- Jangan membuat token warna, jarak, radius, atau skala huruf baru; jangan menambah pustaka UI atau ikon tanpa persetujuan eksplisit pengguna.
- Jangan menimpa tanggung jawab `setup-tema-expo`, `setup-tabs-expo-router`, `scrollview-layout`, atau `penanganan-data-null-expo`.
- Jangan menduplikasi prinsip global dengan rumusan berbeda di sini; bila perlu merujuk prinsip, sebut namanya pada skill `ux-engineering` lapis global.
- Jangan memakai `hitSlop` kecil sebagai klaim area sentuh sudah memenuhi tanpa menghitung ukuran efektifnya.
- Jangan mengklaim kenyamanan sentuh atau keterbacaan di perangkat sudah terbukti hanya dari pemeriksaan statis; tanpa emulator, bukti perangkat menunggu APK dari GitHub Actions yang dijalankan manual oleh pengguna.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill ini.
2. Skill ini selalu dipakai berpasangan dengan `ux-engineering` lapis global; prinsip global tidak boleh dilonggarkan oleh pola Expo mana pun, dan konflik dilaporkan kepada pengguna.
3. Warna dan jarak pada layar baru wajib berasal dari `useTheme()`/`ThemedText` dan token `Spacing` yang sudah ada di `shared_react_native/src/tema/theme.ts`.
4. Setiap `Pressable` wajib mempunyai tujuan aksesibilitas yang jelas; `Pressable` ikon wajib `accessibilityLabel` tindakan dan `accessibilityRole="button"` dengan area sentuh efektif minimal 44 unit layar.
5. Kolom penting wajib memakai `InputTeks` dengan `label` terisi; placeholder tidak menggantikan label.
6. Proses memakai `Loading` bersama dan aksi berisiko memakai `DialogKonfirmasi` bersama; jangan membuat tiruan lokalnya.
7. Setelah mengubah berkas kode, selesaikan gerbang Prettier–ESLint–TypeScript repository dan sebutkan titik pemeriksaan beserta hasilnya pada laporan akhir.

