---
name: scrollview-layout
description: Gunakan saat menangani layout, spacing, dan debugging ScrollView dan daftar virtualized (LegendList/FlatList) pada React Native Expo, termasuk ScrollView horizontal, contentContainerStyle, style, flexGrow, recycleItems, dan pemeriksaan tinggi atau ruang kosong.
---

# Skill: scrollview-layout

## Tujuan

Menstandarkan cara menangani layout dan debugging `ScrollView` pada React Native Expo, terutama saat `ScrollView` horizontal digunakan untuk baris tombol atau konten yang harus compact, serta daftar virtualized (`LegendList`/`FlatList`) untuk daftar panjang seperti daftar lagu dan hasil pencarian.

## Pemicu Penggunaan

Gunakan skill ini saat:
- `ScrollView` memiliki ruang vertikal yang terlalu tinggi.
- `contentContainerStyle` tidak mengubah tinggi `ScrollView`.
- Style debugging diperlukan untuk menemukan sumber spacing.
- `ScrollView` horizontal digunakan untuk baris tombol atau chip.
- Daftar lagu/hasil pencarian di-render dengan `LegendList` atau `FlatList` dan perlu memilih `recycleItems`, `estimatedItemSize`, atau perilaku daur ulang baris.
- Muncul warning `[legend-list] recycleItems was not provided` atau baris daftar berkedip/berubah isi saat di-scroll.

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

## Daftar virtualized: LegendList

Proyek ini memakai `LegendList` dari `@legendapp/list/react-native` untuk daftar lagu (`src/app/(tabs)/index.tsx:103`) dan hasil pencarian (`src/app/(tabs)/explore.tsx:110`). API-nya drop-in dari `FlatList` (`data`/`keyExtractor`/`renderItem` sama), tetapi ada keputusan eksplisit yang wajib diambil:

1. **Selalu tulis `recycleItems` secara eksplisit.** Tanpa prop itu library memperingatkan `[legend-list] recycleItems was not provided` dan berperilaku default `false` (remount-on-reuse). Kedua daftar di proyek ini memakai `recycleItems` (`true`): daftar lagu di `src/app/(tabs)/index.tsx:107` dan hasil pencarian di `src/app/(tabs)/explore.tsx:113`.
2. **`recycleItems` hanya aman bila barisnya recycle-aware:**
   - Komponen baris di-`memo` murni berdasarkan props (mis. `RowItem` di `src/app/(tabs)/index.tsx`) agar perbandingan dangkal bekerja saat view dipakai ulang.
   - State lokal baris (mis. kegagalan gambar di `src/components/artwork.tsx`) wajib terkunci per-URI/data, bukan state bebas yang tertinggal dari item sebelumnya saat view didaur ulang.
   - Callback `renderItem` yang berupa closure inline baru pada setiap render tidak masalah selama props baris yang diteruskan ke komponen memo stabil; bila komponen baris membaca store/hook sendiri, pastikan nilai yang dibacanya memang per-item.
3. **Beri `estimatedItemSize`** yang mendekati tinggi baris aktual (mis. `72` untuk baris lagu di `src/app/(tabs)/index.tsx:109`) agar estimasi awal scroll dan posisi item tidak melompat.
4. Bila baris tidak dapat dibuat recycle-aware (state lokal kompleks per baris), pilih `recycleItems={false}` secara eksplisit — itu keputusan sadar dengan konsekuensi remount, bukan membiarkan default library yang memperingatkan.
5. `keyExtractor` tetap wajib stabil per item (`(t) => t.id`); `recycleItems` tidak menggantikan kunci yang benar.

```tsx
<LegendList
  data={daftarLagu}
  keyExtractor={(t) => t.id}
  recycleItems
  estimatedItemSize={72}
  renderItem={renderItem}
/>
```

## Batasan

- Jangan menambahkan warna debugging secara permanen.
- Jangan mengubah tinggi `ScrollView` dengan nilai tetap jika dapat menyebabkan konten terpotong.
- Sesuaikan spacing dengan ukuran teks dan padding aktual.
