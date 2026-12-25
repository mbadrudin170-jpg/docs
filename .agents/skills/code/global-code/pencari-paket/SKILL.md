---
name: pencari-paket
description: Gunakan saat perlu mencari, membandingkan, atau menganalisis paket npm/dependensi (termasuk keamanan, popularitas, maintenance) via Socket.dev, React Native Directory, F-Droid, atau registry, sebelum menambahkan dependensi baru ke proyek.
---

# Skill Pencari Paket

## Tujuan

Menstandarkan cara mencari paket npm dan menilai kelayakannya (keamanan, popularitas, maintenance, lisensi) sebelum diadopsi ke proyek, dengan rujukan utama Socket.dev.

## Sumber

- Socket.dev: https://socket.dev/npm/package/<nama-paket> (ganti `<nama-paket>` dengan nama paket, contoh: https://socket.dev/npm/package/kashi)
- npm registry: https://www.npmjs.com/package/<nama-paket>
- React Native Directory (proyek React Native/Expo): https://reactnative.directory/packages?order=downloads (wajib dicari juga, diurutkan berdasarkan jumlah unduhan; filter platform/Android, New Architecture, dan configPlugin bila relevan — parameter `order=downloads` didukung API resmi directory)
- F-Droid (cari juga aplikasi/repo Android sumber terbuka yang sudah ada): https://f-droid.org/packages/<packageId>/ (periksa lisensi, anti-features, tautan source code, dan status reproducible build pada halaman paket)
- GitHub Issues: https://github.com/<owner>/<repo>/issues (wajib cek bug/crash/memory leak untuk tiap kandidat)
- Dokumentasi Expo: https://docs.expo.dev/ (wajib cek untuk proyek Expo)
- Dokumentasi React Native: https://reactnative.dev/ (wajib cek untuk proyek RN)

## Langkah

1. Tentukan kebutuhan fitur (mis. lirik, audio, storage).
2. Cari kandidat dari beberapa sumber: (a) untuk proyek React Native/Expo, cari juga di React Native Directory (https://reactnative.directory/packages?order=downloads) — urutkan berdasarkan jumlah unduhan dan filter platform (mis. Android), New Architecture, dan config plugin bila relevan; (b) di Socket.dev: `site:socket.dev <topik> npm package` atau langsung URL; (c) bila kebutuhan berupa aplikasi Android atau referensi implementasi, cari juga di F-Droid (https://f-droid.org) untuk menemukan aplikasi FLOSS yang sudah ada beserta repo sumber, lisensi, dan anti-features-nya sebelum memutuskan membuat sendiri atau mengadopsi paket. Filter: last updated < 2 tahun (wajib, khusus kandidat paket).
3. Untuk tiap kandidat, cek:
   - Selalu sertakan link (Socket.dev/npm, dan React Native Directory/F-Droid bila kandidat ditemukan di sana) untuk analisa.
   - Weekly downloads (popularitas).
   - Last published / maintenance cadence.
   - Alerts (malware, typosquat, install script, dll).
   - Dependencies & license.
   - Kompatibilitas dengan stack proyek (Expo/RN/Node version).
   - GitHub Issues (wajib): cek `github.com/<owner>/<repo>/issues` — jumlah open issues, bug kritis (crash, memory leak, data loss, SIGABRT), dan issue terbaru (< 6 bulan). Hindari paket dengan bug kritis yang belum terselesaikan.
4. Pilih paket dengan:
   - Terakhir update kurang dari 2 tahun (wajib).
   - Tidak ada alert kritis/tinggi (wajib).
   - Hindari paket dengan kode tersamar/obfuscated atau "optimized for socket" yang menyembunyikan perilaku (indikasi malware).
   - Zero/low dependencies bila memungkinkan.
   - Maintenance aktif (< 1 tahun lebih disukai).
   - Tidak ada alert kritis.
   - Tidak ada bug kritis yang belum terselesaikan di GitHub Issues (crash, memory leak, data loss, SIGABRT) — wajib.
   - Lisensi MIT/Apache-2.0.
5. Verifikasi kompatibilitas dengan `npm view <pkg> peerDependencies` dan cek Expo SDK.
6. Catat keputusan di docs/MEMORI.md (skill memori) bila paket diadopsi, dengan menyertakan link Socket.dev, npm, dan docs (bila relevan) untuk setiap paket yang dirujuk.

## Contoh pencarian lirik

Kandidat terbaik: `broken-lyrics` (zero deps, LRC sync, no API key, Node 18+).
Alternatif: `@agntn/lyrics` (multi provider, tapi butuh Node 26).

## Contoh pencarian koneksi perangkat (network)

Kandidat terbaik untuk Expo: `expo-network` (first-party Expo SDK, update 27 Nov 2026).

- Socket.dev: https://socket.dev/npm/package/expo-network
- npm: https://www.npmjs.com/package/expo-network
- Docs: https://docs.expo.dev/versions/latest/sdk/network/
  Alternatif untuk RN umum: `@react-native-community/netinfo` (update 14 Feb 2026).
- Socket.dev: https://socket.dev/npm/package/@react-native-community/netinfo
- npm: https://www.npmjs.com/package/@react-native-community/netinfo
  Catatan kompatibilitas: `expo-network` peerDependencies `expo`/`react`; `netinfo` peerDependencies `react`/`react-native`.

## Catatan

- Jangan gunakan curl; gunakan `websearch` dan `webfetch` karena curl dibatasi oleh API.
- Jangan instal paket tanpa persetujuan user.
- Setiap referensi paket yang dicatat di dokumen (termasuk docs/MEMORI.md) wajib menyertakan link Socket.dev dan npm; untuk proyek React Native/Expo tambahkan juga link React Native Directory bila kandidat berasal dari sana, dan link F-Droid bila kandidat berupa aplikasi Android yang ditemukan di sana, serta link docs bila relevan.
- Jangan menumpuk daftar paket di skill; cantumkan hanya beberapa nama paket sebagai contoh/referensi.
- Wajib cek GitHub Issues (`github.com/<owner>/<repo>/issues`) untuk tiap kandidat; catat jumlah open issues, bug kritis (crash, memory leak, data loss, SIGABRT), dan issue terbaru (< 6 bulan). Hindari paket dengan bug kritis yang belum terselesaikan. Sertakan link issues pada analisa.

## Catatan tambahan

- React Native Directory tidak memiliki paket khusus lirik; prefer fetch+render custom.
- Expo docs menyebut `ArrangementView` untuk layout now-playing/lyrics (UI only).
- RN docs tidak menyediakan package lirik; gunakan React Native Directory untuk mencari.
- Snyk: `broken-lyrics@1.0.0` (14 Okt 2026) tanpa direct vulnerabilities.
- Snyk mungkin tidak mengindeks paket scoped (mis. `@stef-0012/synclyrics`); gunakan Socket.dev untuk analisa.
