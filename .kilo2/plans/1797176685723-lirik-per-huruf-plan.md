# Rencana: Lirik Berjalan Per Huruf (Karaoke) pada Layar Pemutar Musik

## Sumber dan klasifikasi

- Sumber: `keluhan.md:3` — "lirik : cara agar lirik nya bisa berjalan gitu jadi yang berwarna bukan satu baris langsung tapi perlahan perhuruf".
- Klasifikasi: **Peningkatan UI/UX** (tampilan/pengalaman penggunaan), bukan bug. Skill `pengelolaan-keluhan` dan `panduan-log` sudah dimuat pada sesi perencanaan ini.
- Keputusan yang diadopsi: **per huruf** dengan interpolasi (pengisian proporsional) dari waktu mulai baris aktif ke waktu mulai baris berikutnya, lalu ke `duration` lagu untuk baris terakhir. Interval update posisi yang diadopsi: **100 ms** (rekomendasi pada sesi perencanaan; pengguna meminta rencana dibuat tanpa memilih interval lain).

## Kondisi saat ini (terverifikasi)

- Baris lirik digambar sebagai satu `Text` utuh per baris; baris aktif langsung berwarna aksen + tebal penuh — `src/app/pemutar-musik.tsx:361`.
- Data lirik hanya menyimpan waktu mulai per baris (`teks` + `waktuMulai`) — `src/utils/lirik.ts:5`. Waktu akhir baris tidak disimpan, tetapi dapat diturunkan dari baris berikutnya.
- Stempel waktu per kata format `<mm:ss.xx>` dibuang parser — `src/utils/lirik.ts:37`; rencana ini tidak mengubahnya.
- Posisi putar dari `useProgress()` memakai interval bawaan 1000 ms — `node_modules/react-native-track-player/src/hooks/useProgress.ts:18`, dipakai di `src/app/pemutar-musik.tsx:54` (sudah mengekstrak `position` dan `duration`; hook juga me-reset posisi ke 0 saat lagu berganti — `node_modules/react-native-track-player/src/hooks/useProgress.ts:21`).
- Gulir otomatis lirik bergantung pada indeks baris aktif, bukan isi baris — `src/app/pemutar-musik.tsx:204`; tidak perlu diubah. Efek warna per huruf bukan animasi gerak, jadi preferensi kurangi gerak (`gerakDikurangi` di `src/app/pemutar-musik.tsx:68`) tidak memengaruhinya; perilaku gulirnya tetap seperti sekarang.
- Pengambilan lirik di `src/store/musik-store.ts:797` kini mempunyai penjaga sesi (`sesiLirik`/`sesiPengambilanIni` di `src/store/musik-store.ts:799`, diperiksa lagi sebelum `set` di `src/store/musik-store.ts:897`) dan satu kali coba ulang saat DNS gagal (`src/store/musik-store.ts:848`). Hasil lirik lagu lama dibuang sebelum masuk `barisLirik`, jadi helper pada rencana ini tidak pernah menerima campuran lirik dua lagu; store tidak perlu diubah.
- Test pemutar hanya menguji render tanpa crash dengan `barisLirik: []` — `test/pemutar_musik.test.tsx:85`, dan mock `useProgress`-nya mengabaikan argumen interval — `test/pemutar_musik.test.tsx:35`.

## Desain

### 1. Helper murni baru di `src/utils/lirik.ts`

Tambahkan fungsi mengikuti pola `indeksBarisLirikAktif` di `src/utils/lirik.ts:70`:

```ts
export function jumlahHurufTerwarnai(
  daftarBaris: BarisLirik[],
  indeksAktif: number,
  posisiDetik: number,
  durasiDetik: number,
): number
```

Semantik persis yang harus diimplementasikan:

1. Kembalikan `0` bila `indeksAktif` di luar rentang, `posisiDetik` bukan bilangan finite (terhingga) atau negatif, atau `waktuMulai` baris aktif `null` (lirik polos).
2. Teks tampilan baris adalah `baris.teks === '' ? ' ' : baris.teks`, dan panjangnya dihitung per code point memakai `Array.from(...)` agar emoji tidak terpotong di tengah saat dibagi memakai `slice`.
3. Bila panjang teks tampilan adalah 1 code point (misalnya penanda jeda `♫`/`♪` dari `src/utils/lirik.ts:38`), kembalikan `1` selama baris itu aktif.
4. Waktu akhir baris ditentukan berurutan:
   - `waktuMulai` baris berikutnya pada `daftarBaris[indeksAktif + 1]`, bila ada dan lebih besar dari waktu mulai baris aktif;
   - bila tidak, `durasiDetik`, bila lebih besar dari waktu mulai baris aktif;
   - bila tidak, durasi baris sebelumnya (`waktuMulaiAktif - waktuMulaiSebelumnya`) sebagai perkiraan baris terakhir, bila nilai itu positif;
   - bila semua tidak tersedia, kembalikan panjang teks penuh (perilaku lama).
5. Bila waktu akhir `<=` waktu mulai (misalnya dua baris berstempel sama), kembalikan panjang penuh agar tidak ada pembagian nol/`NaN`.
6. Selain itu: `pecahan = clamp((posisiDetik - waktuMulai) / (waktuAkhir - waktuMulai), 0, 1)`, hasilnya `Math.floor(pecahan × panjang)`. Tepat pada waktu mulai hasilnya `0`; melewati waktu akhir hasilnya panjang penuh.

Catatan perilaku yang melekat pada desain ini (tanpa kode tambahan):

- Murni turunan posisi, jadi *seek* (loncat posisi) maju/mundur langsung benar dan *pause* (jeda) membekukan batas warna.
- Spasi ikut dihitung sebagai satu code point; ini disengaja agar pajangnya mengikuti proporsi waktu.
- Baris yang sudah lewat tidak diubah perilakunya: tetap gaya tidak aktif seperti sekarang.

### 2. Render baris aktif sebagai dua `Text` bersarang

Di `src/app/pemutar-musik.tsx`, sebelum `map` pada blok lirik `src/app/pemutar-musik.tsx:361`, hitung sekali memakai `useMemo` (mengikuti pola `indeksBarisAktif` di `src/app/pemutar-musik.tsx:169`):

```ts
const jumlahTerwarnai = useMemo(
  () => jumlahHurufTerwarnai(barisLirik, indeksBarisAktif, position, duration),
  [barisLirik, indeksBarisAktif, position, duration],
);
```

Pada baris aktif saja, pecah teks tampilan yang sama seperti di helper menjadi dua bagian memakai `Array.from(teksTampilan).slice(0, jumlahTerwarnai)` dan `.slice(jumlahTerwarnai)`, lalu render keduanya sebagai `Text` anak di dalam `Text` induk yang sama (induk tetap memakai `styles.lyricsText` dan `onLayout` yang ada):

- bagian terwarnai: `color: theme.accent`, `fontWeight: 'bold'` (sama persis dengan gaya aktif saat ini; `theme.accent` bernilai `#1DB954`, hijau aksen di `src/app/pemutar-musik.tsx:41`);
- bagian belum terwarnai: `color: theme.textSecondary`, `fontWeight: 'normal'`.

Baris non-aktif (termasuk semua baris lirik polos, karena `indeksBarisAktif` bernilai -1) dirender persis seperti sekarang. Import `jumlahHurufTerwarnai` ditambahkan pada import yang sudah ada dari `@/utils/lirik` di `src/app/pemutar-musik.tsx:28`.

### 3. Interval posisi 100 ms

Ubah `const { position, duration } = useProgress();` di `src/app/pemutar-musik.tsx:54` menjadi `useProgress(100)`. Efek samping yang diterima: seluruh layar pemutar render ulang 10 kali/detik selama layar terbuka (polling berhenti saat komponen unmount), dan slider/label waktu yang memakai `position` yang sama ikut lebih halus. Jangan tambahkan memoisasi komponen baris pada pekerjaan ini kecuali keluhan jank terbukti di perangkat (di luar lingkup).

## Langkah implementasi (untuk agen implementasi)

1. Tambahkan unit test baru untuk `jumlahHurufTerwarnai` di `test/lirik.test.ts` terlebih dahulu untuk kasus pada bagian Verifikasi di bawah, lalu implementasikan helper di `src/utils/lirik.ts` sampai lolos.
2. Ubah render baris aktif di `src/app/pemutar-musik.tsx` sesuai Desain 2 dan interval pada Desain 3. Jangan mengubah parser/store, efek gulir otomatis, maupun log lama mana pun (skill `panduan-log`: helper murni mengikuti preseden `indeksBarisLirikAktif` yang juga tanpa log; log gulir yang ada di `src/app/pemutar-musik.tsx:239` dibiarkan utuh).
3. Periksa bahwa tidak ada perubahan pada `src/store/musik-store.ts` dan `src/utils/lirik.ts` selain penambahan helper murni.
4. Jalankan verifikasi non-build (bagian Verifikasi). Jangan menjalankan build lokal dan jangan memicu GitHub Actions (aturan `.agents/rules/build_hanya_github_actions.md`).

## Kriteria penerimaan

- Pada baris aktif lirik tersinkron, hanya huruf yang sudah terlewati yang berwarna aksen tebal; sisanya abu-abu; batas warna maju huruf demi huruf mengikuti posisi putar.
- *Seek* ke tengah lagu menempatkan batas warna dengan benar secara instan; *pause* membekukan batas; tidak ada animasi/timer yang meleset dari posisi.
- Baris terakhir terisi bertahap memakai durasi lagu, dan tetap berfungsi (fallback durasi baris sebelumnya / penuh) bila durasi belum tersedia.
- Lirik polos dan baris non-aktif tampil persis seperti sebelum perubahan; gulir otomatis, slider, dan kontrol lain tidak berubah perilaku.
- Penanda jeda satu huruf (`♪`) tetap terlihat berwarna selama masa jeda.

## Risiko dan mitigasi

- Render ulang 10 kali/detik dapat terasa berat pada perangkat lambat: diterima untuk layar pemutar; bila jank terbukti di perangkat, tindak lanjut terpisah adalah interval 250 ms atau memoisasi komponen baris (di luar rencana ini).
- Baris terakhir memakai estimasi dapat selesai lebih cepat/lambat dari nyanyian sebenarnya: diterima sebagai perkiraan, dan hanya memengaruhi baris terakhir saat `duration` adalah 0.
- Baris panjang yang terbungkus (wrap) beberapa baris visual: `Text` bersarang tetap satu paragraf yang sama, sehingga bungkus dan `onLayout` tidak berubah.
- Porsi huruf tebal yang bertambah dapat sedikit menggeser lebar teks dan memicu `onLayout` ulang; penjaga nilai sama di `catatPosisiBarisLirik` (`src/app/pemutar-musik.tsx:174`) dan penjaga indeks tergulir (`src/app/pemutar-musik.tsx:218`) mencegah gulir berulang, jadi dampaknya hanya kemungkinan pergeseran bungkus sesaat pada baris yang sangat panjang — diterima untuk pekerjaan ini.

## Di luar lingkup

- Menyimpan stempel waktu per kata `<...>` (presisi per kata sejati) atau mengubah parser di `src/utils/lirik.ts:37`.
- Perubahan pada pengambilan lirik di `src/store/musik-store.ts:797` (termasuk penjaga sesi dan coba ulang DNS di dalamnya) dan pada tampilan lirik polos.
- Mewarnai baris yang sudah lewat dengan gaya berbeda.

## Verifikasi

Unit test baru di `test/lirik.test.ts` untuk `jumlahHurufTerwarnai` wajib mencakup:

1. Sebelum/se tepat pada waktu mulai baris aktif: `0`.
2. Tengah baris proporsional: baris 10 detik–20 detik berisi 10 code point, posisi 15 detik menghasilkan `5`.
3. Tepat pada waktu mulai baris berikutnya dan sesudahnya: tidak melebihi panjang teks (terclamp penuh).
4. Baris terakhir memakai `durasiDetik` sebagai akhir.
5. Baris terakhir dengan `durasiDetik` 0 memakai durasi baris sebelumnya; tanpa keduanya menghasilkan panjang penuh.
6. Dua baris berstempel sama: hasil panjang penuh, tanpa `NaN`.
7. Lirik polos (`indeksAktif` -1 / `waktuMulai` null) dan posisi `NaN`/negatif: `0`.
8. Baris penanda jeda satu huruf: `1` selama aktif.
9. Teks berisi emoji: jumlah tidak pernah membelah satu code point.

Perintah yang dijalankan agen implementasi (non-build):

```bash
npx jest test/lirik.test.ts test/pemutar_musik.test.tsx
npx eslint .
npx tsc --noEmit
```

Setelah itu serahkan build kepada pengguna. Pengguna menjalankan sendiri workflow Android dari halaman GitHub Actions dan memasang APK baru, lalu memeriksa urutan ini di perangkat:

1. Putar lagu dengan lirik tersinkron: pada baris aktif hanya huruf yang sudah terlewati yang berwarna aksen tebal, sisanya abu-abu, dan batasnya maju sedikit-sedikit mengikuti nyanyian.
2. *Seek* ke tengah baris yang sedang berjalan: batas warna langsung berada di posisi yang benar, bukan mengulang dari awal baris.
3. *Pause* di tengah baris: batas warna berhenti; putar kembali: batas melanjutkan dari posisi yang sama.
4. Lagu berganti: lirik lagu baru tampil tanpa sisa warna baris lagu sebelumnya, dan gulir otomatis tetap bekerja.
5. Lagu dengan lirik polos (tanpa waktu): tampilan tidak berubah dari sebelumnya, tidak ada baris yang berwarna aktif.
6. Bagian jeda musik bertanda `♪`: penanda terlihat berwarna selama jeda sampai vokal masuk lagi.

Perilaku di perangkat tidak terverifikasi sampai langkah manual pengguna ini selesai; test otomatis di atas hanya memverifikasi perhitungan helper dan render tanpa crash.
