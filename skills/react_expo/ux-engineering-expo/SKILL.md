---
name: ux-engineering-expo
description: Gunakan saat menerapkan prinsip pengalaman pengguna pada React Native Expo, termasuk hierarki layar, token tema dan jarak, area sentuh, aksesibilitas komponen, formulir, umpan balik, dan peninjauan antarmuka dengan komponen bersama repository.
---

# UX Engineering Expo

## Tujuan

Menerapkan prinsip `ux-engineering` lapis global pada semua repository React Native Expo dengan token, komponen bersama, dan properti yang benar-benar ada pada repository target. Skill ini berada di folder `react_expo` sebagai pasangan lapis globalnya, dan wajib dimuat bersama pasangannya di folder `global`; bila hanya satu yang dimuat, muat pasangannya terlebih dahulu. Skill ini tidak memiliki prinsip sendiri dan tidak melonggarkan prinsip global. Norma ditulis dengan nama generik (komponen teks bertema, hook tema, token jarak, komponen input, indikator proses, dialog konfirmasi); nama komponen atau path khusus satu repository hanya disebut sebagai contoh terpasang yang dilabeli jelas dan bukan syarat bagi repository Expo lain.

## Pemetaan prinsip global ke pola Expo

| Prinsip global | Penerapan Expo pada semua repository |
| --- | --- |
| Hierarki dan satu aksi utama | Teks memakai komponen teks bertema repository dengan tipe sesuai peran (mis. judul, subjudul, isi, kecil); jangan menambah skala huruf baru di layar. Contoh pola terpasang: `ThemedText` dengan tipe `title`, `subtitle`, `default`, `small`, `smallBold` di `shared_react_native/src/componen/themed-text.tsx:7`. |
| Warna konsisten | Warna teks dan permukaan berasal dari hook tema repository atau prop warna tema pada komponen teks repository; awalan hex baru di layar hanya untuk warna khusus yang beralasan tertulis. Contoh pola terpasang: `useTheme()` di `shared_react_native/src/tema/use-theme.ts:12` dan prop `themeColor` pada `ThemedText`. |
| Jarak konsisten | `gap`, `padding`, dan `margin` memakai token jarak yang sudah disediakan repository. Ukuran ikon, ketebalan batas, dan rasio aspek bukan jarak dan tetap boleh memakai angka langsung. Contoh pola terpasang: token `Spacing` di `shared_react_native/src/tema/theme.ts:52`. |
| Area sentuh minimum 44 | Tinggi atau lebar efektif tombol minimal 44 unit layar melalui isi tombol atau `hitSlop`. Tambahan `hitSlop` sebesar token jarak terkecil saja tidak memenuhi untuk tombol ikon kecil; tambahkan isi area sentuh atau `hitSlop` yang cukup. |
| Nama aksesibilitas kontrol ikon | Setiap `Pressable` ikon wajib `accessibilityRole="button"` dan `accessibilityLabel` berisi tindakan pengguna. Contoh pola terpasang: `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:57` dan `shared_react_native/src/componen/appbar.tsx:29`. |
| Formulir berlabel | Kolom memakai komponen input repository yang mendukung label; untuk kolom penting label wajib terisi, tetap terlihat, dan terhubung ke elemen input asli. Placeholder bukan pengganti label, dan pesan galat ditempatkan dekat kolomnya. Pada Android, pembaca layar dapat menautkan label teks ke kolomnya dengan `accessibilityLabelledBy`: beri `nativeID` yang sama pada teks label dan pada kolom dengan nilai `accessibilityLabelledBy` yang sama; pola ini diterapkan pada pemanggil selama label visual terlihat, atau dipasang di dalam komponen input bersama bila komponennya menopang penautan itu. Contoh pola terpasang: `InputTeks` dari `shared_react_native/src/componen/input-text/input-teks.tsx:29` dengan `label` opsional pada `shared_react_native/src/componen/input-text/input-teks.tsx:21` dan sisa prop diteruskan ke `TextInput` pada `shared_react_native/src/componen/input-text/input-teks.tsx:71`. |
| Umpan balik proses | Proses memakai indikator proses bersama repository bila sudah tersedia; jangan membuat spinner lokal baru bila komponen bersama sudah ada. Contoh pola terpasang: komponen `Loading` dengan peran aksesibilitas `progressbar` pada `shared_react_native/src/componen/loading/loading.tsx:51`. |
| Aksi berisiko | Aksi destruktif melewati dialog konfirmasi bersama repository bila tersedia, dengan peran destruktif yang dapat dibedakan dari batal dan baik, termasuk cara menutup dialog dan tombol kembali Android. Contoh pola terpasang: `DialogKonfirmasi` dengan peran `destructive` pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:14` dan penanganan tombol kembali pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:128`. |
| Tahan teks membesar | Hindari tinggi tetap dan `numberOfLines` yang memotong isi penting; komponen tidak boleh mengunci tinggi teks secara kaku. |

## Memilih ikon penunjuk lanjut dari kata bentuk

Deskripsi bentuk ikon dalam bahasa Indonesia sering ambigu karena beberapa glyph Ionicons sama-sama bisa disebut segitiga. Bila pengguna hanya menyebut bentuknya (misalnya segitiga kanan atau segitiga tidak penuh) tanpa nama glyph, jangan menebak satu nama: konfirmasi dulu bentuk persisnya di antara dua garis membentuk sudut, segitiga kecil terisi, segitiga kecil garis tepi, atau segitiga besar garis tepi. Tabel padanan berikut berlaku untuk repository Expo yang memakai Ionicons dari `@expo/vector-icons` versi terpasangnya; periksa ulang nama pada definisi tipe paket bila versinya berubah.

| Kata bentuk yang dipakai pengguna | Nama glyph Ionicons | Bentuk | Pemakaian yang tepat |
| --- | --- | --- | --- |
| cuma dua garis menghadap kanan, tanda sudut kanan | `chevron-forward` | Dua garis membentuk sudut menghadap kanan | Penanda lanjut pada baris navigasi di dalam aplikasi, misalnya baris profil dan pengaturan |
| segitiga kanan terisi penuh | `caret-forward` | Segitiga kecil terisi penuh menghadap kanan | Penanda pemuaian kecil; hindari untuk baris navigasi biasa karena mudah terbaca sebagai tombol putar |
| segitiga kanan tidak penuh, segitiga garis kecil | `caret-forward-outline` | Segitiga kecil hanya garis tepinya menghadap kanan | Penanda pemuaian kecil bergaya garis |
| segitiga putar garis besar | `play-outline` | Segitiga besar hanya garis tepinya menghadap kanan | Kontrol putar atau media, bukan penanda lanjut baris |
| panah serong keluar dari kotak | `arrow-up-right-box` | Panah ke kanan atas keluar dari kotak | Membuka tujuan di luar aplikasi atau tautan eksternal; jangan dipakai untuk navigasi di dalam aplikasi |

Aturan ringkasnya: baris yang membawa pengguna ke halaman lain di dalam aplikasi memakai `chevron-forward` sebagai penanda lanjut, sedangkan `arrow-up-right-box` dicadangkan untuk makna keluar aplikasi. Ikon penanda lanjut tetap dekoratif: nama aksesibilitasnya disampaikan oleh kontrol induk yang bisa ditekan, dan area sentuhnya mengikuti kontrol induk tersebut.

## Langkah

1. Muat `ux-engineering` lapis global (folder `global`) terlebih dahulu, lalu baca layar target, komponen tema dan teks, token jarak, komponen input, indikator proses, dan dialog yang benar-benar tersedia pada repository target; jangan menebak nama komponen atau token dari repository lain.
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
- Jangan mewajibkan nama komponen, path berkas, token, atau struktur repository contoh pada repository Expo lain; petakan norma generik ke padanan yang benar-benar ada pada repository target.
- Jangan mengklaim kenyamanan sentuh atau keterbacaan di perangkat sudah terbukti hanya dari pemeriksaan statis; tanpa emulator, bukti perangkat menunggu APK dari GitHub Actions yang dijalankan manual oleh pengguna.
- Jangan menebak nama glyph Ionicons hanya dari kata bentuk seperti segitiga kanan atau segitiga tidak penuh; konfirmasi bentuk persisnya menurut bagian Memilih ikon penunjuk lanjut dari kata bentuk.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill ini.
2. Skill ini selalu dipakai berpasangan dengan `ux-engineering` lapis global; prinsip global tidak boleh dilonggarkan oleh pola Expo mana pun, dan konflik dilaporkan kepada pengguna.
3. Warna dan jarak pada layar baru wajib berasal dari hook tema, komponen teks bertema, dan token jarak yang sudah ada pada repository target; nama khusus pada contoh terpasang bukan kewajiban repository lain.
4. Setiap `Pressable` wajib mempunyai tujuan aksesibilitas yang jelas; `Pressable` ikon wajib `accessibilityLabel` tindakan dan `accessibilityRole="button"` dengan area sentuh efektif minimal 44 unit layar.
5. Kolom penting wajib memakai komponen input repository dengan label yang terisi, terlihat, dan terhubung ke input; placeholder tidak menggantikan label.
6. Proses memakai indikator proses bersama repository bila tersedia dan aksi berisiko memakai dialog konfirmasi bersama bila tersedia; jangan membuat tiruan lokal bila padanan bersama sudah ada.
7. Setelah mengubah berkas kode, selesaikan gerbang Prettier–ESLint–TypeScript repository dan sebutkan titik pemeriksaan beserta hasilnya pada laporan akhir.

