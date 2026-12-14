---
name: data-dummy
description: Gunakan saat perlu membuat, memperbarui, atau memeriksa data dummy/mock untuk model aplikasi Flutter (file di lib/dummy/*_dummy.dart), termasuk pola penamaan, lokasi, import, tipe List, dan konsistensi dengan model Freezed.
---

# Data Dummy

## Tujuan

Menstandarkan pembuatan data dummy/mock di proyek Flutter ini agar konsisten, mudah dipakai di screen/provider, dan tidak menyimpang dari model yang ada.

## Lokasi dan penamaan file

- Semua data dummy disimpan di `lib/dummy/`.
- Nama file: `<model_snake>_dummy.dart` (contoh: `musik_dummy.dart` untuk `MusikModel`).
- Satu file dummy per model; jangan mencampur model berbeda dalam satu file.

## Pola kode

- Import model dengan path paket: `import 'package:music/model/<model_snake>.dart';`.
- Bungkus data dummy dalam class bernama `<Model>Dummy` (contoh: `MusikDummy`).
- ID disimpan sebagai `static const String idN = '...';` di dalam class.
- Daftar dummy disimpan sebagai `static final List<<Model>> data = [...];`.
- Setiap entri dibuat via constructor model (Freezed `const factory`), isi semua field `required`.
- Gunakan id unik (string) dan nilai contoh yang bermakna.
- Jangan tambahkan logika bisnis, hanya data statis.

Contoh (proyek `music-f`, `lib/dummy/musik_dummy.dart`):

```dart
import 'package:music/model/musik_model.dart';

class MusikDummy {
  static const String id1 = '1';
  static const String id2 = '2';
  static const String id3 = '3';

  static final List<MusikModel> data = [
    MusikModel(id: id1, nama: 'Lagu 1'),
    MusikModel(id: id2, nama: 'Lagu 2'),
    MusikModel(id: id3, nama: 'Lagu 3'),
  ];
}
```

## Pemicu penggunaan

Gunakan skill ini saat:
- Pengguna meminta "buat dummy" untuk suatu model.
- Menambahkan data contoh untuk screen/provider baru.
- Memeriksa konsistensi file dummy yang sudah ada.

## Yang tidak dilakukan

- Jangan membuat dummy untuk model yang belum ada; buat model dulu.
- Jangan menaruh dummy di luar `lib/dummy/`.
- Jangan commit otomatis.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi.
2. Ikuti pola penamaan dan lokasi di atas.
3. Pastikan file bisa dianalisis (import valid, tipe cocok).
4. Jangan menambahkan komentar kecuali diminta.
