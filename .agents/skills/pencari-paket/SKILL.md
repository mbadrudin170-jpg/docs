---
name: pencari-paket
description: Gunakan saat perlu mencari, membandingkan, atau menganalisis paket npm/dependensi (termasuk keamanan, popularitas, maintenance) via Socket.dev atau registry, sebelum menambahkan dependensi baru ke proyek.
---

# Skill Pencari Paket

## Tujuan

Menstandarkan cara mencari paket npm dan menilai kelayakannya (keamanan, popularitas, maintenance, lisensi) sebelum diadopsi ke proyek, dengan rujukan utama Socket.dev.

## Sumber

- Socket.dev: https://socket.dev/npm/package/<nama-paket> (ganti `<nama-paket>` dengan nama paket, contoh: https://socket.dev/npm/package/kashi)
- npm registry: https://www.npmjs.com/package/<nama-paket>
- Dokumentasi Expo: https://docs.expo.dev/ (wajib cek untuk proyek Expo)
- Dokumentasi React Native: https://reactnative.dev/ (wajib cek untuk proyek RN)

## Langkah

1. Tentukan kebutuhan fitur (mis. lirik, audio, storage).
2. Cari kandidat di Socket.dev: `site:socket.dev <topik> npm package` atau langsung URL. Filter: last updated < 2 tahun (wajib).
3. Untuk tiap kandidat, cek:
   - Selalu sertakan link (Socket.dev/npm) untuk analisa.
   - Weekly downloads (popularitas).
   - Last published / maintenance cadence.
   - Alerts (malware, typosquat, install script, dll).
   - Dependencies & license.
   - Kompatibilitas dengan stack proyek (Expo/RN/Node version).
4. Pilih paket dengan:
   - Terakhir update kurang dari 2 tahun (wajib).
   - Tidak ada alert kritis/tinggi (wajib).
   - Hindari paket dengan kode tersamar/obfuscated atau "optimized for socket" yang menyembunyikan perilaku (indikasi malware).
   - Zero/low dependencies bila memungkinkan.
   - Maintenance aktif (< 1 tahun lebih disukai).
   - Tidak ada alert kritis.
   - Lisensi MIT/Apache-2.0.
5. Verifikasi kompatibilitas dengan `npm view <pkg> peerDependencies` dan cek Expo SDK.
6. Catat keputusan di docs/MEMORI.md (skill memori-proyek) bila paket diadopsi.

## Contoh pencarian lirik

Kandidat terbaik: `broken-lyrics` (zero deps, LRC sync, no API key, Node 18+).
Alternatif: `@agntn/lyrics` (multi provider, tapi butuh Node 26).

## Catatan

- Jangan gunakan curl; gunakan `websearch` dan `webfetch` karena curl dibatasi oleh API.
- Jangan instal paket tanpa persetujuan user.
- Setelah instal, jalankan `npx eslint && npx tsc --noEmit`.

## Catatan tambahan

- React Native Directory tidak memiliki paket khusus lirik; prefer fetch+render custom.
- Expo docs menyebut `ArrangementView` untuk layout now-playing/lyrics (UI only).
- RN docs tidak menyediakan package lirik; gunakan React Native Directory untuk mencari.
- Snyk: `broken-lyrics@1.0.0` (14 Okt 2026) tanpa direct vulnerabilities.
- Snyk mungkin tidak mengindeks paket scoped (mis. `@stef-0012/synclyrics`); gunakan Socket.dev untuk analisa.
