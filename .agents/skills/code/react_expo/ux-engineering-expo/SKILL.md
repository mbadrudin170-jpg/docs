---
name: ux-engineering-expo
description: Gunakan saat menerapkan prinsip pengalaman pengguna pada React Native Expo, termasuk hierarki layar, token tema dan jarak, area sentuh, aksesibilitas komponen, formulir, umpan balik, dan peninjauan antarmuka dengan komponen bersama repository.
---

# UX Engineering Expo

## Tujuan

Menerapkan prinsip `ux-engineering` lapis global pada semua repository React Native Expo dengan token, komponen bersama, dan properti yang benar-benar ada pada repository target. Skill ini berada di folder `react_expo` sebagai pasangan lapis globalnya, dan wajib dimuat bersama pasangannya di folder `global`; bila hanya satu yang dimuat, muat pasangannya terlebih dahulu. Skill ini tidak memiliki prinsip sendiri dan tidak melonggarkan prinsip global. Norma ditulis dengan nama generik (komponen teks bertema, hook tema, token jarak, komponen input, indikator proses, dialog konfirmasi); nama komponen atau path khusus satu repository hanya disebut sebagai contoh terpasang yang dilabeli jelas dan bukan syarat bagi repository Expo lain.

## Pemetaan prinsip global ke pola Expo

| Prinsip global                  | Penerapan Expo pada semua repository                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Hierarki dan satu aksi utama    | Teks memakai komponen teks bertema repository dengan tipe sesuai peran (mis. judul, subjudul, isi, kecil); jangan menambah skala huruf baru di layar. Contoh pola terpasang: `ThemedText` dengan tipe `title`, `caption`, `default`, `small`, `smallBold` di `shared_react_native/src/componen/themed-text.tsx:7`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| Warna konsisten                 | Warna teks dan permukaan berasal dari hook tema repository atau prop warna tema pada komponen teks repository; awalan hex baru di layar hanya untuk warna khusus yang beralasan tertulis. Contoh pola terpasang: `useTheme()` di `shared_react_native/src/tema/use-theme.ts:12` dan prop `themeColor` pada `ThemedText`.                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Jarak konsisten                 | `gap`, `padding`, dan `margin` memakai token jarak yang sudah disediakan repository. Ukuran ikon, ketebalan batas, dan rasio aspek bukan jarak dan tetap boleh memakai angka langsung. Contoh pola terpasang: token `Spacing` di `shared_react_native/src/tema/theme.ts:52`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| Area sentuh minimum 44          | Tinggi atau lebar efektif tombol minimal 44 unit layar melalui isi tombol atau `hitSlop`. Tambahan `hitSlop` sebesar token jarak terkecil saja tidak memenuhi untuk tombol ikon kecil; tambahkan isi area sentuh atau `hitSlop` yang cukup.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| Nama aksesibilitas kontrol ikon | Dilarang menambahkan properti aksesibilitas baru ke kode, termasuk `accessibilityLabel`, `accessibilityRole`, `accessibilityState`, dan `accessibilityElementsHidden`, pada komponen mana pun. Kode baru memakai teks dan ikon yang terlihat apa adanya; properti aksesibilitas yang sudah terpasang sebelum norma ini tidak diubah hanya demi norma ini, dan penghapusannya mengikuti permintaan eksplisit pengguna pada titik tersebut. Contoh kode terpasang lama yang masih memasang properti aksesibilitas bukan pola untuk ditiru pada kode baru.                                                                                                                                                                                                                              |
| Formulir berlabel               | Kolom memakai komponen input repository yang mendukung label; untuk kolom penting label wajib terisi, tetap terlihat, dan terhubung ke elemen input asli. Placeholder bukan pengganti label, dan pesan galat ditempatkan dekat kolomnya. Prop penautan aksesibilitas seperti `accessibilityLabelledBy` tidak ditambahkan pada kode baru sesuai larangan pada baris Nama aksesibilitas kontrol ikon di atas; label visual yang terlihat tetap dipasang apa adanya. Contoh pola terpasang: `InputTeks` dari `shared_react_native/src/componen/input-text/input-teks.tsx:29` dengan `label` opsional pada `shared_react_native/src/componen/input-text/input-teks.tsx:21` dan sisa prop diteruskan ke `TextInput` pada `shared_react_native/src/componen/input-text/input-teks.tsx:71`. |
| Umpan balik proses              | Proses memakai indikator proses bersama repository bila sudah tersedia; jangan membuat spinner lokal baru bila komponen bersama sudah ada. Contoh pola terpasang: komponen `Loading` dengan peran aksesibilitas `progressbar` pada `shared_react_native/src/componen/loading/loading.tsx:51`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| Aksi berisiko                   | Aksi destruktif melewati dialog konfirmasi bersama repository bila tersedia, dengan peran destruktif yang dapat dibedakan dari batal dan baik, termasuk cara menutup dialog dan tombol kembali Android. Contoh pola terpasang: `DialogKonfirmasi` dengan peran `destructive` pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:14` dan penanganan tombol kembali pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:128`.                                                                                                                                                                                                                                                                                                                           |
| Tahan teks membesar             | Hindari tinggi tetap dan `numberOfLines` yang memotong isi penting; komponen tidak boleh mengunci tinggi teks secara kaku.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |

## Memilih sebaran jarak anak pada baris statistik

Bila baris selebar layar memuat beberapa kolom yang peranannya setara, misalnya rating, ukuran, dan jumlah unduhan, pilihan `justifyContent` menentukan apakah anak terlihat terlalu jauh atau terlalu rapat, bukan hanya nilai `gap`. Pilih pola sebarannya secara sadar menurut maksud tampilannya:

- Pola tepi dengan `space-between` menempelkan anak pertama dan terakhir ke tepi dalam padding, lalu membagi ruang tersisa hanya di antara anak. Pola ini cocok bila tepi memang dimaksudkan terisi, tetapi pada baris statistik mudah membuat jarak antar anak terlihat terlalu jauh.
- Pola gugus dengan `flex-start` atau `center` ditambah `gap` token mengelompokkan anak sebagai satu kelompok, cocok bila kelompok harus mulai dari awal atau tengah baris. Pada baris statistik yang diharapkan menyebar selebar layar, pola ini dapat terlihat terlalu rapat dan menyisakan ruang kosong besar di sisi lain.
- Pola rata dengan `space-evenly` membagi ruang tersisa secara rata sebelum anak pertama, antar anak, dan sesudah anak terakhir, dengan `gap` token sebagai jarak minimum. Pola ini adalah pilihan tengah untuk statistik setara: tidak menempel ke tepi, tidak mengelompok rapat, tetapi tetap menyebar merata selebar baris.

Pola umumnya: tetapkan `gap` dari token jarak repository sebagai minimum, gunakan `space-evenly` bila anak yang setara diharapkan menyebar rata, dan biarkan padding menentukan jarak ke tepi. Contoh terpasang sebagai bukti, bukan syarat bagi repository lain: gaya `barStatistik` di `src/app/detail-apk.tsx:521` memakai `gap: Spacing.five` dan `justifyContent: 'space-evenly'`, dengan nilai token `Spacing` terdefinisi di `shared_react_native/src/tema/theme.ts:52`, sedangkan komponen `Row` bersama secara asal memakai `flex-start` di `shared_react_native/src/componen/row.tsx:25`. Urutan percobaan pada contoh terpasang itu adalah bukti konteks setempat: pola tepi dinilai terlalu jauh, pola gugus dengan jarak minimum yang sama dinilai terlalu rapat, lalu pola rata dipilih sesudahnya dan lolos pemeriksaan statis. Urutan itu bukan jaminan bahwa pola rata selalu pas di semua lebar layar. Pada wadah sangat lebar sebaran tetap mengikuti lebar wadah, jadi batasi lebar baris atau kembali ke pola gugus bila hasilnya terlihat terlalu jauh; bila isi anak panjang sebaliknya ruang sebar menyusut sampai `gap` minimum, jadi periksa teks panjang tidak berhimpit atau meluap keluar baris.

## Memilih ikon penunjuk lanjut dari kata bentuk

Deskripsi bentuk ikon dalam bahasa Indonesia sering ambigu karena beberapa glyph Ionicons sama-sama bisa disebut segitiga. Bila pengguna hanya menyebut bentuknya (misalnya segitiga kanan atau segitiga tidak penuh) tanpa nama glyph, jangan menebak satu nama: konfirmasi dulu bentuk persisnya di antara dua garis membentuk sudut, segitiga kecil terisi, segitiga kecil garis tepi, atau segitiga besar garis tepi. Tabel padanan berikut berlaku untuk repository Expo yang memakai Ionicons dari `@expo/vector-icons` versi terpasangnya; periksa ulang nama pada definisi tipe paket bila versinya berubah.

| Kata bentuk yang dipakai pengguna                 | Nama glyph Ionicons     | Bentuk                                             | Pemakaian yang tepat                                                                                   |
| ------------------------------------------------- | ----------------------- | -------------------------------------------------- | ------------------------------------------------------------------------------------------------------ |
| cuma dua garis menghadap kanan, tanda sudut kanan | `chevron-forward`       | Dua garis membentuk sudut menghadap kanan          | Penanda lanjut pada baris navigasi di dalam aplikasi, misalnya baris profil dan pengaturan             |
| segitiga kanan terisi penuh                       | `caret-forward`         | Segitiga kecil terisi penuh menghadap kanan        | Penanda pemuaian kecil; hindari untuk baris navigasi biasa karena mudah terbaca sebagai tombol putar   |
| segitiga kanan tidak penuh, segitiga garis kecil  | `caret-forward-outline` | Segitiga kecil hanya garis tepinya menghadap kanan | Penanda pemuaian kecil bergaya garis                                                                   |
| segitiga putar garis besar                        | `play-outline`          | Segitiga besar hanya garis tepinya menghadap kanan | Kontrol putar atau media, bukan penanda lanjut baris                                                   |
| panah serong keluar dari kotak                    | `arrow-up-right-box`    | Panah ke kanan atas keluar dari kotak              | Membuka tujuan di luar aplikasi atau tautan eksternal; jangan dipakai untuk navigasi di dalam aplikasi |

Aturan ringkasnya: baris yang membawa pengguna ke halaman lain di dalam aplikasi memakai `chevron-forward` sebagai penanda lanjut, sedangkan `arrow-up-right-box` dicadangkan untuk makna keluar aplikasi. Ikon penanda lanjut tetap dekoratif: tidak ada properti aksesibilitas baru yang ditambahkan padanya maupun pada kontrol induknya sesuai larangan pada baris Nama aksesibilitas kontrol ikon di atas, dan area sentuhnya mengikuti kontrol induk tersebut.

## Logo merek berwarna pada tombol masuk pihak ketiga

Bila tombol masuk atau mendaftar memakai identitas layanan pihak ketiga yang logonya resmi berwarna, ikon satu warna tidak cukup untuk menandai layanan itu secara langsung. Pada React Native Expo, gambar logo resmi berwarna itu sebagai vektor SVG lewat `react-native-svg` yang sudah terpasang pada repository target; jangan menambah paket SVG atau ikon baru tanpa persetujuan eksplisit pengguna. Logo merek resmi adalah pengecualian terhadap penyeragaman ikon fungsional ke Ionicons: penyeragaman itu berlaku untuk ikon fungsional, sedangkan logo merek wajib mempertahankan warna resminya dan tidak diwarnai ulang dengan warna tema. Jangan mengganti logo merek berwarna menjadi glyph satu warna dari Ionicons, misalnya `logo-google` dengan `color` dari tema.

Pola umumnya: buat komponen kecil khusus logo tersebut, gambar dengan `viewBox` berukuran `24` kali `24` dan jalur resmi empat warna, lalu pasang di dalam `Pressable` induk. Untuk logo huruf G Google, empat warna resminya adalah biru `#4285F4`, hijau `#34A853`, kuning `#FBBC05`, dan merah `#EA4335`. Jangan mengetik jalur logo dari ingatan; salin jalur tersebut dari sumber logo resmi, lalu sesuaikan hanya bagian yang tidak didukung pustaka SVG yang terpasang pada repository target.

```tsx
export function IkonGoogleBerwarna() {
  return (
    <Svg height={20} viewBox="0 0 24 24" width={20}>
      <Path
        d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z"
        fill="#4285F4"
      />
      <Path
        d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z"
        fill="#34A853"
      />
      <Path
        d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l2.85-2.22.81-.62z"
        fill="#FBBC05"
      />
      <Path
        d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z"
        fill="#EA4335"
      />
    </Svg>
  );
}
```

Ikon logo itu dekoratif: pasang ikonnya langsung di dalam `Pressable` induk bersama teks tindakan yang terlihat, misalnya teks masuk dengan layanan tersebut; jangan menambahkan properti aksesibilitas apa pun pada induk maupun pada ikonnya. Jangan membungkus ikon logo dengan `View` penyembunyi aksesibilitas pada kode baru, sesuai larangan menambahkan properti aksesibilitas pada baris tabel Nama aksesibilitas kontrol ikon di atas. Pada `Pressable` induk, jajarkan ikon dan teks secara mendatar dengan `flexDirection` baris mendatar, `gap` memakai token jarak repository, dan tinggi efektif tetap memenuhi minimum area sentuh; ukuran ikon berupa angka langsung tetap boleh karena ukuran ikon bukan jarak. Contoh terpasang sebagai bukti, bukan syarat bagi repository lain: komponen `IkonGoogleBerwarna` di `shared_react_native/src/componen/svg/ikon-google-berwarna.tsx:5`, pemasangannya langsung di dalam tombol induk di `src/app/login.tsx:317`, tombol induknya di `src/app/login.tsx:304`, dan gaya tombolnya di `src/app/login.tsx:331`. Contoh terpasang itu terverifikasi lewat gerbang statis repository dan tes layar login, sedangkan tampilan akhirnya di perangkat tetap menunggu bukti perangkat dan tidak cukup dibuktikan hanya dari pemeriksaan statis.

## Larangan menambahkan properti aksesibilitas ke kode baru

Norma barunya adalah larangan: kode baru dilarang menambahkan properti aksesibilitas apa pun, termasuk `accessibilityLabel`, `accessibilityRole`, `accessibilityState`, `accessibilityElementsHidden`, `importantForAccessibility`, dan `accessibilityLabelledBy`, pada komponen mana pun, baik `Pressable`, `Image`, `View`, maupun komponen lain. Larangan ini berlaku juga untuk `Pressable` ikon-saja; tombol seperti itu ditulis dengan ikon dan teks terlihat yang sudah ada, atau dibiarkan hanya dengan ikonnya, tanpa label aksesibilitas baru. Alasan yang dicatat apa adanya adalah keputusan pengguna: jangan ada aksesibilitas yang ditambahkan ke kode.

Batasnya: properti aksesibilitas yang sudah terpasang pada kode lama tidak wajib dihapus hanya karena norma ini, dan tidak boleh dihapus tanpa permintaan eksplisit pengguna pada titik tersebut; penghapusannya mengikuti bagian Penghapusan `accessibilityState` atas permintaan eksplisit pengguna untuk properti keadaan, dan pola penghapusan label pada `Pressable` berteks yang sudah terverifikasi pada contoh terpasang di bawah tetap menjadi preseden untuk titik yang diminta pengguna. Norma larangan ini bertentangan dengan prinsip 3 pada skill global `ux-engineering` yang mewajibkan nama aksesibilitas pada tombol ikon-saja; konfliknya dilaporkan kepada pengguna dan tidak disembunyikan, sesuai aturan bahwa skill Expo tidak melonggarkan prinsip global secara diam-diam.

```tsx
<Pressable onPress={tanganiTekan}>
  <ThemedText>{teksTindakan}</ThemedText>
</Pressable>
```

Contoh terpasang sebagai bukti untuk pola penghapusan atas permintaan eksplisit pengguna, bukan syarat bagi repository lain: tombol Pengaturan di `src/app/(tabs)/profil.tsx:160` tanpa `accessibilityLabel`, dengan teks terlihat dari `{labelPengaturan}` di `src/app/(tabs)/profil.tsx:170`; penyesuaian tesnya memakai `cariTombolDenganTeks` di `test/profil.test.tsx:172` dan dipakai pada `test/profil.test.tsx:198` dan `test/profil.test.tsx:218`. Penghapusan itu dilakukan atas permintaan eksplisit pengguna dan terverifikasi secara statis serta lewat tes profil pada saat diterapkan, tetapi perilaku pembaca layar di perangkat belum terverifikasi. Tes untuk kode baru mengikuti bentuk yang sama: temukan tombol lewat penangan tekan berupa fungsi dan teks terlihat pada anaknya, bukan lewat properti aksesibilitas.

## Penghapusan `accessibilityState` atas permintaan eksplisit pengguna

`accessibilityState` adalah properti aksesibilitas tambahan pada kontrol yang melaporkan keadaan seperti terpilih, nonaktif, atau tertekan kepada pembaca layar. Menghapus seluruh properti itu adalah pengecualian atas permintaan eksplisit pengguna dan bukan pola baku baru: norma umumnya tetap memasang keadaan aksesibilitas yang benar bila layar memang perlu memberi tahu pembaca layar tentang keadaan terpilih atau nonaktif. Bila pengguna secara eksplisit meminta penghapusan di seluruh aplikasi atau pada titik tertentu, hapus hanya baris `accessibilityState` dan pertahankan `disabled`, penangan tekan, peran aksesibilitas, gaya visual keadaan, dan teks terlihat, sehingga perilaku ketuk dan tampilan tidak berubah; laporkan konfliknya dengan prinsip global dan jangan mengklaim pembaca layar tetap menerima keadaan yang sama tanpa bukti perangkat. Tes tidak boleh lagi mencari `accessibilityState`; untuk keadaan nonaktif periksa `props.disabled`, untuk keadaan terpilih periksa gaya visual yang benar-benar terpasang, dan temukan elemen lewat teks anak yang terlihat tepat, bukan lewat label aksesibilitas yang memang tidak dipasang. Contoh terpasang sebagai bukti dan bukan syarat bagi repository lain: baris `accessibilityState` pada chip satuan, tombol Tambah Foto, dan tombol Simpan di formulir terpasang dihapus dan tombol Simpan kini hanya mempertahankan `disabled` di `src/app/form-apk.tsx:325`, tombol Tambah Foto mempertahankan `disabled` di `src/app/form-apk.tsx:290`, serta tombol Simpan profil mempertahankan `disabled` di `src/app/ubah-profil.tsx:84`; tesnya kini mencari tombol Simpan lewat `cariElemenBerteksTepat` di `test/form-apk.test.tsx:203`, memakainya di `test/form-apk.test.tsx:250`, dan memeriksa `props.disabled` di `test/form-apk.test.tsx:254`, sedangkan tes pengaturan mencari nilai mode mentah `light`, `dark`, dan `auto` lewat `cariElemenBerteksTepat` di `test/pengaturan.test.tsx:106` dan memeriksa latar terpilih `#F0F0F3` lewat `punyaLatarTerpilih` di `test/pengaturan.test.tsx:129`. Bila komponen bersama yang di-mock pada tes tidak pernah memasang label aksesibilitas, pencarian berdasarkan label pada tes lama memang akan gagal sebelum perubahan; perbaiki pencarian tes ke teks anak dan gaya visual yang nyata, bukan mengarang label pada mock. Perilaku pembaca layar sesudah penghapusan hanya boleh dinyatakan setelah dibuktikan pada perangkat.

## Mengganti galat inline di formulir menjadi toast

Toast adalah pesan singkat yang melayang sesaat di atas layar untuk memberi tahu berhasil atau gagal tanpa mengubah isi layar. Galat inline adalah teks galat yang digambar di dalam formulir, biasanya dari state khusus seperti `galat` dan `setGalat`. Norma umumnya tetap menempatkan pesan galat dekat kolomnya pada skill global; mengganti galat inline menjadi toast sah dipakai bila pengguna secara eksplisit meminta atau repository target menetapkan konvensi toast bersama untuk kegagalan simpan, dan konfliknya dengan prinsip global wajib dilaporkan. Bila pola itu diminta, hapus state galat, render teks galat inline, dan pengosongan state pada handler yang tidak lagi relevan; pada cabang yang melaporkan ke pemanggil, pertahankan log lama dan urutan keluar lebih awal, lalu panggil action toast bersama yang sesuai dengan teks pesan persis sama seperti sebelumnya. Nama action tidak boleh dikarang: baca store toast yang benar-benar terpasang dan pakai selektor action yang ada pada repository target. Contoh terpasang sebagai bukti dan bukan syarat bagi repository lain: selektor `tampilkanGagal` diambil dari store toast bersama di `src/app/form-apk.tsx:42` mengikuti pola yang sama di `src/app/ubah-profil.tsx:27`; cabang Application ID terpakai menampilkan `tampilkanGagal('Application ID sudah dipakai.')` di `src/app/form-apk.tsx:160`, cabang gagal simpan menampilkan `tampilkanGagal('Gagal menyimpan APK. Silakan coba lagi.')` di `src/app/form-apk.tsx:184` sesudah log error yang sama, dan cabang berhasil tetap lewat `tampilkanSukses` di `src/app/form-apk.tsx:203`. Pengujian yang memakai mock store toast wajib selaras dengan bentuk store target: bila selektor baru dipakai layar, mock pada tes perlu menyediakan action dengan nama yang sama, dan cabang galat yang belum diberi tes khusus tidak boleh diklaim sudah teruji hanya karena tes layar lain lulus.

## Input gambar dari lokal melalui pemilih gambar

Bila kolom formulir meminta gambar profil atau serupa, jangan memaksa pengguna mengetik URL gambar secara manual. Gunakan pemilih gambar lokal lewat `expo-image-picker` sehingga pengguna memilih berkas gambar dari galeri perangkat. Komponen input teks untuk URL gambar diganti dengan tombol pemilih yang membuka galeri, pratinjau gambar yang sudah dipilih, dan tombol hapus untuk mengosongkan pilihan.

Pola penerapan:

1. Impor `expo-image-picker` dan `expo-image` pada layar target.
2. Buat fungsi async yang meminta izin galeri lewat `ImagePicker.requestMediaLibraryPermissionsAsync()`; bila tidak diizinkan, tampilkan toast gagal dan hentikan.
3. Buka pemilih galeri lewat `ImagePicker.launchImageLibraryAsync()` dengan `allowsMultipleSelection: false` dan `mediaTypes: ['images']`.
4. Bila hasil tidak dibatalkan, ambil `uri` dari aset pertama dan simpan ke state gambar.
5. Tampilkan pratinjau gambar lewat `Image` dari `expo-image` dengan `contentFit="cover"` saat state gambar tidak kosong, disertai tombol hapus yang mengosongkan state.
6. Gunakan toast bersama (`tampilkanGagal` dari store toast) untuk umpan balik izin ditolak atau gagal memilih gambar, dengan teks pesan persis sama seperti sebelumnya.
7. Catat log diagnostik menggunakan logger bersama `log` dengan object shorthand berisi variabel asli (`izinGaleri`, `dibatalkan`, `pesanKesalahan`); jangan cetak objek `Error` utuh atau path gambar penuh.

Contoh terpasang sebagai bukti, bukan syarat bagi repository lain: layar `src/app/ubah-profil.tsx` mengganti `InputTeks` label "URL gambar (opsional)" dengan `View` berisi pratinjau gambar dan tombol "Pilih gambar dari lokal" lewat fungsi `pilihGambarDariLokal` pada baris 65–94, pratinjau `Image` pada baris 116–120, tombol hapus pada baris 121–128, dan tombol pemilih pada baris 131–144. Log baru mencatat `izinGaleri`, `dibatalkan`, dan `pesanKesalahan` tanpa mengubah log lama yang ada. Penerapan ini terverifikasi lewat Prettier, ESLint, dan `npx tsc --noEmit` pada berkas yang diubah, sedangkan pemilihan gambar nyata di perangkat belum terverifikasi karena `expo-image-picker` adalah modul native yang membutuhkan APK baru.

## Memusatkan kelompok tombol dan membedakan warna latarnya

Bila beberapa tombol aksi berjejer dalam satu kelompok, tentukan posisi kelompok dan lebar tiap tombol secara sadar sebelum menulis gayanya; jangan membiarkan keduanya mengikuti nilai bawaan wadah tanpa diperiksa.

- Posisi kelompok: `justifyContent` wadah menentukan tempat kelompok pada sumbu utama wadah. Pada wadah kolom, nilai `center` memusatkan kelompok secara vertikal di layar, sedangkan nilai awal dan akhir menempelkannya ke atas atau ke bawah.
- Lebar tombol: perataan silang wadah menentukan lebar tiap tombol. Nilai `center` membuat lebar tombol mengikuti isi teksnya, sehingga tombol berteks pendek tampak lebih sempit daripada tombol berteks panjang. Nilai `stretch` membuat semua tombol sama lebar selebar area dalam wadah dikurangi padding wadah. Pilih `stretch` bila semua tombol harus sama lebar; jangan mempertahankan lebar mengikuti teks lalu mengharap lebarnya menjadi sama dengan sendirinya.
- Teks di dalam tombol dipusatkan sendiri lewat perataan isi tombol. Teks yang sudah di tengah tidak berarti tombolnya sendiri sudah berada di tengah atau sama lebar, jadi keputusan lebar tombol dan perataan teksnya dicatat terpisah.

Bila wadah bersama pada repository target menerima prop `style` dari pemanggil dan menggabungkannya sesudah gaya bakunya, terapkan perataan kelompok, jarak antar tombol, dan padding tepi lewat gaya wadah itu. Jangan membungkus kelompok dengan wadah baru hanya untuk memusatkannya sebelum memeriksa kontrak komponen bersama target; bungkusan baru hanya diperlukan bila wadah bersama tidak menerima gaya pemanggil atau kontraknya tidak mendukung pemusatan itu.

Warna latar tiap tombol dibedakan menurut makna aksinya, bukan sekadar berbeda-beda:

- Aksi utama atau penambahan memakai warna penegas yang sudah dipakai repository target untuk tombol baik bila tersedia. Aksi destruktif memakai warna destruktif yang sudah terpasang pada repository target. Aksi netral tetap memakai token permukaan tema dengan warna teks tema bakunya.
- Bila token tema repository tidak menyediakan warna untuk peran itu, tetapkan satu konstanta lokal bernama bahasa Indonesia untuk tiap warna khusus, dan ikat konstanta itu pada data tombolnya. Jangan mengarang nama token tema yang tidak ada, dan jangan menulis nilai warna yang sama berulang secara inline pada tiap tombol. Bila repository target sudah memiliki konstanta warna sejenis, samakan nilainya dengan konstanta terpasang itu daripada mengetik nilai baru dari ingatan.
- Teks di atas latar berwarna memakai konstanta warna teks terang yang kontras pada kedua mode tema. Jangan memakai warna teks tema apa adanya di atas latar berwarna, karena pada satu mode tema warna itu dapat menjadi gelap dan kontrasnya jatuh. Tombol netral yang latarnya berasal dari token tema tetap memakai warna teks tema bakunya.
- Pembedaan warna hanya penguat makna label yang terlihat. Aksi yang merusak data tetap wajib melewati konfirmasi sesuai baris Aksi berisiko pada tabel pemetaan di atas dan tidak boleh dibedakan hanya lewat warna. Keadaan ditekan dibedakan lewat gaya ditekan pada tombol, misalnya opacity, tanpa mengganti warna latar per tombol.

Bentuk datanya mengikat warna pada tombolnya sendiri, bukan pada urutan render:

```tsx
const WARNA_AKSI_UTAMA = '#3c87f7';
const WARNA_AKSI_BERISIKO = '#FF3B30';
const WARNA_TEKS_TERANG = '#ffffff';

const daftarTombol: { teks: string; warnaLatar?: string }[] = [
  { teks: 'Tambah semua', warnaLatar: WARNA_AKSI_UTAMA },
  { teks: 'Hapus semua', warnaLatar: WARNA_AKSI_BERISIKO },
  { teks: 'Reset' },
];
```

Pada rendernya, latar tombol memakai warna dari datanya dengan token permukaan tema sebagai cadangan untuk tombol netral, dan teks terang hanya dipakai bila tombol itu memiliki warna latar khusus:

```tsx
<Pressable
  style={({ pressed }) => [
    gaya.tombol,
    { backgroundColor: tombol.warnaLatar ?? tema.backgroundSelected },
    pressed ? gaya.tombolDitekan : undefined,
  ]}
>
  <ThemedText
    style={
      tombol.warnaLatar !== undefined ? { color: WARNA_TEKS_TERANG } : undefined
    }
  >
    {tombol.teks}
  </ThemedText>
</Pressable>
```

Contoh terpasang sebagai bukti, bukan syarat bagi repository lain: daftar tombolnya yang mengikat konstanta biru dan merah pada tiap label berada di `shared_react_native/src/dummy/dummy-screen.tsx:12` dengan konstanta warnanya di `shared_react_native/src/dummy/dummy-screen.tsx:8`; latar per tombol dipilih dengan cadangan token `backgroundSelected` untuk tombol netral di `shared_react_native/src/dummy/dummy-screen.tsx:44` dan teks terangnya pada tombol berwarna di `shared_react_native/src/dummy/dummy-screen.tsx:51`, dengan nilai biru dan merah yang sama dengan konstanta tombol baik dan destruktif dialog di `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:37` dan `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:36`. Gaya wadahnya di `shared_react_native/src/dummy/dummy-screen.tsx:65` memakai `stretch` dan padding tepi token jarak sehingga semua tombol sama lebar selebar area dalam, serta `center` pada sumbu utama sehingga kelompoknya berada di tengah vertikal, sedangkan teks tiap tombol dipusatkan sendiri di `shared_react_native/src/dummy/dummy-screen.tsx:72`. Wadah bersama yang menerima gaya pemanggil sesudah gaya bakunya terlihat pada gabungan style di `shared_react_native/src/componen/safe-area.tsx:31`. Penerapan contoh itu terverifikasi lewat pemeriksaan format, lint, dan tipe pada saat diterapkan, sedangkan tampilan akhirnya di perangkat belum terverifikasi dan nilai token atau nama komponennya tidak wajib diikuti repository Expo lain.

## Membedakan handler tombol yang digambar dari daftar data

Bila beberapa tombol digambar dari satu daftar data yang sama dan semuanya meneruskan satu prop handler yang sama tanpa keterangan, pemanggil tidak dapat membedakan tombol mana yang ditekan. Pola berikut berlaku bila tombol-tombol itu digambar dengan `map` dari daftar data pada komponen yang sama.

- Teruskan identitas tombol: prop handler menerima identitas tombol yang ditekan sebagai parameter, bukan fungsi tanpa parameter untuk semua tombol. Tiap item membuat handlernya sendiri di dalam pemetaan data yang menangkap identitas item itu, lalu memanggil handler induk dengan identitas tersebut. Jangan meneruskan handler induk apa adanya ke semua item lalu mengharap pemanggil tahu item mana yang ditekan.
- Satu sumber identitas per item: ambil identitas item menjadi variabel sendiri sebelum handler item dibuat, lalu pakai variabel itu untuk kunci item, teks terlihat, dan argumen handler, agar semuanya tidak mungkin berbeda sumber.
- Handler induk opsional: bila prop handler tidak dikirim pemanggil, tombol tetap boleh ditekan tanpa efek ke pemanggil; pemanggilannya memakai pemanggilan opsional hanya pada titik penerusan ke handler induk. Bentuk pencatatan pada titik penerusan dan pada titik cabang pemanggil mengikuti aturan skill pemilik log pada repository target; bagian ini tidak menerbitkan ulang rumusan log tersebut.
- Cabang pemanggil: pemanggil membedakan identitas dengan membandingkan identitas terhadap label atau identitas tiap aksi dan menjalankan cabang masing-masing dengan keluar dari fungsi lebih awal. Jalur untuk identitas di luar daftar wajib tetap ada sebagai pengaman, agar handler tidak berakhir diam-diam tanpa hasil bila identitas berubah.
- Batasan identitas: identitas berupa teks terlihat mengikat pemanggil pada bunyi labelnya; mengganti teks label, termasuk lokalisasi, tanpa mengganti identitas dapat memutus cabang pemanggil secara diam-diam. Bila label dapat berubah atau dilokalisasi, simpan identitas stabil yang terpisah dari teks terlihat pada data tombol dan teruskan identitas stabil itu. Pola teks sebagai identitas hanya layak bila labelnya adalah label aksi tetap pada daftar yang sama dan perubahannya ikut meninjau cabang pemanggil.

Bentuk penerusannya pada komponen daftar:

```tsx
{
  daftarTombol.map((tombol) => {
    const teks = tombol.teks;
    const tanganiTekanTombol = () => {
      log.info({ teks, punyaOnPress });
      onPress?.(teks);
    };
    return (
      <Pressable onPress={tanganiTekanTombol}>
        <ThemedText>{teks}</ThemedText>
      </Pressable>
    );
  });
}
```

Bentuk cabang pemanggilnya menurunkan satu variabel pembeda untuk tiap aksi sebelum titik pencatatannya, sesuai aturan pemilik log:

```tsx
function tanganiTekanTombol(teks: string) {
  const tambahSemua = teks === 'Tambah semua';
  const hapusSemua = teks === 'Hapus semua';
  const reset = teks === 'Reset';
  const tidakDikenal = !tambahSemua && !hapusSemua && !reset;

  if (tambahSemua) {
    log.info({ teks, tambahSemua });
    return;
  }
  if (hapusSemua) {
    log.info({ teks, hapusSemua });
    return;
  }
  if (reset) {
    log.info({ teks, reset });
    return;
  }
  log.info({ teks, tidakDikenal });
}
```

Contoh terpasang sebagai bukti, bukan syarat bagi repository lain: prop handlernya menerima teks tombol di `shared_react_native/src/dummy/dummy-screen.tsx:19`; handler per tombolnya dibuat dari variabel teks item di `shared_react_native/src/dummy/dummy-screen.tsx:31`, mencatat label dan ketersediaan handler di `shared_react_native/src/dummy/dummy-screen.tsx:33`, lalu meneruskannya ke handler induk di `shared_react_native/src/dummy/dummy-screen.tsx:34` dan memasangnya pada tombolnya di `shared_react_native/src/dummy/dummy-screen.tsx:41`. Pemanggilnya menurunkan variabel pembeda tiap aksi di `src/app/dummy.tsx:5`, menjalankan cabangnya dengan pencatatannya masing-masing di `src/app/dummy.tsx:11`, `src/app/dummy.tsx:15`, dan `src/app/dummy.tsx:19`, memakai pengaman identitas tidak dikenal di `src/app/dummy.tsx:22`, dan memasang handler itu di `src/app/dummy.tsx:26`. Penerapan contoh itu terverifikasi lewat pemeriksaan format, lint, dan tipe pada saat diterapkan, sedangkan perilaku tekannya di perangkat belum terverifikasi. Pola teks sebagai identitas pada contoh itu hanya berlaku karena label aksinya tetap pada daftar yang sama; repository lain dengan label yang dapat berubah wajib memakai identitas stabil terpisah seperti batasan di atas.

## Langkah

1. Muat `ux-engineering` lapis global (folder `global`) terlebih dahulu, lalu baca layar target, komponen tema dan teks, token jarak, komponen input, indikator proses, dan dialog yang benar-benar tersedia pada repository target; jangan menebak nama komponen atau token dari repository lain.
2. Petakan setiap prinsip global ke baris pola pada tabel di atas; untuk prinsip yang tidak berlaku, catat alasannya.
3. Terapkan perubahan terkecil yang memakai token dan komponen bersama yang sudah ada; tanpa token, komponen, atau pustaka baru kecuali pengguna menyetujuinya secara eksplisit.
4. Bila perubahan menyentuh makna data kosong/gagal/belum dimuat, ikuti `penanganan-data-null-expo`; bila menyentuh konfigurasi tab, ikuti `setup-tabs-expo-router`; bila menyentuh mekanisme daftar/gulir, ikuti `scrollview-layout`; bila menyentuh nilai/pemilih tema, ikuti `setup-tema-expo`.
5. Periksa ulang berkas yang diubah: tidak ada jarak angka ajaib baru, sebaran anak pada baris statistik sesuai maksud tampilannya menurut bagian Memilih sebaran jarak anak pada baris statistik, tidak ada properti aksesibilitas baru yang ditambahkan menurut bagian Larangan menambahkan properti aksesibilitas ke kode baru, posisi kelompok tombol dan lebar tiap tombolnya dipilih secara sadar menurut bagian Memusatkan kelompok tombol dan membedakan warna latarnya termasuk warna latar per tombol menurut makna aksinya, handler tiap tombol dari daftar data meneruskan identitas tombol yang ditekan dan cabang pemanggil membedakan identitas itu menurut bagian Membedakan handler tombol yang digambar dari daftar data, dan area sentuhnya memenuhi minimum.
6. Bila pengguna secara eksplisit meminta penghapusan `accessibilityState` atau penggantian galat inline menjadi toast, ikuti bagian Penghapusan `accessibilityState` atas permintaan eksplisit pengguna dan bagian Mengganti galat inline di formulir menjadi toast; laporkan konfliknya dengan prinsip global sebelum menyatakan pola itu sebagai norma.
7. Jalankan gerbang selesai repository (Prettier pada berkas yang diubah bila berkas kode berubah, lalu ESLint dan `npx tsc --noEmit`), serta pencarian `accessibilityLabel`/`hitSlop` pada berkas yang diubah.
8. Laporkan hasil pemeriksaan kode dan statis secara terpisah dari perilaku perangkat yang belum terverifikasi.

## Pemicu penggunaan

- Pengguna meminta membuat atau meninjau antarmuka, layar, komponen interaktif, atau formulir pada proyek React Native Expo.
- Keluhan UX pada aplikasi Expo: tombol sulit ditekan, ikon tanpa nama, formulir tanpa label, atau umpan balik tidak jelas.
- Menambah layar atau komponen `Pressable` baru di aplikasi Expo.
- Pengguna secara eksplisit meminta properti aksesibilitas dihilangkan pada titik tertentu, atau meminta agar tidak ada properti aksesibilitas baru yang ditambahkan ke kode baru.
- Pengguna secara eksplisit meminta `accessibilityState` dihilangkan pada titik tertentu atau di seluruh aplikasi.
- Pengguna secara eksplisit meminta galat inline pada formulir diganti menjadi toast bersama.

## Yang tidak dilakukan

- Jangan membuat token warna, jarak, radius, atau skala huruf baru; jangan menambah pustaka UI atau ikon tanpa persetujuan eksplisit pengguna.
- Jangan menimpa tanggung jawab `setup-tema-expo`, `setup-tabs-expo-router`, `scrollview-layout`, atau `penanganan-data-null-expo`.
- Jangan menduplikasi prinsip global dengan rumusan berbeda di sini; bila perlu merujuk prinsip, sebut namanya pada skill `ux-engineering` lapis global.
- Jangan memakai `hitSlop` kecil sebagai klaim area sentuh sudah memenuhi tanpa menghitung ukuran efektifnya.
- Jangan mewajibkan nama komponen, path berkas, token, atau struktur repository contoh pada repository Expo lain; petakan norma generik ke padanan yang benar-benar ada pada repository target.
- Jangan mengklaim kenyamanan sentuh atau keterbacaan di perangkat sudah terbukti hanya dari pemeriksaan statis; tanpa emulator, bukti perangkat menunggu APK dari GitHub Actions yang dijalankan manual oleh pengguna.
- Jangan menebak nama glyph Ionicons hanya dari kata bentuk seperti segitiga kanan atau segitiga tidak penuh; konfirmasi bentuk persisnya menurut bagian Memilih ikon penunjuk lanjut dari kata bentuk.
- Jangan mengganti logo merek resmi yang berwarna dengan ikon glyph satu warna, dan jangan mewarnai ulang logo merek tersebut dengan warna tema.
- Jangan menambahkan properti aksesibilitas baru apa pun ke kode baru, termasuk pada `Pressable` ikon-saja, `Image`, dan `View`; jangan mengklaim teks anak pasti dibacakan pembaca layar sebagai nama kontrol tanpa bukti pada perangkat. Properti aksesibilitas yang sudah terpasang pada kode lama tidak dihapus tanpa permintaan eksplisit pengguna pada titik tersebut.
- Jangan menghapus `accessibilityState`, mengganti galat inline menjadi toast, atau mengklaim pembaca layar tetap menerima keadaan yang sama tanpa permintaan eksplisit pengguna dan bukti pada perangkat; pengecualian itu wajib dilaporkan sebagai konflik dengan prinsip global.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill ini.
2. Skill ini selalu dipakai berpasangan dengan `ux-engineering` lapis global; prinsip global tidak boleh dilonggarkan oleh pola Expo mana pun, dan konflik dilaporkan kepada pengguna.
3. Warna dan jarak pada layar baru wajib berasal dari hook tema, komponen teks bertema, dan token jarak yang sudah ada pada repository target; nama khusus pada contoh terpasang bukan kewajiban repository lain.
4. Kode baru dilarang menambahkan properti aksesibilitas apa pun, termasuk `accessibilityLabel`, `accessibilityRole`, `accessibilityState`, `accessibilityElementsHidden`, `importantForAccessibility`, dan `accessibilityLabelledBy`, pada komponen mana pun menurut bagian Larangan menambahkan properti aksesibilitas ke kode baru; area sentuh efektif tombol tetap memenuhi minimum 44 unit layar tanpa properti aksesibilitas baru. Konflik norma ini dengan prinsip 3 dan aturan wajib 4 pada skill global `ux-engineering` dilaporkan kepada pengguna, bukan dilonggarkan secara diam-diam.
5. Kolom penting wajib memakai komponen input repository dengan label yang terisi, terlihat, dan terhubung ke input; placeholder tidak menggantikan label.
6. Proses memakai indikator proses bersama repository bila tersedia dan aksi berisiko memakai dialog konfirmasi bersama bila tersedia; jangan membuat tiruan lokal bila padanan bersama sudah ada.
7. Setelah mengubah berkas kode, selesaikan gerbang Prettier–ESLint–TypeScript repository dan sebutkan titik pemeriksaan beserta hasilnya pada laporan akhir.
8. Logo merek resmi pada tombol masuk pihak ketiga wajib tetap berwarna sesuai logo resminya, digambar sebagai vektor SVG bila pustaka pendukungnya sudah terpasang, dan dipasang langsung di dalam `Pressable` induk bersama teks tindakan yang terlihat tanpa menambahkan properti aksesibilitas apa pun pada induk maupun ikonnya.
9. Jarak antar anak pada baris wajib dipilih polanya secara sadar antara pola tepi, pola gugus, dan pola rata, dengan `gap` token jarak repository sebagai jarak minimum; jangan membiarkan pola bawaan contoh menentukan tampilan akhir tanpa memeriksa maksud sebarannya.
10. Posisi kelompok tombol beberapa aksi, lebar tiap tombolnya, dan warna latar menurut makna aksinya wajib dipilih secara sadar menurut bagian Memusatkan kelompok tombol dan membedakan warna latarnya; warna khusus tanpa token tema wajib menjadi konstanta lokal bernama bahasa Indonesia yang terikat pada data tombolnya, dan teks di atas latar berwarna wajib memakai warna teks terang yang kontras pada kedua mode tema.
11. Tombol yang digambar dari daftar data bersama satu handler induk wajib meneruskan identitas tombol yang ditekan menurut bagian Membedakan handler tombol yang digambar dari daftar data; handler induk yang sama tanpa identitas tidak boleh dipakai bila pemanggil harus membedakan aksi tiap tombol, dan identitas stabil terpisah wajib dipakai bila teks terlihat dapat berubah atau dilokalisasi.
12. Penghapusan `accessibilityState` hanya boleh dilakukan atas permintaan eksplisit pengguna menurut bagian Penghapusan `accessibilityState` atas permintaan eksplisit pengguna, dengan `disabled`, peran, penangan tekan, dan gaya visual keadaan dipertahankan; tes keadaan wajib memakai `props.disabled`, gaya visual nyata, dan teks anak yang terlihat tepat, bukan mencari `accessibilityState` atau label aksesibilitas yang memang tidak dipasang.
13. Penggantian galat inline menjadi toast hanya boleh dilakukan atas permintaan eksplisit pengguna atau konvensi toast bersama repository target menurut bagian Mengganti galat inline di formulir menjadi toast, dengan teks pesan, log lama, dan urutan keluar lebih awal dipertahankan; konfliknya dengan prinsip menempatkan galat dekat kolomnya wajib dilaporkan.
