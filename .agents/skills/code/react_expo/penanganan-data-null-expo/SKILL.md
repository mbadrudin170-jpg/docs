---
name: penanganan-data-null-expo
description: Gunakan saat menangani nilai null, undefined, data kosong, atau respons tidak valid dalam aplikasi React Native Expo, termasuk API, state, props, navigasi, penyimpanan lokal, dan komponen UI.
---

# Penanganan Data Null pada React Native Expo

## Tujuan

Menstandarkan cara menemukan, memodelkan, memvalidasi, dan menangani nilai `null`, `undefined`, data kosong, serta data tidak valid pada aplikasi React Native Expo. Tujuannya menjaga aplikasi tidak crash, tidak menampilkan data yang keliru, dan tidak menyembunyikan masalah dengan fallback atau type assertion yang tidak tepat.

Skill ini berlaku untuk TypeScript/JavaScript, React, React Native, Expo Router, state management, API, penyimpanan lokal, dan integrasi native module.

## Pemicu Penggunaan

Gunakan skill ini saat:

- Muncul error seperti `Cannot read properties of null/undefined`, `possibly null`, atau `possibly undefined`.
- Data dari API, database, cache, AsyncStorage, SecureStore, atau native module kadang tidak tersedia.
- Komponen menerima props opsional atau objek yang propertinya tidak selalu tersedia.
- State belum terisi ketika komponen pertama kali dirender.
- Parameter route atau hasil navigasi tidak tersedia atau formatnya tidak sesuai.
- Daftar, gambar, profil, atau detail tidak tampil ketika nilainya kosong.
- TypeScript meminta pemeriksaan null, tetapi solusi yang diusulkan hanya menambahkan `!`, `as`, `any`, atau fallback umum.
- Aplikasi menampilkan layar kosong, nilai `undefined`, atau data lama ketika proses pemuatan gagal.

## Makna Nilai yang Harus Dibedakan

Jangan menganggap semua nilai yang terlihat kosong memiliki arti yang sama.

| Kondisi              | Makna                                                                                   | Penanganan umum                                              |
| -------------------- | --------------------------------------------------------------------------------------- | ------------------------------------------------------------ |
| `null`               | Nilai secara eksplisit dinyatakan tidak ada.                                            | Tangani sesuai kontrak data.                                 |
| `undefined`          | Nilai belum ditetapkan, properti tidak diberikan, atau hasil pencarian tidak ditemukan. | Periksa apakah nilai opsional atau data belum tersedia.      |
| Properti tidak ada   | Respons tidak menyertakan field tersebut.                                               | Periksa kontrak API dan kebutuhan kompatibilitas.            |
| `""`                 | String tersedia tetapi kosong.                                                          | Tentukan apakah kosong diperbolehkan atau harus divalidasi.  |
| `[]`                 | Daftar tersedia tetapi tidak memiliki item.                                             | Tampilkan kondisi kosong, bukan kondisi loading.             |
| `0`                  | Angka nol yang valid.                                                                   | Jangan tertukar dengan data yang hilang.                     |
| `false`              | Nilai boolean yang valid.                                                               | Jangan menggantinya dengan nilai default hanya karena falsy. |
| Data tidak valid     | Nilai tersedia, tetapi bentuk atau isinya tidak sesuai kontrak.                         | Validasi dan tangani sebagai kesalahan data.                 |
| Belum selesai dimuat | Data belum memiliki hasil karena proses asynchronous masih berjalan.                    | Tampilkan status loading/hydration yang sesuai.              |

Perhatikan bahwa `null`, `undefined`, string kosong, array kosong, angka nol, dan `false` dapat memiliki arti bisnis yang berbeda. Jangan menyatukannya menjadi satu kondisi tanpa memeriksa kontrak fitur.

## Prinsip Wajib

1. Temukan sumber nilai yang berpotensi null sebelum mengubah kode.
2. Telusuri aliran data dari sumber hingga komponen yang menggunakannya.
3. Modelkan kemungkinan nilai kosong pada tipe TypeScript secara eksplisit.
4. Validasi data dari luar batas aplikasi sebelum memperlakukannya sebagai tipe internal.
5. Bedakan data belum dimuat, data kosong, data tidak ditemukan, dan proses gagal.
6. Pilih fallback berdasarkan makna bisnis, bukan sekadar agar error TypeScript hilang.
7. Pertahankan perilaku valid seperti angka nol, boolean false, dan string kosong apabila memang diizinkan.
8. Jangan mengubah `tsconfig`, menonaktifkan strict null checking, atau melonggarkan aturan ESLint untuk menghindari penanganan null.
9. Jangan memakai `any`, type assertion paksa, atau non-null assertion sebagai pengganti validasi.
10. Jangan mengubah error jaringan, parse, permission, atau native menjadi `null` secara diam-diam.
11. Pertahankan kontrak API dan perilaku fitur yang sudah benar.
12. Ikuti library dan pola state management yang sudah dipakai proyek; jangan menambahkan dependency baru tanpa kebutuhan dan persetujuan.

## Alur Investigasi dan Perbaikan

### 1. Temukan sumber nilai

Identifikasi asal data dan semua titik transformasinya, misalnya:

- Respons API dan hasil parsing JSON.
- Database SQLite atau layanan backend.
- Cache, AsyncStorage, SecureStore, atau penyimpanan lainnya.
- Props dari parent component.
- Parameter route dari Expo Router.
- State lokal, Zustand, Redux, Context, atau state management lain.
- Hasil native module melalui Expo Modules API.
- Nilai hasil pencarian seperti `find()`, `findIndex()`, atau akses indeks array.
- Hasil pemetaan, filter, transformasi, dan deserialisasi.

Baca implementasi pemanggil dan penerima. Jangan memperbaiki komponen tampilan saja apabila akar masalah sebenarnya berasal dari respons API, penyimpanan, atau transformasi data.

### 2. Periksa tipe dan kontrak data

- Baca interface/type, tipe hasil fungsi, DTO, schema, dan model yang benar-benar digunakan.
- Periksa apakah field wajib, opsional, nullable, atau dapat dihilangkan dari respons.
- Periksa tipe hasil operasi yang mungkin tidak menemukan data, seperti `Array.find()` yang dapat menghasilkan `undefined`.
- Periksa apakah kontrak backend membedakan field yang tidak dikirim dengan field yang dikirim bernilai `null`.
- Jangan mempersempit tipe hanya agar pemeriksaan TypeScript lolos jika data runtime masih dapat kosong.

Contoh tipe eksplisit:

```ts
type User = {
  id: string;
  name: string;
  avatarUrl?: string | null;
};

type UserResponse = User | null;
```

Contoh ini bersifat konseptual. Sesuaikan tipe dengan kontrak API aktual proyek.

### 3. Validasi batas data

Data dari jaringan, penyimpanan, deep link, atau native module adalah data runtime. Deklarasi TypeScript tidak otomatis memvalidasi bentuk data tersebut.

- Perlakukan data eksternal sebagai `unknown` jika bentuknya belum terjamin.
- Periksa status HTTP sebelum membaca respons sebagai data sukses.
- Validasi bahwa nilai adalah object, array, string, number, boolean, atau bentuk lain sesuai kontrak.
- Periksa field wajib dan nullable sebelum memasukkannya ke model internal.
- Gunakan schema validator yang sudah tersedia di proyek jika ada.
- Jangan menambah Zod, Valibot, atau library validasi lain hanya untuk satu perbaikan tanpa meninjau dependency dan meminta persetujuan bila diperlukan.
- Tangani kegagalan parsing JSON secara terpisah dari kondisi respons sukses yang memang berisi `null`.

Jangan menganggap generic pada `response.json()`, deklarasi interface, atau `as User` sebagai validasi runtime.

#### Validasi baris backend HTTP dengan Zod

Bila proyek memakai pustaka validasi skema seperti Zod untuk respons JSON atau baris database jarak jauh, perlakukan skema sebagai satu sumber kebenaran bentuk data dan jangan menulis type guard manual kolom per kolom sebagai penggantinya. Pola ini melengkapi aturan validasi bentuk baris pada skill `sqlite-expo` untuk sumber SQLite; untuk backend HTTP, sesuaikan dengan kontrak kolom dan perilaku galat klien yang dipakai proyek.

1. Definisikan satu skema object per bentuk baris atau DTO yang benar-benar dibaca aplikasi, lengkap dengan aturan yang sama seperti kontrak data: string wajib tidak kosong untuk identifier dan nama wajib, field nullable dinyatakan nullable secara eksplisit, angka memakai batas yang bermakna, dan nilai enum memakai daftar nilai yang sah.
2. Turunkan tipe TypeScript baris dari skema dengan `z.infer`, bukan mendefinisikan tipe manual terpisah untuk bentuk yang sama. Tipe hasil turunan yang dikembalikan validator adalah tipe yang boleh mengalir ke pemetaan model aplikasi; jangan menambahkan definisi ganda yang dapat berubah tidak sinkron.
3. Periksa data mentah yang tipenya `unknown` dengan `safeParse`. Hanya gunakan properti `data` setelah `success` bernilai true, lalu petakan ke model aplikasi melalui fungsi pemetaan yang jelas. Pada cabang gagal, baris tidak boleh dipakai sebagai data sukses; tangani sesuai kontrak fitur, misalnya dilewati satu per satu untuk daftar yang toleran atau dilempar sebagai error untuk operasi tunggal dan mutasi.
4. Jaga kontrak kolom antara permintaan dan skema. Untuk kueri yang dapat memilih kolom, pilih hanya kolom yang divalidasi skema dan benar-benar dibutuhkan aplikasi; hindari wildcard yang mengambil semua kolom bila daftar kolom sudah diketahui. Kolom ekstra dari respons object Zod dibuang secara bawaan, tetapi wildcard tetap menyembunyikan perubahan kontrak dan mengambil data yang tidak perlu.
5. Pertahankan lapisan keamanan berlapis dan jangan saling menggantikan: tipe database pada klien membantu pemeriksaan saat kompilasi, skema Zod memvalidasi data runtime yang belum dipercaya, constraint dan kebijakan keamanan baris pada server menegakkan aturan di database, dan pemeriksaan status atau galat dari klien tetap membedakan gagal jaringan atau server dari data yang memang kosong. Deklarasi tipe saja bukan bukti data runtime sudah valid.
6. Pada cabang validasi gagal yang perlu dicatat, catat informasi ringkas yang aman seperti nama entitas dan jumlah isu dari variabel yang sudah dijadikan variabel terlebih dahulu, bukan seluruh payload, token, atau isi baris mentah. Jangan mengubah kegagalan validasi menjadi daftar kosong secara diam-diam bila pemanggil membutuhkan sinyal kegagalan.
7. Periksa perilaku versi pustaka aktual sebelum memakai API validasi: pada Zod 4, angka tak hingga sudah ditolak secara bawaan sehingga modifier lama yang deprecated tidak boleh dipertahankan, parsing object membuang kolom yang tidak dinyatakan dalam skema, dan enum TypeScript dapat dipakai langsung sebagai daftar nilai bila tipenya kompatibel. Jangan menebak perilaku ini dari versi lain.
8. Tambahkan atau perbarui pengujian untuk baris valid, baris dengan field wajib hilang atau kosong, tipe kolom yang salah, nilai nullable, dan respons daftar yang berisi campuran baris valid dan tidak valid. Periksa juga daftar kolom yang diminta kueri bila klien mendukung pencatatan rantai panggilan pada pengujian.

### 4. Gunakan pemeriksaan null yang tepat

Gunakan pemeriksaan eksplisit sesuai nilai yang hendak ditangani.

```ts
function getUserName(user: User | null | undefined): string {
  if (user == null) {
    return 'Pengguna tidak tersedia';
  }

  return user.name;
}
```

Pemeriksaan `user == null` menangani kedua nilai `null` dan `undefined`. Gunakan pemeriksaan ini hanya ketika kedua kondisi memang memiliki penanganan yang sama.

Jangan memakai pemeriksaan truthy secara sembarangan:

```ts
// Salah jika angka 0 merupakan nilai yang valid.
if (!quantity) {
  return 'Jumlah tidak tersedia';
}

// Benar jika hanya null/undefined yang berarti tidak tersedia.
if (quantity == null) {
  return 'Jumlah tidak tersedia';
}
```

### 5. Pilih operator secara sadar

**Optional chaining (`?.`)**

Gunakan untuk mengakses properti atau fungsi pada jalur yang memang opsional.

```ts
const city = user?.profile?.address?.city;
```

Optional chaining tidak memvalidasi bentuk object dan tidak otomatis membuat data wajib menjadi aman. Jangan menggunakannya di seluruh alur hanya untuk menghilangkan error tanpa memahami mengapa data bisa tidak tersedia.

**Nullish coalescing (`??`)**

Gunakan ketika fallback hanya diperlukan untuk `null` atau `undefined`.

```ts
const displayName = user?.name ?? 'Tanpa nama';
const volume = settings?.volume ?? 0;
```

**Logical OR (`||`)**

Operator ini juga menggunakan fallback untuk nilai falsy seperti `0`, `false`, dan string kosong. Gunakan hanya bila semua nilai tersebut memang harus dianggap tidak tersedia.

Jangan mengganti `??` dengan `||` tanpa memahami dampak terhadap data valid.

**Non-null assertion (`!`) dan type assertion (`as`)**

Jangan memakai `user!` atau `value as User` hanya untuk membungkam TypeScript. Assertion tidak melakukan pemeriksaan runtime. Gunakan hanya jika ada jaminan yang benar-benar terbukti dan tidak dapat dinyatakan lebih baik melalui tipe atau guard; jelaskan alasannya.

### 6. Bedakan status asynchronous

Jangan menggunakan satu nilai `null` untuk mewakili loading, gagal, kosong, dan belum diinisialisasi.

Gunakan model status yang eksplisit. Contoh:

```ts
type LoadState<T> =
  | { status: 'idle' }
  | { status: 'loading' }
  | { status: 'success'; data: T }
  | { status: 'error'; error: Error };

type UsersState = LoadState<User[]>;
```

Saat merender, tangani setiap status secara eksplisit:

```tsx
if (state.status === 'idle' || state.status === 'loading') {
  return <LoadingView />;
}

if (state.status === 'error') {
  return <ErrorView message={state.error.message} />;
}

if (state.data.length === 0) {
  return <EmptyUsersView />;
}

return <UsersList users={state.data} />;
```

Pola ini hanya contoh. Pertahankan struktur state management yang telah dipilih proyek. Untuk query library, gunakan status dan kemampuan library versi aktual; jangan membuat state duplikat yang bertentangan dengan cache query.

Jika refresh gagal tetapi data cache masih tersedia, pertimbangkan mempertahankan konten lama sambil menampilkan indikator error refresh secara terpisah. Jangan menghapus data valid hanya karena permintaan terbaru gagal.

#### Memuat daftar sekali saat aplikasi mulai pada store

Bila sebuah store Zustand (atau store in-memory sejenis) harus mengisi daftarnya dari repository atau backend tepat satu kali saat aplikasi mulai, bedakan tiga keadaan berikut secara eksplisit: belum pernah dimuat, sudah dimuat dengan hasil kosong yang sah, dan pemuatan gagal.

1. Mulai daftar dari `[]` dan sediakan satu flag, yaitu penanda boolean terpisah bernama `sudahDimuat<Entitas>`, yang mulai `false`. Penanda ini bukan panjang daftar dan bukan isi daftar awal.
2. Sediakan aksi muat sekali yang hanya bekerja saat penanda masih `false`: catat penanda dan jumlah daftar saat ini sebagai variabel lalu log, keluar segera bila penanda sudah `true`, dan bila belum, ambil data dari repository, catat jumlah hasil sebagai variabel lalu log, lalu tetapkan daftar beserta penanda `true` dalam satu `set`. Hanya hasil sukses yang menetapkan penanda; pada cabang `catch`, catat pesan kesalahan dari `ambilPesanKesalahan` sebagai variabel lalu log, dan biarkan penanda tetap `false` agar pemanggilan berikutnya dapat mencoba lagi.
3. Jangan menetapkan penanda sebelum pengambilan data berhasil dan jangan menetapkannya di dalam `catch`.
4. Jangan memakai panjang daftar sebagai penanda sudah dimuat. Daftar kosong yang sah dari backend terlihat sama dengan belum pernah dimuat, sehingga muat berulang terjadi; daftar awal berisi data contoh selalu terlihat sudah ada isinya, sehingga muat dari backend tidak pernah berjalan. Keduanya adalah pola yang tidak diinginkan.
5. Bila muat paksa diperlukan, pisahkan aksinya dari aksi muat sekali: aksi paksa selalu mengambil dari repository dan menetapkan penanda `true` sesudah berhasil, sedangkan aksi muat sekali memeriksa penanda lebih dulu. Keduanya wajib menyimpan hasil repository ke daftar; mengambil data lalu membuang hasilnya adalah pola yang tidak diinginkan.
6. Bila nama aksi store sama dengan nama fungsi repository yang diimpor, beri alias pada import dengan akhiran `DiRepo` mengikuti pola alias yang sudah ada pada store tersebut, misalnya `ambilSemuaApkDiRepo`, lalu simpan hasil pemanggilan alias itu ke daftar. Jangan biarkan hasil pemanggilan hilang karena namanya tertutup oleh nama aksi store.
7. Panggil aksi muat sekali dari satu titik pemuatan awal yang ditetapkan, misalnya efek layout root bersama pemuatan tema dan sesi yang sudah ada, cukup satu kali. Callback efek wajib mencantumkan identitas aksi stabil dari store sebagai dependensi agar sesuai aturan pemeriksaan efek; jangan menambah pemanggil kedua tanpa kebutuhan.

Contoh terpasang berikut hanya membuktikan pola, bukan norma yang mengunci nama entitas pada proyek lain: pada `src/store/apk-store.ts:17` penanda `sudahDimuatApk` mulai `false` dengan `daftarApk: []` di `src/store/apk-store.ts:26`; aksi `muatApk` di `src/store/apk-store.ts:34` memeriksa penanda lebih dulu dan hanya menetapkannya pada sukses; dan pemanggilannya terjadi sekali di efek layout root pada `src/app/_layout.tsx:36`.

Tes yang wajib menyertai pola ini: pemanggilan pertama menyimpan hasil repository ke daftar dan menetapkan penanda; pemanggilan kedua berhenti tanpa memanggil repository lagi; hasil kosong yang sah dari repository tetap menetapkan penanda sehingga tidak dimuat ulang; kegagalan repository meninggalkan penanda `false` dan pemanggilan berikutnya dapat mencoba lagi; titik pemuatan awal memanggil aksi muat sekali tepat satu kali.

### 7. Penanganan pada React Native UI

**Props dan komponen anak**

- Tentukan apakah prop wajib, opsional, atau nullable.
- Beri fallback di komponen yang memiliki tanggung jawab presentasi hanya bila fallback tersebut sesuai desain.
- Jangan menyamarkan data wajib yang hilang dengan string kosong tanpa alasan.
- Jangan membuat nilai default yang mengubah arti data bisnis.

**FlatList dan daftar**

- Pastikan prop `data` selalu menerima array sesuai kontrak komponen.
- Pisahkan loading, error, empty, dan content.
- Gunakan `ListEmptyComponent` untuk kondisi kosong yang benar-benar sudah dipastikan.
- Jangan langsung memakai `data ?? []` jika itu membuat keadaan belum dimuat atau gagal terlihat seperti daftar kosong.
- Periksa item yang mungkin null sebelum mengakses propertinya. Jika API seharusnya tidak mengirim item null, cari dan tangani sumber data yang melanggar kontrak.

**Render kondisional**

Hindari pola `items.length && <List />` jika nilai nol dapat tampil sebagai teks `0`. Gunakan kondisi boolean eksplisit:

```tsx
{
  items.length > 0 ? <UsersList users={items} /> : <EmptyUsersView />;
}
```

Pilih kondisi loading/error terlebih dahulu sebelum memutuskan bahwa daftar memang kosong.

**Gambar dan media**

- Periksa apakah URI kosong, null, undefined, atau tidak valid sebelum dipakai sebagai sumber gambar.
- Gunakan placeholder yang benar-benar tersedia pada proyek.
- Tangani kegagalan pemuatan gambar melalui callback/keadaan komponen yang benar-benar mengganti sumber gambar.
- Jangan menganggap optional chaining pada URI menjamin file dapat dibuka.
- Jangan mengubah seluruh error media menjadi status "tidak ada gambar" jika penyebabnya justru izin, file hilang, atau URI salah.

### 8. Penyimpanan Lokal dan Hydration

Untuk AsyncStorage, SecureStore, SQLite, atau penyimpanan lain:

1. Bedakan data belum dibaca dari data yang sudah dibaca tetapi memang tidak ada.
2. Tangani penolakan Promise dan kegagalan parsing secara terpisah.
3. Validasi data lama sebelum digunakan karena versi schema dapat berubah setelah pembaruan aplikasi.
4. Jika ada migrasi, lakukan migrasi secara eksplisit dan pertahankan data yang masih dapat dipulihkan.
5. Jangan menganggap nilai default berarti hydration telah selesai.
6. Jika navigasi atau UI bergantung pada status autentikasi/onboarding, tunggu proses pemuatan status selesai sebelum mengambil keputusan yang berpotensi mengalihkan pengguna.
7. Jangan menghapus data tersimpan hanya karena parsing gagal tanpa mekanisme pemulihan dan pemahaman dampaknya.

### 9. Parameter Navigasi dan Integrasi Native

**Expo Router**

- Periksa keberadaan dan bentuk parameter route sebelum menggunakannya.
- Validasi parameter yang wajib, termasuk format ID, nilai enum, dan parameter array.
- Tampilkan penanganan yang sesuai jika parameter wajib tidak ada atau tidak valid.
- Jangan memakai string kosong sebagai pengganti ID wajib tanpa alasan.

**Native module**

- Bedakan modul native tidak tersedia, fungsi native mengembalikan null yang sah, dan fungsi native melempar error.
- Gunakan pola wrapper yang sudah diterapkan proyek, misalnya pemeriksaan hasil `requireOptionalNativeModule`.
- Jangan mengubah modul yang tidak tersedia menjadi data sukses kosong jika fitur sebenarnya wajib.
- Jika tugas menyentuh Expo Modules API Kotlin, baca juga skill `expo-modules-native-integration`.

### 10. Error dan Logging

- Tangkap error sebagai `unknown` lalu lakukan pemeriksaan tipe sebelum mengakses properti error.
- Jangan menggunakan `catch { return null; }` untuk semua jenis kegagalan.
- Bedakan "data memang tidak ada" dengan "gagal mengambil data".
- Catat sumber, operasi, status, dan ID yang aman untuk diagnosis.
- Jangan mencatat token, password, data pribadi, atau isi rahasia dari storage/API.
- Jangan menampilkan stack trace mentah atau detail internal kepada pengguna akhir. Gunakan pesan UI yang sesuai dan simpan detail teknis pada kanal debugging yang aman.

## Pola Perbaikan yang Harus Dihindari

| Pola bermasalah                                     | Risiko                                                          | Pendekatan yang benar                               |
| --------------------------------------------------- | --------------------------------------------------------------- | --------------------------------------------------- |
| Menambahkan `!` di semua lokasi error               | Crash runtime tetap mungkin terjadi.                            | Tambahkan guard atau perbaiki tipe/kontrak.         |
| Mengubah banyak tipe menjadi `any`                  | Pemeriksaan tipe kehilangan manfaat.                            | Gunakan tipe eksplisit, `unknown`, dan type guard.  |
| `data ?? []` di semua tempat                        | Loading/error dapat tersamarkan sebagai data kosong.            | Modelkan status asynchronous terpisah.              |
| Menggunakan `value                                  |                                                                 | fallback` untuk angka/boolean                       | Nilai valid `0` dan `false` tertimpa. | Gunakan `??` atau pemeriksaan eksplisit sesuai makna. |
| `catch { return null; }`                            | Kegagalan jaringan/parse disalahartikan sebagai data tidak ada. | Bedakan hasil kosong dan error.                     |
| Menonaktifkan `strictNullChecks`                    | Masalah null tersembunyi secara luas.                           | Pertahankan strict checking dan perbaiki sumbernya. |
| Menambahkan fallback pada UI tanpa memeriksa sumber | Akar masalah data tidak ditemukan.                              | Telusuri alur dari sumber hingga UI.                |

## Langkah Kerja Saat Memperbaiki Kode

1. Baca aturan repository, README, MEMORI, konfigurasi TypeScript, ESLint, serta skill React Expo yang berkaitan.
2. Identifikasi versi Expo SDK, React Native, TypeScript, dan library data/state yang dipakai proyek.
3. Temukan diagnostic, stack trace, log, atau gejala dan catat path serta nomor baris.
4. Telusuri sumber data hingga titik penggunaan dan cari semua transformasi yang dapat menghasilkan null/undefined.
5. Tentukan arti bisnis dari setiap kondisi kosong dan cocokkan dengan kontrak API/storage/native.
6. Periksa apakah tipe sudah mewakili kemungkinan runtime dengan benar.
7. Pilih perbaikan paling kecil yang menjaga perilaku valid dan tidak menyembunyikan error.
8. Perbarui seluruh pemanggil atau komponen terkait bila kontrak data berubah.
9. Tambahkan atau perbarui test untuk kondisi null, undefined, data kosong, data invalid, dan kegagalan proses.
10. Jalankan `npx tsc --noEmit`, ESLint pada cakupan perubahan, serta test yang relevan sesuai aturan repository.
11. Periksa ulang diff agar tidak ada suppression, ignore, atau perubahan konfigurasi yang hanya menyembunyikan masalah.
12. Laporkan file/baris, akar masalah, perubahan, hasil verifikasi, dan keterbatasan.

Jangan menjalankan build lokal atau memicu GitHub Actions jika aturan repository melarangnya. Ikuti kebijakan build proyek yang aktif.

## Checklist Verifikasi

- [ ] Sumber nilai null/undefined sudah ditemukan.
- [ ] Arti null, undefined, properti hilang, empty string, array kosong, 0, dan false sudah dibedakan.
- [ ] Tipe TypeScript mewakili kontrak runtime dengan benar.
- [ ] Data eksternal divalidasi sebelum digunakan sebagai tipe internal.
- [ ] Tidak ada non-null assertion, type assertion, atau any yang ditambahkan hanya untuk menghilangkan error.
- [ ] Optional chaining dan nullish coalescing dipakai sesuai makna data.
- [ ] Loading, error, empty, dan content tidak dicampur.
- [ ] Kegagalan jaringan, parsing, permission, atau native tidak disamarkan sebagai data kosong.
- [ ] UI memiliki fallback yang sesuai dan aset fallback benar-benar tersedia.
- [ ] Hydration dan lifecycle asynchronous telah dipertimbangkan.
- [ ] Kasus null/undefined dan data valid seperti 0/false sudah diuji.
- [ ] TypeScript, ESLint, dan test relevan sudah dijalankan atau keterbatasannya dilaporkan.
- [ ] Aturan linter dan strict null checking tetap dipertahankan.
- [ ] Tidak ada perubahan di luar cakupan.

## Batasan

- Jangan mengasumsikan semua null adalah bug; beberapa API memang menggunakan null sebagai nilai sah.
- Jangan mengasumsikan semua data kosong harus diganti dengan fallback.
- Jangan memaksakan satu library state management, query, atau schema validation ke semua proyek.
- Jangan menambah dependency tanpa pemeriksaan dan persetujuan yang diperlukan.
- Jangan menonaktifkan aturan TypeScript/ESLint untuk menghindari penanganan data null.
- Jangan mengubah kontrak backend atau menghapus data tersimpan tanpa instruksi dan analisis dampak.
- Jangan menyatakan data valid hanya karena TypeScript berhasil dikompilasi.

## Referensi Resmi

- TypeScript — strict null checks dan tipe null/undefined: https://www.typescriptlang.org/tsconfig/strictNullChecks.html
- TypeScript — narrowing dan type guards: https://www.typescriptlang.org/docs/handbook/2/narrowing.html
- React — conditional rendering: https://react.dev/learn/conditional-rendering
- React Native — FlatList, prop data, dan ListEmptyComponent: https://reactnative.dev/docs/flatlist
- Expo Router — data loaders dan error boundary: https://docs.expo.dev/router/web/data-loaders/

Periksa versi aktual proyek sebelum memakai API atau pola khusus library. Referensi di atas menjelaskan prinsip tipe, rendering, daftar, dan loading; implementasi harus tetap sesuai Expo SDK, React Native, serta dependency yang terpasang.
