---
name: pubspec-flutter
description: Gunakan saat perlu menambah, memperbarui, atau memeriksa dependensi di pubspec.yaml proyek Flutter, termasuk dependensi runtime, dev_dependencies, dan generator (freezed, riverpod), serta menjalankan pub get/build_runner.
---

# Pubspec Flutter

## Tujuan

Menstandarkan pengelolaan dependensi di `pubspec.yaml` proyek Flutter ini agar versi konsisten dan generator yang dibutuhkan tersedia.

## Lokasi file

- `pubspec.yaml` di root proyek.
- Setelah mengubah, jalankan `flutter pub get`.

## Pola dependensi

Runtime (dependencies):
- `cupertino_icons`
- `file_picker`
- `flutter` (sdk)
- `flutter_riverpod`
- `freezed_annotation`
- `just_audio`
- `logger`
- `material_ui`
- `on_audio_query_pluse`
- `permission_handler`
- `riverpod_lint`
- `riverpod_annotation`
- `web`

Dev (dev_dependencies):
- `build_runner`
- `flutter_lints`
- `flutter_test` (sdk)
- `freezed`
- `riverpod_generator`

## Aturan penambahan

- Jangan menulis versi manual di `pubspec.yaml`. Gunakan `flutter pub add <paket>` (runtime) atau `flutter pub add --dev <paket>` (dev).
- Biarkan Flutter memilih versi yang kompatibel secara otomatis.
- Jika memakai codegen (Freezed/Riverpod), tambahkan generator sebagai dev dependency via `flutter pub add --dev`.
- Setelah menambah, pastikan `flutter pub get` berhasil (otomatis oleh pub add).
- Susun ulang paket di `dependencies` dan `dev_dependencies` secara alfabetis (A-Z).
- Hanya tambahkan paket yang tanggal pembaruannya kurang dari 3 tahun; abaikan paket yang lebih lama.
- Untuk generate file, jalankan `dart run build_runner build`.


## Pemicu penggunaan

Gunakan skill ini saat:
- Pengguna meminta menambah/mengubah dependensi.
- Kode import paket yang belum ada di pubspec.
- Error "Target of URI hasn't been generated" atau paket tidak ditemukan.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi.
2. Jangan menambah dependensi tanpa kebutuhan yang jelas.
3. Pastikan `flutter pub get` berhasil setelah perubahan.
4. Jangan commit otomatis.
5. Hanya tambahkan paket yang tanggal pembaruannya kurang dari 3 tahun; abaikan paket yang lebih lama.