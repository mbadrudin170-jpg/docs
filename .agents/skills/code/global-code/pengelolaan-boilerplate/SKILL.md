---
name: pengelolaan-boilerplate
description: Gunakan saat perlu membuat, meninjau, atau mengurangi boilerplate (kode kerangka/template berulang) pada proyek Flutter, Expo, maupun repo lain, termasuk wajib mencari dan memeriksa helper yang sudah ada sebelum membuat helper baru atau mengulang logika, memilih antara snippet, template file, helper bersama, komponen bersama (termasuk modal konfirmasi bersama gaya Alert di shared_react_native dan penutupan Modal React Native lewat onRequestClose untuk tombol kembali Android), generator resmi, perubahan persisten pada file hasil generate, dan merapikan urutan deklarasi kerangka komponen (pengelompokan useState, useRef, dan selektor store), hanya untuk menata cara penulisan kode agar rapi dan tidak boilerplate tanpa mengganti tujuan atau perilaku fungsi.
---

# Pengelolaan Boilerplate

## Tujuan

Menstandarkan cara mengenali, membuat, memakai, dan mengurangi boilerplate agar kerangka kode konsisten dan mudah dirawat, tanpa menambah abstraksi berlebih, duplikasi template, atau menyembunyikan perilaku penting. Skill ini hanya menata cara penulisan kode agar rapi dan tidak boilerplate; skill ini tidak boleh mengganti tujuan, maksud, atau perilaku fungsi apa pun. Skill ini bersifat global dan berlaku untuk semua tipe repo.

## Pengertian

Boilerplate adalah kode atau template berulang yang diperlukan sebagai kerangka, misalnya deklarasi yang diwajibkan framework, struktur file yang selalu sama, penghubung ke API/protocol, atau hasil generate. Bedakan tiga kategori berikut sebelum mengubah kode:

| Kategori                    | Ciri                                                                                                                         | Tindakan                                                         |
| --------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------- |
| Boilerplate perlu           | Diwajibkan kontrak framework/API/protocol, dihasilkan generator resmi, atau struktur yang memang sama untuk setiap unit baru | Pertahankan; kelola lewat generator/template resmi bila tersedia |
| Boilerplate buatan berlebih | Salin-tempel manual yang perilakunya sama persis dan dapat diganti helper/komponen/template bersama tanpa mengubah perilaku  | Kurangi menjadi satu sumber bersama                              |
| Bukan boilerplate           | Logika yang kebetulan mirip, tetapi perilaku, validasi, atau kasusnya berbeda per tempat                                     | Jangan dipaksa disatukan; tulis langsung per kasus               |

## Klasifikasi dan bentuk pengelola

| Kelas kebutuhan                                          | Bentuk pengelola yang tepat                                                                                               |
| -------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| Kerangka proyek baru                                     | Generator resmi framework (mis. `create-expo-app`, `flutter create`), bukan menyalin manual folder proyek lain            |
| Kerangka file/fitur yang strukturnya selalu sama         | Template file sebagai satu sumber di repo, mengikuti pola file sejenis yang sudah ada                                     |
| Potongan pendek yang sering diketik ulang di editor      | Snippet editor; ikuti skill `pembuatan-snippet`                                                                           |
| Logika yang perilakunya sama persis dan dipakai berulang | Helper/fungsi bersama di modul yang tepat                                                                                 |
| Tampilan/UI yang berulang                                | Komponen bersama                                                                                                          |
| File hasil generate (mis. hasil prebuild/generated)      | Ubah sumber persistennya (config, plugin, generator, atau template), jangan andalkan edit manual pada file hasil generate |
| Deklarasi wajib framework/API                            | Tulis langsung atau lewat snippet; boilerplate jenis ini memang perlu dipertahankan                                       |

## Memilih bentuk

Jawab pertanyaan berikut secara berurutan dan pilih jawaban pertama yang cocok:

1. Apakah bentuk akhirnya dihasilkan generator resmi? Pakai generator tersebut; jangan menulis kerangkanya secara manual.
2. Apakah kebutuhannya hanya potongan pendek saat mengetik di editor? Pakai snippet.
3. Apakah strukturnya selalu sama tetapi isinya berbeda per file? Pakai template file.
4. Apakah perilaku/logikanya sama persis di banyak tempat? Pakai helper atau komponen bersama.
5. Apakah perubahan harus tetap berlaku setelah generate ulang? Ubah sumber persistennya, bukan hanya file hasil generate.
6. Apakah pola ini hanya muncul sekali atau masih sering berubah? Tulis langsung; jangan membuat template atau abstraksi.

## Memastikan Helper yang Sudah Ada Dipakai

Sebelum menulis ulang logika, membuat helper baru, atau menyebut suatu blok sebagai boilerplate, periksa terlebih dahulu apakah repository sudah memiliki helper yang menangani kebutuhan tersebut. Kode yang tampak panjang atau berulang tidak otomatis perlu diabstraksikan.

Lakukan pemeriksaan berikut secara berurutan:

1. Cari helper berdasarkan nama fungsi yang diketahui, istilah domain, sinonim, dan tujuan perilakunya. Periksa direktori utilitas/helper, modul bersama, barrel export, serta lokasi pemanggilnya.
2. Baca implementasi helper dan signature/tipe input-output secara lengkap. Jangan mengambil keputusan hanya dari nama helper, deskripsi, komentar, atau contoh pemakaiannya.
3. Periksa seluruh pemakaian yang relevan dan pengujian helper untuk memahami perilaku nyata: data yang dikembalikan, normalisasi, validasi, penanganan `null`/`undefined`, kemungkinan exception, efek samping, serta batas kasus yang didukung.
4. Bandingkan kontrak helper dengan kebutuhan pemanggil. Bila helper sudah menghasilkan nilai atau informasi yang diperlukan, gunakan hasilnya langsung. Jangan mengulang ekstraksi properti, pemeriksaan tipe, validasi, konversi, atau normalisasi yang sama di pemanggil.
5. Bila helper hanya memenuhi sebagian kebutuhan, periksa apakah perluasannya masih berada dalam tanggung jawab yang sama dan tidak mengubah kontrak pemakai lama. Pertimbangkan memperluas helper beserta pengujian dan pemakainya sebelum membuat helper kedua. Jangan menggabungkan tanggung jawab yang berbeda hanya untuk mengurangi jumlah fungsi.
6. Buat helper baru hanya jika tidak ada helper yang sesuai, perilakunya memang layak digunakan ulang, dan batas tanggung jawabnya jelas. Untuk logika kecil yang hanya dipakai sekali, tulis langsung kecuali ada alasan kuat untuk abstraksi.

**Nama helper bukan jaminan isi kontraknya.** Contohnya, jangan menyimpulkan bahwa `ambilPesanKesalahan(kesalahan)` juga mengembalikan `code` hanya karena menerima objek kesalahan. Periksa tipe kembalian dan implementasinya: bila hasilnya hanya `string`, helper tersebut hanya menyediakan pesan. Cari helper lain yang memang menyediakan kode atau data kesalahan terstruktur sebelum menambahkan ekstraksi manual. Sebaliknya, bila helper sudah mengembalikan objek terstruktur yang berisi pesan dan kode, gunakan field dari hasil helper tersebut dan jangan mengulang type guard, pemeriksaan properti, cast, atau konversi di setiap pemanggil.

Jangan menghapus pemeriksaan yang memang diperlukan hanya demi mempersingkat kode. Hilangkan hanya pemeriksaan atau transformasi yang terbukti telah dilakukan oleh helper dan tercakup dalam kontraknya; pertahankan penanganan khusus yang memang menjadi tanggung jawab pemanggil.

## Pola

Contoh penerapan keputusan:

- Layar/file baru dengan struktur yang selalu sama → template file repo, bukan menyalin file lama lalu mengubahnya secara manual setiap kali.
- Penyusunan kunci/nama baku yang sama di banyak tempat → satu helper bersama untuk bagian yang perilakunya sama persis:

```ts
function buatKunciPenyimpanan(nama: string): string {
  return `penyimpanan:${nama}`;
}
```

- Deklarasi method yang diwajibkan framework di setiap class → boilerplate perlu; cukup snippet atau tulis langsung, jangan dibuatkan abstraksi tambahan.
- Perubahan pada folder hasil prebuild → simpan perubahan persistennya di plugin config/generator, agar tidak hilang saat generate ulang.
- Dua blok kode yang mirip tetapi validasi dan penanganan errornya berbeda → bukan boilerplate; biarkan terpisah per kasus.

## Pola urutan deklarasi kerangka komponen

Saat membuat komponen/layar baru yang kerangkanya selalu sama, atau merapikan susunan deklarasi di awal komponen yang sudah ada, kelompokkan deklarasi per jenisnya dengan satu baris kosong antar kelompok:

1. Hook tema/konteks yang berdiri sendiri (mis. `useTheme`) bila tidak bergantung pada deklarasi lain.
2. Kelompok `useState`.
3. Kelompok `useRef`.
4. Selektor state eksternal/store: nilai yang dibaca dulu, lalu aksi dan setter-nya.
5. Nilai turunan tetap diletakkan setelah deklarasi yang menjadi sumbernya, dan callback/effect setelah deklarasi yang dipakainya.

Penempatan di dalam poin 5 mengikuti rantai ketergantungannya:

- `useMemo` termasuk nilai turunan: letakkan setelah semua deklarasi yang dibacanya dan sebelum callback atau effect yang memakai hasilnya.
- `useCallback` termasuk callback: letakkan setelah nilai turunan, termasuk hasil `useMemo`, yang dipakainya, lalu kelompokkan bersama callback lain sebelum effect yang memakai callback tersebut.

Contoh kerangka setelah dirapikan (perhatikan kelompok dan baris kosong antar kelompok):

```tsx
export default function Explore() {
  const tema = useTheme();

  const [query, setQuery] = useState('');
  const [hasil, setHasil] = useState<Lagu[]>([]);
  // state kelompok useState lainnya

  const timerRef = useRef<ReturnType<typeof setTimeout> | null>(null);
  const hasilRef = useRef<Lagu[]>([]);
  // ref kelompok useRef lainnya

  const antreanAktif = useMusikState((s) => s.antreanAktif);
  const currentIndex = useMusikState((s) => s.currentIndex);
  const loadAndPlay = useMusikState((s) => s.loadAndPlay);
  // selektor store lainnya: nilai dulu, lalu aksi; huruf s saja untuk parameter selector mengikuti pengecualian penamaan pada prinsip 2 skill kerapian-kode

  const laguAktif = useMemo(() => hasil[currentIndex], [currentIndex, hasil]);
  const judulLaguAktif = laguAktif?.judul ?? 'Belum ada lagu';

  const putarLagu = useCallback(() => {
    if (laguAktif) {
      loadAndPlay(currentIndex);
    }
  }, [currentIndex, laguAktif, loadAndPlay]);

  useEffect(() => {
    putarLagu();
  }, [putarLagu]);
}
```

Saat merapikan file yang sudah ada, hanya susunan kelompoknya yang diubah:

- Pertahankan urutan relatif di dalam tiap kelompok; jangan mengganti nama, nilai awal, atau isi deklarasi saat perapian urutan.
- Periksa ketergantungan inisialisasi terlebih dahulu: jangan memindahkan deklarasi yang inisialisasinya mereferensikan `const` lokal lain ke atas `const` tersebut.
- Semua pemanggilan hook harus tetap tanpa syarat pada urutan statis yang sama di setiap render; pengelompokan ulang hanya untuk hook di tingkat atas komponen, bukan memindahkannya ke dalam kondisi, loop, atau callback.
- Verifikasi perapian dengan membandingkan himpunan baris deklarasi sebelum dan sesudah (mis. urutkan baris deklarasi lalu bandingkan; hasilnya harus sama selain baris kosong), kemudian jalankan pemeriksaan statis repo yang relevan.

Pada file komponen React Native, penempatan komponen lokal dan style mengikuti pola berikut:

- Komponen lokal, termasuk komponen hasil pembungkus seperti `memo(...)`, dideklarasikan di level modul sebelum komponen utama yang memakainya; urutan antar komponen lokal mengikuti urutan pemakaiannya. Bentuk export komponen tersebut mengikuti Prinsip 8 di skill `kerapian-kode`.
- Objek style statis per file (misalnya `StyleSheet.create`) diletakkan setelah semua komponen di akhir file; konstanta pendukung yang dipakai style dan komponen diletakkan tepat di atas blok style tersebut. Nilai style yang bergantung pada tema atau nilai runtime tetap dihitung di tempat pakai dan digabungkan dengan style statis.

## Pola perapian dalam satu file tanpa mengubah perilaku

Pola ini dipakai saat satu komponen atau file yang sudah ada meminta dirapikan dari perulangan bentuk di dalamnya, bukan dari perulangan antarfile. Perapian hanya menata cara penulisan kode agar rapi dan tidak boilerplate; tujuan fungsi tidak boleh diganti menjadi tujuan lain dan perilaku fungsi tidak boleh berubah. Perapian hanya menyatukan sumber nilai dan bentuk yang perilakunya sudah sama persis; nilai konfigurasi, urutan, dan cleanup tidak boleh berubah.

- Nilai unit yang ditulis manual berulang (mis. tiga nilai animasi awal yang sama) diganti dibuat dari larik konfigurasi yang sudah menjadi sumbernya dengan `map`, sehingga jumlah unit dan nilai awal tidak pernah berbeda sumber. Nilai berulang yang bermakna diberi konstanta bernama bahasa Indonesia di awal file, bukan literal yang tersebar.
- Blok konfigurasi API yang bentuknya identik dan hanya berbeda argumen (mis. dua `timing` animasi ke nilai dan durasi berbeda) diganti satu helper lokal kecil; nama API resmi dan opsi penting seperti `useNativeDriver` dipertahankan persis, hanya argumen yang berubah menjadi parameter.
- Jalur mulai dan berhenti untuk kumpulan animasi memakai iterasi yang sama (`forEach` untuk `start` dan `stop`); fungsi cleanup selalu mengembalikan `stop` agar tidak ada animasi yatim saat komponen dicopot atau daftar yang didaur ulang berubah.
- Nilai turunan yang sudah dibuat sebagai variabel (mis. kondisi tampil untuk log) dipakai ulang pada render dan tempat lain; jangan menurunkan ulang ekspresi yang sama dengan nama atau bentuk berbeda.
- Entri gaya yang seluruh nilainya sama persis dengan gaya dasar boleh dihapus karena tidak mengubah tampilan. Batasnya adalah kontrak antarfile: prop yang masih diteruskan pemanggil tidak dihapus diam-diam hanya karena tidak lagi dibaca; pertahankan pada tipe props tanpa memakainya di badan komponen, kecuali pengguna secara eksplisit meminta seluruh pemanggil dibersihkan dalam ruang lingkup yang sama.
- Perapian bentuk wajib membuktikan kesamaan perilaku, bukan hanya baris yang berkurang: bandingkan urutan dan nilai konfigurasi sebelum dan sesudah (durasi, nilai awal, rentang nilai, opsi API, dan cleanup), lalu jalankan format, lint, pemeriksaan tipe, dan test terkait repo. Bila hasil test menunjukkan kegagalan yang sudah ada sebelum perubahan (mis. kode keluar bukan nol padahal semua test lulus karena peringatan log async lama), bandingkan dengan baseline sebelum menyimpulkan ada regresi. Gerak visual di perangkat tetap belum terverifikasi sampai pengguna membuktikannya setelah build manual dari GitHub Actions.
- Log lama yang memakai variabel turunan tidak ikut diubah hanya karena variabelnya kini dipakai ulang; perubahan log mengikuti skill `panduan-log` dan izin pengguna untuk log tersebut.

## Pola modal konfirmasi bersama gaya Alert

Saat beberapa layar perlu dialog konfirmasi yang perilakunya sama persis (judul, pesan, dan tombol), sediakan satu komponen bersama bermodel props `Alert` bawaan, bukan memanggil `Alert.alert` berulang dari tiap layar dan bukan membuat dialog lokal kembar per layar. Acuan terpasang: komponen `DialogKonfirmasi` di `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:67`, diekspor lewat barrel di `shared_react_native/src/componen/index.ts:3`. Pola yang wajib dipertahankan saat memakai atau memperluasnya:

- Props memakai nama Indonesia untuk keadaan dan isi dialog (`terlihat`, `judul`, `pesan`, `padaTutup`, `bisaTutupLatar`) dan tipe tombol `TombolDialog` berisi `teks`, `padaTekan` opsional, serta `gaya` bertipe `default`, `cancel`, atau `destructive` yang meniru gaya tombol `Alert` bawaan (lihat `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:11` dan `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:17`).
- Urutan tombol mengikuti `Alert` Android: batal, netral, lalu baik, rata kanan, dibangun dari tiga prop tombol opsional (`tombolBatal`, `tombolNetral`, `tombolBaik`) pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:80`. Tombol yang `teks` nya kosong tidak dirender, dan tombol tanpa `padaTekan` cukup memanggil `padaTutup` pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:86`.
- Komponen presentasi tidak menyimpan state terlihat di dalam dirinya; sumber `terlihat` hanya ada dua lapis dan tidak boleh dicampur pada pemakaian yang sama. Pemakaian props langsung berarti pemanggil menahan `terlihat` sendiri, persis seperti kontrak `Alert` yang selesai lewat callback tombol. Pemakaian lewat store global berarti pemanggil tidak menahan `terlihat` sama sekali dan tidak me-render `DialogKonfirmasi` di layarnya: pemanggil hanya memanggil action store, lalu satu host global di root layout yang me-render dialognya. Migrasi pemakai lama kerjakan satu per satu hanya bila perilakunya identik; jangan menyeret kasus yang callback atau validasinya berbeda ke komponen yang sama.
- Bila submodule bersama menyediakan store dan host global seperti terpasang pada `shared_react_native/src/componen/modal/dialog-konfirmasi-store.ts:25` dan komponen `DialogKonfirmasiHost` pada `shared_react_native/src/componen/modal/dialog-konfirmasi-host.tsx:4`, host wajib dipasang satu kali saja di root layout aplikasi, berdampingan dengan komponen global lain seperti `Toast` dan di samping navigator (contoh terpasang pada proyek pemakai: `src/app/_layout.tsx:58`). Host berlangganan `konfigurasi` dari store pada `shared_react_native/src/componen/modal/dialog-konfirmasi-host.tsx:5`, meneruskannya ke komponen presentasi dengan `terlihat` dari `konfigurasi !== null` pada `shared_react_native/src/componen/modal/dialog-konfirmasi-host.tsx:10`, dan pada penutupan memanggil `tutupKonfirmasi` lalu `padaTutup` konfigurasi pada `shared_react_native/src/componen/modal/dialog-konfirmasi-host.tsx:18`. Jangan memasang host lebih dari satu kali dan jangan memasang komponen presentasi manual di layar yang sudah memakai store, karena keduanya dapat menampilkan dialog yang sama dua kali.
- Action store yang tersedia adalah `tampilkanKonfirmasi` untuk konfigurasi bebas pada `shared_react_native/src/componen/modal/dialog-konfirmasi-store.ts:27`, `tampilkanHapus` khusus pasangan Batal dan Hapus destructive yang menutup dialog terlebih dahulu lalu memanggil handler pemanggil pada `shared_react_native/src/componen/modal/dialog-konfirmasi-store.ts:35`, dan `tutupKonfirmasi` untuk mengosongkan konfigurasi aktif pada `shared_react_native/src/componen/modal/dialog-konfirmasi-store.ts:54`. `tampilkanHapus` hanya boleh dipakai bila label tombolnya persis Batal dan Hapus; label baik lain seperti Keluar wajib memakai `tampilkanKonfirmasi` generik. Action bukan ekspor fungsi lepas, jadi komponen pemanggil mengambilnya lewat pemilih hook dan mengelompokkannya bersama pemilih store lain (contoh terpasang pada `src/app/(tabs)/profil.tsx:49`); kode di luar komponen dan pengujian memakai `getState()` pada store yang sama. Jangan mengarang ekspor pembantu baru di berkas pemanggil untuk menyembunyikan pengambilan action itu.
- Migrasi dari dialog manual per layar ke store dilakukan sebagai satu rangkaian: hapus state terlihat lokal, hapus render manual komponen presentasi beserta handler tutup manualnya, dan ubah pemicunya menjadi panggilan action store (contoh terpasang pada `src/app/(tabs)/profil.tsx:112`). Untuk tombol baik dengan aksi lanjutan, `padaTekan` menutup dialog lewat `tutupKonfirmasi` terlebih dahulu lalu menjalankan handler asli pemanggil, meniru urutan penutupan yang sama seperti perilaku manual sebelumnya; tombol batal dibiarkan tanpa `padaTekan` agar host yang menutupnya. Sesudah migrasi dan pemasangan host, cari ulang seluruh folder aplikasi pemakai untuk render manual komponen presentasi dan impornya; yang tersisa hanya boleh berada di berkas host milik submodule bersama. `Modal` sekali pakai yang isinya bukan konfirmasi, seperti penampil gambar penuh, bukan bagian migrasi ini dan tetap memakai pola `onRequestClose` pada bagian berikutnya.
- Uji store ditempatkan berdampingan dengan uji komponen modal bersama di folder `test/` submodule bersama. Acuan terpasang: `shared_react_native/test/dialog-konfirmasi-store.test.ts:22` membuktikan konfigurasi generik tersimpan, pengujian pada `shared_react_native/test/dialog-konfirmasi-store.test.ts:38` membuktikan `tampilkanHapus` membuat tombol Batal dan Hapus merah yang menutup lalu memanggil handler, dan pengujian pada `shared_react_native/test/dialog-konfirmasi-store.test.ts:52` membuktikan `tutupKonfirmasi` mengosongkan konfigurasi aktif.
- Kartu dialog dibungkus `Pressable` tanpa aksi pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:133` agar ketukan di dalam kartu tidak menembus ke latar dan menutup dialog. Ketuk latar dan tombol kembali Android (`onRequestClose`) melewati handler tutup yang sama pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:97`: bila `bisaTutupLatar` bukan `false` (default `true`), handler tombol batal dipanggil dulu lalu `padaTutup`; bila `false`, dialog tetap terbuka.
- Warna mengikuti token tema dalam komponen sendiri lewat pemanggilan `useTheme()` di dalam komponen, bukan prop tema dari layar: latar memakai warna latar tema dengan alpha `B3` pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:128`, dan warna tombol diatur pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:108` (batal memakai `textSecondary`, baik dan netral memakai biru `#3c87f7`, destruktif memakai merah `#FF3B30`). Jangan membaca token yang tidak ada pada tema (mis. `linkPrimary` bukan anggota token warna tema); bila warna khusus diperlukan, tetapkan sebagai konstanta lokal bernama Indonesia.
- Setiap cabang yang dapat diamati wajib berlog lewat logger bersama: titik pilih tombol mencatat variabel `peranTombol` dan `punyaHandler` pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:89`, titik tutup latar mencatat `latarBisaDitutup` dan `tombolBatalDipakai` pada `shared_react_native/src/componen/modal/dialog-konfirmasi.tsx:100`, semuanya object shorthand berisi variabel asli tanpa nilai inline dan tanpa mencetak isi pesan dialog.
- Uji komponen modal bersama ditempatkan di folder `test/` submodule bersama, berdampingan dengan konvensi pengujian submodule itu, bukan di folder `test/` aplikasi pemakai dan bukan di dalam folder sumber komponen. Acuan terpasang: `shared_react_native/test/dialog-konfirmasi.test.tsx:90` membuktikan enam kontrak (tombol baik dan batal hanya memanggil handler masing-masing, tombol tanpa handler memanggil `padaTutup`, ketuk latar memanggil batal lalu tutup berurutan, `bisaTutupLatar` false membuat ketuk latar diam, tombol berteks kosong tidak dirender). Saat menguji tombol lewat pohon render, cari tombol berdasarkan label aksesibilitas (accessibilityLabel) yang cocok persis, bukan teks di dalam pohon, karena judul atau pesan dialog dapat mengandung kata yang sama dengan teks tombol dan pencarian teks akan menangkap kartu atau latar lebih dulu.
- Jangan mengklaim perilaku sentuh kartu, alpha latar pada kedua mode tema, atau tombol kembali Android sudah terbukti di perangkat hanya dari keberhasilan Jest; perilaku itu tetap menunggu pembuktian runtime setelah APK baru dipasang dari build manual pengguna.

## Pola penutupan Modal React Native lewat onRequestClose

Setiap `Modal` React Native yang memakai state terlihat sendiri wajib memasang `onRequestClose` yang mengarah ke handler tutup yang sama dengan penutup visualnya (mis. ketuk latar atau tombol tutup). Kontrak tipe terpasang menyatakan callback itu dipanggil saat pengguna menekan tombol back hardware pada Android, tombol menu pada Apple TV, atau modal ditolak lewat gerakan seret pada iOS bila `allowSwipeDismissal` bernilai true, dan prop itu diperlukan pada Android dan TV. Tanpa prop itu, tekanan back pada nav bar HP hanya tertelan modal tanpa menutupnya dan tanpa kembali ke layar sebelumnya, sehingga modal tampak macet sampai pengguna menemukan penutup visualnya. Handler yang sama dipakai bersama agar perilaku tutup tidak bercabang menjadi dua implementasi yang suatu saat berbeda; bentuk umumnya:

```tsx
<Modal visible={terlihat} onRequestClose={tutup}>
```

Pola ini berlaku juga untuk modal sekali pakai yang bukan dialog konfirmasi bersama, seperti penampil gambar penuh dari daftar; kontraknya tidak bergantung pada komponen bersama mana pun. Di iOS tidak ada tombol back hardware, jadi penutupan tetap lewat penutup visual yang dibuat sendiri atau gerakan usap bila modal mengizinkannya. Perilaku tombol back pada nav bar tetap harus dibuktikan langsung di perangkat Android sebelum dianggap selesai, karena keberhasilan pemeriksaan statis tidak membuktikan tekanan back itu sampai ke handler.

## Langkah

1. Telusuri pola yang sudah ada terlebih dahulu: cari template, snippet, helper, komponen bersama, dan file sejenis (mis. dengan `rg`). Untuk setiap kandidat helper, baca implementasi, tipe input-output, pemakai, dan pengujiannya sebelum memutuskan untuk memakai, memperluas, atau membuat helper baru. Jangan berasumsi dari nama helper atau membuat mekanisme kedua untuk hal yang sama.
2. Klasifikasikan kebutuhan sebagai boilerplate perlu, boilerplate buatan berlebih, atau bukan boilerplate.
3. Pilih bentuk terkecil yang tepat dari bagian Memilih bentuk; utamakan generator resmi dan mekanisme yang sudah dipakai repo sebagai satu sumber kebenaran.
4. Bila membuat template/helper/komponen bersama baru, tempatkan di lokasi konvensional repo, beri nama identifier baru dalam bahasa Indonesia yang alami sesuai aturan penamaan proyek, dan jangan menyertakan secret/token/kredensial nyata (pakai placeholder aman).
5. Terapkan dulu pada satu contoh kecil, lalu verifikasi perilakunya dan jalankan pemeriksaan statis yang relevan untuk repo (mis. ESLint/TypeScript untuk Expo atau analyzer untuk Flutter).
6. Setelah contoh terverifikasi, terapkan ke pemakaian lain yang benar-benar identik perilakunya. Jangan menyeret kasus yang perilakunya berbeda ke template yang sama.
7. Periksa sisa salin-tempel lama yang setara dengan pencarian ulang, dan perbarui rujukan bila repo memiliki indeks skill, dokumentasi konvensi, atau file memori yang mencatat keputusan tersebut.

## Pemicu penggunaan

- Pengguna meminta membuat boilerplate atau template kerangka file, fitur, layar, modul, atau proyek.
- Pengguna mengeluhkan kode berulang dan ingin mengurangi boilerplate/duplikasi.
- Pengguna menemukan ekstraksi, validasi, normalisasi, atau penanganan kesalahan yang tampak berulang dan perlu memastikan apakah helper yang tersedia sudah menangani kebutuhan tersebut.
- Perlu meninjau apakah pola berulang sebaiknya menjadi snippet, template file, helper bersama, komponen bersama, atau dibiarkan ditulis langsung.
- Perlu menangani perubahan yang harus persisten pada file hasil generate.
- Pengguna meminta merapikan urutan deklarasi di awal komponen (mis. mengelompokkan `useState`, `useRef`, dan selektor store) tanpa mengubah perilaku.
- Pengguna meminta merapikan cara penulisan kode satu file atau komponen yang sudah ada agar rapi dan tidak boilerplate dari perulangan internal seperti nilai unit manual berulang, blok konfigurasi identik, jalur mulai dan berhenti ganda, kondisi turunan yang diturunkan ulang, atau entri gaya yang nilainya sama dengan gaya dasar, tanpa mengganti tujuan fungsi, tanpa mengubah perilaku fungsi, dan tanpa mengubah kontrak pemanggil.
- Pengguna meminta membuat, memakai, atau memperluas modal atau dialog konfirmasi bersama, khususnya yang meniru perilaku `Alert` (tombol batal, netral, dan baik) di aplikasi React Native Expo memakai komponen submodule bersama.
- Pengguna meminta memigrasikan dialog konfirmasi yang dipasang manual per layar (state terlihat lokal dan komponen dirender di layar) ke store global dan host di root layout, atau memeriksa sisa pemakaian manual yang dapat muncul dobel sesudah host terpasang.
- Pengguna membuat atau meninjau `Modal` React Native sekali pakai (mis. penampil gambar penuh) dan perlu memastikan modal itu bisa ditutup lewat tombol back atau gesture pada nav bar HP Android, bukan hanya lewat ketukan di dalam modal.

## Yang tidak dilakukan

- Jangan menyalin manual kerangka proyek dari repo lain bila generator resmi framework tersedia.
- Jangan membuat template, helper, atau abstraksi untuk pola yang baru muncul sekali atau masih sering berubah.
- Jangan menyatukan logika yang kebetulan mirip tetapi perilaku atau validasinya berbeda.
- Jangan menjadikan file hasil generate sebagai satu-satunya tempat boilerplate persisten yang diedit manual.
- Jangan menumpuk dua mekanisme untuk hal yang sama (mis. snippet, template file, dan helper sekaligus untuk satu potongan yang sama) tanpa alasan yang jelas.
- Jangan menyalin secret, token, atau kredensial nyata ke dalam template; gunakan placeholder.
- Jangan menyembunyikan validasi, penanganan error, atau pemeriksaan tipe demi template yang lebih singkat. Jangan memakai `any`, cast paksa, atau suppression linter untuk menyederhanakan template.
- Jangan membuat helper baru sebelum mencari dan memeriksa helper yang sudah ada. Jangan menyimpulkan cakupan helper dari namanya saja atau menganggap hasil helper menyediakan field yang tidak tercantum dalam tipe kembalian dan implementasinya.
- Jangan menganggap ekstraksi atau pemeriksaan kecil yang hanya muncul sekali sebagai boilerplate yang harus diabstraksikan.
- Jangan mengklaim boilerplate sudah konsisten atau aman tanpa menjalankan pemeriksaan yang relevan pada repo.
- Jangan mengganti tujuan atau maksud suatu fungsi menjadi tujuan lain, menambah fitur baru, atau mengubah perilaku fungsi hanya demi merapikan kode; perapian hanya boleh menata cara penulisan kode.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill.
2. Telusuri pola, template, dan mekanisme yang sudah ada di repo terlebih dahulu sebelum membuat boilerplate baru.
3. Bedakan boilerplate perlu, boilerplate buatan berlebih, dan bukan boilerplate sebelum mengubah kode.
4. Utamakan generator resmi dan mekanisme yang sudah ada di repo; satu pola hanya mempunyai satu sumber kebenaran.
5. Pilih bentuk terkecil yang tepat: snippet untuk potongan editor pendek, template file untuk kerangka file, helper/komponen bersama untuk perilaku sama persis, dan tulis langsung bila hanya muncul sekali.
6. Perubahan persisten pada file hasil generate disimpan di sumbernya (config, plugin, generator, atau template), bukan hanya pada file hasil generate.
7. Template/helper baru memakai identifier bahasa Indonesia yang alami dan jelas, mempertahankan nama resmi API/framework, serta tidak memuat secret nyata.
8. Terapkan pada satu contoh, verifikasi perilaku dan pemeriksaan statis repo, baru sebarkan ke kasus yang benar-benar identik.
9. Jangan mengorbankan validasi, keamanan tipe, dan integritas linter demi menyingkat template.
10. Bila repo memiliki `skill_index`, dokumentasi konvensi, atau file memori, perbarui rujukannya secara sinkron dengan boilerplate/template yang dibuat.
11. Saat merapikan urutan deklarasi kerangka komponen, pertahankan urutan relatif di dalam tiap kelompok, hormati ketergantungan inisialisasi antar deklarasi, dan verifikasi himpunan deklarasi tidak berubah sebelum pemeriksaan statis (lihat bagian Pola urutan deklarasi kerangka komponen).
12. Modal konfirmasi yang dipakai berulang wajib menjadi satu komponen bersama bermodel props `Alert` di lokasi konvensional repo (mis. submodule komponen bersama), dan bila submodule bersama menyediakan store serta host globalnya, pemanggil tidak menahan `terlihat` dan tidak me-render komponen presentasi per layar melainkan memanggil action store (`tampilkanKonfirmasi` untuk konfigurasi bebas atau `tampilkanHapus` khusus pasangan Batal/Hapus) dengan host terpasang satu kali di root layout, sedangkan pemakaian props langsung tanpa store tetap menahan `terlihat` pada pemanggil, kartu dalam `Pressable` tanpa aksi agar ketukan kartu tidak menutup dialog, warna dari token tema yang benar-benar ada, dan log wajib pada cabang pilih tombol serta tutup latar (lihat bagian Pola modal konfirmasi bersama gaya Alert). Setiap `Modal` React Native, termasuk yang sekali pakai, wajib memasang `onRequestClose` ke handler tutup yang sama dengan penutup visualnya agar tombol back pada nav bar HP Android menutup modal, bukan menelannya tanpa efek (lihat bagian Pola penutupan Modal React Native lewat onRequestClose). Jangan mengganti token tema yang tidak ada dengan tebakan; tetapkan konstanta lokal bila warna khusus diperlukan.
13. Uji komponen bersama ditempatkan di folder pengujian milik submodule atau modul pemilik komponen, dengan jalur impor relatif yang disesuaikan; jangan membiarkan tes komponen submodule hanya tinggal di folder pengujian aplikasi pemakai. Saat mencari tombol di pohon render pengujian, cocokkan label aksesibilitas secara persis agar judul atau pesan dialog tidak tertukar dengan tombol.
14. Perapian hanya menata cara penulisan kode agar rapi dan tidak boilerplate; perapian tidak boleh mengganti tujuan atau maksud fungsi, menambah fitur baru, atau mengubah perilaku fungsi. Perapian dalam satu file wajib mempertahankan nilai konfigurasi, urutan, opsi API, dan cleanup secara persis; satukan hanya bentuk yang perilakunya sama persis (sumber tunggal dari larik konfigurasi, helper konfigurasi lokal, satu jalur mulai dan berhenti, dan pemakaian ulang variabel turunan). Entri gaya yang nilainya sama dengan gaya dasar boleh dihapus, tetapi prop pada tipe komponen yang masih diteruskan pemanggil tidak dihapus hanya karena tidak lagi dibaca; pertahankan kontrak antarfile kecuali pengguna secara eksplisit meminta pemanggil ikut dibersihkan (lihat bagian Pola perapian dalam satu file tanpa mengubah perilaku).
15. Sebelum menyarankan helper baru atau menulis ulang ekstraksi/validasi/normalisasi, cari dan periksa helper yang sudah ada beserta implementasi, tipe input-output, pemakai, dan pengujiannya. Gunakan helper yang kontraknya sudah mencakup kebutuhan; perluas helper yang ada hanya bila tanggung jawabnya tetap sama dan kontrak pemakai lamanya terjaga. Jangan menebak cakupan dari nama helper, jangan mengulang pekerjaan helper di pemanggil, dan jangan memaksakan abstraksi untuk logika satu kali.
