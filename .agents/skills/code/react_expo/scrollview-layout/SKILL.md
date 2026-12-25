---
name: scrollview-layout
description: Gunakan saat menangani layout, spacing, dan debugging ScrollView dan daftar virtualized (LegendList/FlatList) pada React Native Expo, termasuk ScrollView horizontal, contentContainerStyle, style, flexGrow, recycleItems, pemeriksaan tinggi atau ruang kosong, arah gulir horizontal atau vertikal pada LegendList beserta jarak antar-itemnya melalui ItemSeparatorComponent, serta mempertahankan posisi gulir tiap daftar saat berpindah tab atas tanpa mencopot daftar, termasuk tombol atau baris daftar yang tidak merespons ketukan saat keyboard muncul pada layar pencarian, serta jarak tepi dan atas wadah daftar pada layar tab root agar baris daftar tidak menempel tepi dan atas layar.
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
- Pengguna berpindah antar tab atas dan posisi gulir tiap daftar diharapkan tetap, atau daftar terlihat kembali ke atas setiap tab diganti.
- Daftar `LegendList` perlu digulir menyamping (`horizontal`) atau dikembalikan vertikal, atau pengguna meminta jarak antar-item pada daftar virtualized tersebut.
- Tombol atau baris di dalam `LegendList` pada layar pencarian tidak merespons ketukan saat keyboard sedang muncul, atau keyboard perlu ditutup saat daftar diseret.
- Baris pertama daftar pada layar tab root menempel tepi samping atau atas layar karena jarak wadah daftar terlalu kecil atau tidak selaras dengan tab lain.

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
  contentContainerStyle={{
    flexDirection: 'row',
    alignItems: 'center',
    gap: 4,
    paddingVertical: 0,
  }}
>
  {items.map((item) => (
    <TouchableOpacity
      key={item}
      style={{ paddingVertical: 4, paddingHorizontal: 16 }}
    >
      <Text>{item}</Text>
    </TouchableOpacity>
  ))}
</ScrollView>
```

## Daftar virtualized: LegendList

Proyek ini memakai `LegendList` dari `@legendapp/list/react-native` untuk daftar lagu (`src/app/(tabs)/index.tsx:105`) dan hasil pencarian (`src/app/(tabs)/explore.tsx:267`). API-nya drop-in dari `FlatList` (`data`/`keyExtractor`/`renderItem` sama), tetapi ada keputusan eksplisit yang wajib diambil:

1. **Selalu tulis `recycleItems` secara eksplisit.** Tanpa prop itu library memperingatkan `[legend-list] recycleItems was not provided` dan berperilaku default `false` (remount-on-reuse). Daftar lagu di `src/app/(tabs)/index.tsx:109`, hasil pencarian di `src/app/(tabs)/explore.tsx:271`, dan daftar antrean di `src/app/(tabs)/explore.tsx:312` memakai `recycleItems` (`true`).
2. **`recycleItems` hanya aman bila barisnya recycle-aware:**
   - Komponen baris di-`memo` murni berdasarkan props (mis. `RowItem` di `src/app/(tabs)/index.tsx`) agar perbandingan dangkal bekerja saat view dipakai ulang.
   - State lokal baris (mis. kegagalan gambar di `src/components/artwork.tsx`) wajib terkunci per-URI/data, bukan state bebas yang tertinggal dari item sebelumnya saat view didaur ulang.
   - Callback `renderItem` yang berupa closure inline baru pada setiap render tidak masalah selama props baris yang diteruskan ke komponen memo stabil; bila komponen baris membaca store/hook sendiri, pastikan nilai yang dibacanya memang per-item.
3. **Beri `estimatedItemSize`** yang mendekati tinggi baris aktual (mis. `72` untuk baris lagu di `src/app/(tabs)/index.tsx:111`) agar estimasi awal scroll dan posisi item tidak melompat.
4. Bila baris tidak dapat dibuat recycle-aware (state lokal kompleks per baris), pilih `recycleItems={false}` secara eksplisit — itu keputusan sadar dengan konsekuensi remount, bukan membiarkan default library yang memperingatkan.
5. `keyExtractor` tetap wajib stabil per item (`(t) => t.id`); `recycleItems` tidak menggantikan kunci yang benar.
6. **Tetapkan perilaku ketukan saat keyboard muncul pada layar pencarian.** Secara bawaan penggulir memakai `keyboardShouldPersistTaps` senilai `never`: ketukan pertama saat keyboard terbuka dipakai menutup keyboard sehingga baris atau tombol di dalam daftar tidak menerima ketukan itu, dan gejala yang terlihat adalah tombol terasa tidak merespons pada tekanan pertama. Pada layar dengan input pencarian dan daftar hasil yang barisnya dapat ditekan, tulis `keyboardShouldPersistTaps="handled"` agar ketukan diteruskan ke baris atau tombol yang menanganinya, sedangkan ketukan pada area kosong tetap menutup keyboard; pasangkan dengan `keyboardDismissMode="on-drag"` agar keyboard tertutup saat daftar diseret. Nilai `"always"` hanya bila keyboard memang tidak boleh tertutup oleh ketukan mana pun. Kedua prop adalah prop bawaan `ScrollView` yang termasuk tipe `LegendListProps` pada versi terpasang (`@legendapp/list` 3.9.4 terverifikasi dari definisi tipenya), jadi periksa definisi tipe library terpasang sebelum menggunakannya pada versi lain. Perilaku ini hanya berlaku untuk tombol di dalam daftar; tombol di luar penggulir (mis. ikon di dalam kotak input) tidak terdampak dan tidak perlu diubah.
7. **Samakan jarak tepi wadah daftar antar-tab pada layar tab root.** Beri wadah pembungkus daftar `flex: 1`, `paddingHorizontal` dari token jarak yang sama dengan wadah daftar tab lain pada repo target, dan `paddingTop` dari token jarak kecil agar baris pertama tidak menempel ke area aman atas; daftarnya sendiri tetap `flex: 1`. Jangan memakai token jarak terkecil untuk tepi samping karena baris akan menempel tepi layar dan terlihat tidak selaras dengan tab lain. Periksa dulu nilai wadah tab lain yang sudah terpasang sebelum memilih token, dan jangan menebak nama atau nilai token repo target. Contoh terpasang sebagai bukti, bukan kewajiban nilai bagi repo lain: wadah daftar Beranda di `src/app/(tabs)/index.tsx:61` memakai `paddingHorizontal: Spacing.three` dan `paddingTop: Spacing.two`, mengikuti wadah daftar tab Cari di `src/app/(tabs)/cari.tsx:132` dan wadah tab Profil di `src/app/(tabs)/profil.tsx:229`, sedangkan pola umumnya adalah keselarasan nilai jarak antar-tab pada repo target.

```tsx
<LegendList
  data={daftarLagu}
  keyExtractor={(t) => t.id}
  recycleItems
  estimatedItemSize={72}
  renderItem={renderItem}
/>
```

### Arah gulir dan jarak antar-item pada LegendList

Arah gulir `LegendList` ditentukan oleh satu prop bawaan `ScrollView` bernama `horizontal`, bukan oleh gaya. Nilai bawaan tanpa prop itu adalah vertikal. Untuk menyampingkan daftar, tulis prop tunggal `horizontal` pada `LegendList`; untuk mengembalikannya vertikal, tulis `horizontal={false}` secara eksplisit agar maksud arahnya tidak lagi bergantung pada nilai bawaan. Kebutuhan menentukan selalu dimulai dari versi `@legendapp/list` yang terpasang di proyek dan definisi tipenya, bukan dari contoh versi lain.

Membalik arah bukan pekerjaan satu prop. Pada `LegendList` menyamping yang memuat kartu sebesar layar, tiga penyesuaian wajib menyertainya:

1. **Ukuran item dibalik sumbunya.** Kartu yang penuh selebar layar pada arah vertikal menjadi setinggi ruang daftar pada arah menyamping. Tinggi gambar diturunkan dari tinggi jendela lewat `useWindowDimensions` (misalnya separuhnya), lalu lebar gambarnya mengikuti rasio aspek yang sama dengan kartu, sehingga kartu yang sama tetap terisi penuh pada kedua arah. Nama properti resmi API `height` dan `width` dipertahankan apa adanya; hanya nama variabel lokalnya yang boleh dialiaskan ke bahasa Indonesia.
2. **`estimatedItemSize` menjadi perkiraan lebar item, bukan tinggi.** Hitung dari lebar gambar yang sama ditambah jarak pemisah bila pemisahnya dihitung sebagai bagian item; bila jaraknya berasal dari komponen pemisah, perkiraan lebar item cukup berisi lebar gambar polos karena pemisah tidak dihitung sebagai item oleh `LegendList`.
3. **Daftar menyamping tidak mengambil seluruh sisa ruang vertikal.** Gaya `flex: 1` yang sewajarnya dipakai daftar vertikal diganti dengan tinggi tetap sebesar tinggi gambar ditambah teks nomor di bawahnya, agar konten di atas daftar tidak terdorong keluar layar.

Jarak antar-item pada `LegendList` tidak ditulis sebagai prop `gap` langsung pada komponen daftar. Cara yang sah adalah komponen pemisah melalui `ItemSeparatorComponent`, yang dirender di antara dua item berurutan. Pada proyek ini pemisahnya memakai komponen bersama `SizedBox` dari submodule komponen bersama: `width` untuk daftar menyamping dan `height` untuk daftar vertikal, dengan nilai jarak mengikuti token `Spacing` yang sudah dipakai layar pemanggil. Pola vertikalnya sudah terpasang pada daftar Beranda, dan pola menyampingnya adalah kebalikannya:

```tsx
<LegendList
  horizontal
  data={daftarKoleksi}
  keyExtractor={(item) => item.id}
  recycleItems
  estimatedItemSize={perkiraanLebarItem}
  renderItem={({ item }) => <BarisKoleksi koleksi={item} />}
  ItemSeparatorComponent={() => <SizedBox width={Spacing.one} />}
/>
```

Bila daftar terlihat menyamping padahal prop `horizontal` tidak pernah ditulis di mana pun pada pemakainya, penyebabnya hampir pasti bukan prop gulirnya. Periksa tata letak barisnya: baris berbentuk baris mendatar dengan gambar kecil membuat daftar tampak menyamping meskipun gulirnya vertikal, dan perbaikannya adalah mengubah baris itu menjadi kolom vertikal, bukan mengutak-atik prop arah. Rasa gulir menyamping dan jarak antar-kartu di perangkat tetap harus dibuktikan langsung pada development build sebelum dianggap selesai.

### Mempertahankan posisi gulir antar tab atas

Bila layar mempunyai tab atas dan tiap tab menampilkan daftar virtualized yang posisinya harus bertahan saat berpindah tab, jangan memakai percabangan yang mencopot daftar tidak aktif. Percabangan seperti itu memasang ulang daftar tujuan dari atas sehingga offset gulirnya hilang. Pakai pola kedua panel tetap terpasang berikut:

1. **Bungkus semua panel dalam satu wadah yang mengisi sisa ruang.** Beri wadah `flex: 1` dan beri tiap panel posisi menumpuk penuh mengisi wadah, misalnya `position: 'absolute'` dengan `top: 0`, `right: 0`, `bottom: 0`, dan `left: 0` pada gaya panel.
2. **Sembunyikan panel tidak aktif dengan transparansi penuh, bukan dengan `display`.** Panel aktif tampil normal. Panel tidak aktif memakai `opacity: 0` untuk tetap berukuran penuh tetapi tidak terlihat, `pointerEvents: 'none'` agar sentuhan melewatinya, `accessibilityElementsHidden` bernilai `true`, dan `importantForAccessibility: 'no-hide-descendants'` agar daftar tersembunyi tidak terbaca oleh pembaca layar.
3. **Jangan memakai `display: 'none'` (atau bersembunyi dengan `display: 'flex'` lawan `display: 'none'`) untuk panel yang berisi `LegendList`.** Panel `display: 'none'` terukur berukuran nol. Pada versi terpasang `@legendapp/list` 3.9.4 jalur New Architecture menerapkan ukuran nol itu ke cache ukuran baris di `processContainerLayout`, sehingga total tinggi daftar menyusut dan posisi gulir runtuh saat panel disembunyikan lalu kembali, ditambah panel yang keluar dari aliran tata letak membuat tinggi panel aktif berubah setiap pindah tab. Issue resmi LegendApp/legend-list nomor 567 mencatat mekanisme subpohon `display: none` yang sama pada jalur web versi 3.6.0. Transparansi penuh menghindari keduanya karena komponen daftar dan penampil gulir native-nya tidak pernah dicopot dan ukurannya tidak pernah nol.
4. **Pindahkan keadaan kosong ke dalam daftar.** Keadaan kosong, misalnya antrean kosong, memakai `ListEmptyComponent` pada `LegendList` panel tersebut, bukan percabangan di luar daftar yang mencopot daftar saat data kosong lalu memasangnya lagi saat data terisi. Contoh terpasang ada pada daftar antrean Explore di `src/app/(tabs)/explore.tsx:313`.
5. **Beri tiap `LegendList` gaya `flex: 1` yang eksplisit** agar tingginya selalu mengisi panel menumpuknya, seperti pada `src/app/(tabs)/explore.tsx:268` dan `src/app/(tabs)/explore.tsx:309`.
6. **Pertahankan pendahulu pola ini hanya bila terpaksa.** Bila panel tetap terpasang terbukti bermasalah di perangkat, cadangan yang terverifikasi pada API terpasang adalah menyimpan offset terakhir tiap daftar dari peristiwa gulir lalu memulihkannya dengan `scrollToOffset` beranimasi mati, dengan pola panggilan yang sudah ada presedennya pada daftar Beranda di `src/app/(tabs)/index.tsx:60`. Cadangan ini lebih rumit dan bergantung pada estimasi tinggi baris, jadi hanya dipakai sesudah pola panel tetap terpasang terbukti bermasalah pada pengujian perangkat.
7. **Periksa prasyarat induk.** Pola ini hanya mempertahankan posisi selama layar induk tidak mencopot layar tersebut. Pada tab bawah Expo Router, `lazy: true` tanpa `unmountOnBlur` di `src/app/(tabs)/_layout.tsx:33` berarti layar tetap terpasang sesudah kunjungan pertama selama aplikasi berjalan, sedangkan mendorong layar baru di atas tab bawah tidak mencopot tab di bawahnya.

Contoh pola panel (disederhanakan dari Explore terpasang):

```tsx
<View style={gaya.wadahPanel}>
  <View
    pointerEvents={tabAktif === 'satu' ? 'auto' : 'none'}
    accessibilityElementsHidden={tabAktif !== 'satu'}
    importantForAccessibility={
      tabAktif === 'satu' ? 'auto' : 'no-hide-descendants'
    }
    style={[gaya.panel, tabAktif !== 'satu' ? gaya.panelNonaktif : undefined]}
  >
    <LegendList
      style={gaya.daftarIsiPanel}
      data={daftarSatu}
      keyExtractor={(t) => t.id}
      recycleItems
      renderItem={renderSatu}
    />
  </View>
  <View
    pointerEvents={tabAktif === 'dua' ? 'auto' : 'none'}
    accessibilityElementsHidden={tabAktif !== 'dua'}
    importantForAccessibility={
      tabAktif === 'dua' ? 'auto' : 'no-hide-descendants'
    }
    style={[gaya.panel, tabAktif !== 'dua' ? gaya.panelNonaktif : undefined]}
  >
    <LegendList
      style={gaya.daftarIsiPanel}
      data={daftarDua}
      keyExtractor={(t) => t.id}
      recycleItems
      ListEmptyComponent={<TeksKosong />}
      renderItem={renderDua}
    />
  </View>
</View>
```

dengan gaya panelnya `position: 'absolute'` dan keempat sisi bernilai `0`, `panelNonaktif` hanya berisi `opacity: 0`, dan `daftarIsiPanel` berisi `flex: 1`. Perilaku gulir perangkat untuk pola ini masih harus dibuktikan dengan uji bolak-balik tab pada development build, termasuk kemungkinan `onEndReached` terpicu dari daftar yang tersembunyi dan lompatan penampilan pertama yang mungkin membutuhkan `estimatedItemSize`.

## Batasan

- Jangan menambahkan warna debugging secara permanen.
- Jangan mengubah tinggi `ScrollView` dengan nilai tetap jika dapat menyebabkan konten terpotong.
- Sesuaikan spacing dengan ukuran teks dan padding aktual.
- Jangan menyembunyikan panel berisi `LegendList` dengan `display: 'none'` supaya posisi gulir bertahan; pakai transparansi penuh pada panel yang tetap terpasang penuh ukurannya.
