# Memori Proyek

## Ringkasan
APK Scope: aplikasi Android pribadi untuk analisis APK mendalam (client-server self-hosted). Backend FastAPI + MobSF, client React Native Expo. Status: MVP backend+client dasar; library/framework detector, code explorer, native/security analyzer belum diimplementasikan.

## Keputusan
- [2026-11-27] SQLite dan filesystem untuk tahap awal — prinsip biaya rendah, tanpa PostgreSQL/Redis/object storage.

## Konvensi
- [2026-11-27] Selalu gunakan bahasa Indonesia dalam komunikasi dan pesan commit.

## Batasan
- [2026-11-27] APK adalah input tidak tepercaya; analisis harus terisolasi dengan batas resource.

## Bug dan Perbaikan
- [2026-11-27] Stray quote pada `InstalledAppsModule.kt` baris `"apkFiles" to ...map { ... },` menyebabkan kompilasi Kotlin gagal — hapus tanda kutip; judul section Permissions dipulihkan di `detail-apk.tsx`.
- [2026-11-29] Build Android gagal pada `react-native-track-player` karena `Arguments.fromBundle` menerima `Bundle?` (nullable) padahal non-null di Kotlin — tambahkan `!!` pada `originalItem` di `MusicModule.kt` via `scripts/patch-track-player.js` postinstall.
- [2026-11-29] `expo-permissions` ^14.4.0 tidak kompatibel dengan Expo SDK 58 (referensi `ExportedModule`/`ExpoMethod` tidak ada) — hapus dependensi; tidak dipakai di `src`.

## Konfigurasi
- [2026-11-29] Script `docs/script/build_apk` memicu workflow `android.yml` repo `music-r`; repo diturunkan dinamis dari git remote origin agar tidak salah target.

## Referensi
- [2026-11-27] Expo docs — https://docs.expo.dev/
