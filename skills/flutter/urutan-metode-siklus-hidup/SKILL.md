---
name: urutan-metode-siklus-hidup
description: Gunakan saat perlu menentukan atau memeriksa urutan method siklus hidup (initState, dispose, build) di kelas State Flutter, khususnya menempatkan initState dan dispose di atas build.
---

# Urutan Metode Siklus Hidup

## Tujuan

Menstandarkan urutan method siklus hidup di kelas `State` Flutter agar konsisten, mudah dibaca, dan mengikuti konvensi proyek (initState dan dispose di atas build).

## Pola

Method di kelas `State` diurutkan sebagai berikut:

1. `initState()` — di atas
2. `dispose()` — di tengah
3. `build(BuildContext context)` — di bawah

Contoh lain yang mengikuti pola (proyek `music-f`, `lib/screens/pemutar_musik.dart`):

```dart
class _PemutarMusikState extends ConsumerState<PemutarMusik> {
  final AudioPlayer _player = AudioPlayer();
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ...
  }
}
```

## Langkah

1. Buka file kode yang berisi kelas `State` (contoh: `lib/home.dart`).
2. Pastikan `initState()` diletakkan sebelum `dispose()`.
3. Pastikan `build()` diletakkan setelah `dispose()`.
4. Jika urutan tidak sesuai, pindahkan method menggunakan edit file.

## Pemicu penggunaan

Gunakan skill ini saat:
- Pengguna meminta memindahkan `initState`/`dispose` ke atas `build`.
- Memeriksa konsistensi urutan method di kelas `State` Flutter.

## Yang tidak dilakukan

- Jangan menempatkan `build` di atas `initState` atau `dispose`.
- Jangan menambahkan logika bisnis di luar method yang sesuai.
- Jangan commit otomatis.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill.
2. Urutan method: `initState` → `dispose` → `build`.
3. Pastikan file tetap bisa dianalisis (`flutter analyze`) setelah perubahan.
4. Jangan menambahkan komentar kecuali diminta.
