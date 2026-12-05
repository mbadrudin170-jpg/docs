---
name: scrollview-layout
description: Gunakan saat menangani layout, spacing, dan debugging ScrollView pada React Native Expo, termasuk ScrollView horizontal, contentContainerStyle, style, flexGrow, dan pemeriksaan tinggi atau ruang kosong.
---

# Skill: scrollview-layout

## Tujuan

Menstandarkan cara menangani layout dan debugging `ScrollView` pada React Native Expo, terutama saat `ScrollView` horizontal digunakan untuk baris tombol atau konten yang harus compact.

## Pemicu Penggunaan

Gunakan skill ini saat:
- `ScrollView` memiliki ruang vertikal yang terlalu tinggi.
- `contentContainerStyle` tidak mengubah tinggi `ScrollView`.
- Style debugging diperlukan untuk menemukan sumber spacing.
- `ScrollView` horizontal digunakan untuk baris tombol atau chip.

## Pengetahuan Utama

1. `contentContainerStyle` mengatur kontainer dalam `ScrollView`, tetapi tinggi `ScrollView` itu sendiri tetap dipengaruhi oleh prop `style`.
2. Jika `ScrollView` tetap terlalu tinggi, tambahkan `style={{ flexGrow: 0 }}` atau style ekuivalen agar tidak memaksa ekspansi.
3. Kurangi `paddingVertical`, `marginVertical`, dan padding tombol untuk membuat baris lebih compact.
4. Gunakan warna latar sementara pada `style` dan `contentContainerStyle` untuk membedakan tinggi `ScrollView` dengan tinggi konten.
5. Hapus warna debugging setelah penyebab spacing diketahui.
6. Untuk `ScrollView` horizontal, gunakan `contentContainerStyle` untuk `flexDirection: 'row'`, `alignItems`, dan gap antar item.

## Contoh

```tsx
<ScrollView
  horizontal
  showsHorizontalScrollIndicator={false}
  style={{ flexGrow: 0, paddingVertical: 0 }}
  contentContainerStyle={{ flexDirection: 'row', alignItems: 'center', gap: 4, paddingVertical: 0 }}
>
  {items.map((item) => (
    <TouchableOpacity key={item} style={{ paddingVertical: 4, paddingHorizontal: 16 }}>
      <Text>{item}</Text>
    </TouchableOpacity>
  ))}
</ScrollView>
```

## Batasan

- Jangan menambahkan warna debugging secara permanen.
- Jangan mengubah tinggi `ScrollView` dengan nilai tetap jika dapat menyebabkan konten terpotong.
- Sesuaikan spacing dengan ukuran teks dan padding aktual.
