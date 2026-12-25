---
name: urutan-metode-siklus-hidup
description: Gunakan saat menentukan atau meninjau urutan method lifecycle pada kelas State Flutter, khususnya penempatan initState dan dispose sebelum build. Skill ini menetapkan urutan konsisten, cara memeriksa kelas State, dan verifikasi setelah pemindahan method. Muat ketika pengguna meminta merapikan urutan lifecycle atau saat review menemukan urutan berbeda. Skill ini hanya mengatur susunan method, bukan perubahan logika lifecycle atau arsitektur widget.
---

# Urutan Metode Siklus Hidup Flutter

## Tujuan dan pola

Menjaga urutan method lifecycle pada kelas State agar konsisten dan mudah dibaca. Urutan wajib:

1. initState()
2. dispose()
3. build(BuildContext context)

## Langkah

1. Baca kelas State dan pahami isi method serta pemanggilannya.
2. Periksa urutan initState, dispose, dan build.
3. Jika diminta atau relevan dalam cakupan, pindahkan method tanpa mengubah isi atau urutan operasi di dalamnya.
4. Periksa override, pemanggilan super, cleanup resource, dan struktur kelas.
5. Jalankan flutter analyze sesuai aturan repository.

## Pemicu

Gunakan saat pengguna meminta menata method lifecycle Flutter atau review menemukan urutan method tidak sesuai pola.

## Jangan dilakukan

Jangan menaruh build sebelum initState/dispose; jangan menambahkan logika bisnis ke method yang salah; jangan mengubah perilaku lifecycle sebagai bagian dari pemindahan kosmetik; jangan commit otomatis.

## Aturan wajib

- Gunakan Bahasa Indonesia.
- Urutan: initState → dispose → build.
- Pertahankan isi method, pemanggilan super, dan cleanup.
- Pastikan analisis Flutter berhasil atau laporkan kendalanya.
