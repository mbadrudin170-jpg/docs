---
name: data-dummy
description: Gunakan saat membuat, memperbarui, atau memeriksa data dummy/mock untuk model aplikasi Flutter. Skill ini menetapkan lokasi lib/dummy/, pola nama file per model, class penyimpan data, ID unik, List bertipe, constructor model, serta kesesuaian dengan model Freezed. Muat saat menyiapkan data contoh untuk screen/provider, bukan untuk membuat model atau logika bisnis. Skill ini berlaku untuk proyek Flutter dan tidak mengatur data produksi.
---

# Data Dummy Flutter

## Tujuan dan lokasi

Menstandarkan data dummy agar konsisten dengan model dan mudah digunakan screen/provider. Simpan di lib/dummy/ dengan nama <model_snake>_dummy.dart; satu file untuk satu model.

## Pola

- Import model melalui package import yang sesuai, misalnya package:<app>/model/<model_snake>.dart.
- Buat class <Model>Dummy.
- Simpan ID unik sebagai static const String idN.
- Simpan data sebagai static final List<Model> data.
- Buat setiap item melalui constructor model (termasuk model Freezed); isi semua field required dengan nilai contoh bermakna.
- Isi file hanya dengan data statis, tanpa logika bisnis.

## Langkah

1. Pastikan model sudah tersedia dan baca definisi lengkapnya.
2. Periksa pola file dummy yang sudah ada.
3. Buat/ubah file pada lib/dummy/ dengan nama sesuai model.
4. Cocokkan seluruh field, tipe, nilai wajib, dan ID unik.
5. Verifikasi import serta analisis Flutter.

## Pemicu

Gunakan saat pengguna meminta dummy/mock untuk model, data contoh bagi screen/provider, atau pemeriksaan konsistensi data dummy.

## Jangan dilakukan

Jangan membuat dummy untuk model yang belum ada; jangan menyimpan di luar lib/dummy/; jangan menambahkan logika bisnis; jangan commit otomatis.

## Aturan wajib

- Gunakan Bahasa Indonesia.
- Satu file per model dengan nama <model_snake>_dummy.dart.
- Gunakan class <Model>Dummy, ID static const, dan List<Model> static final.
- Semua field required harus terisi dan tipe harus cocok.
- Pastikan import valid dan file lolos analisis sesuai aturan proyek.
