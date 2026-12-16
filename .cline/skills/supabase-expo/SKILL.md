---
name: supabase-expo
description: Gunakan saat perlu membuat, memeriksa, atau mengubah integrasi Supabase pada aplikasi React Native Expo, termasuk pembuatan klien supabase-js bertipe database, lapisan repository per entitas dengan validasi baris Zod, penanganan galat PostgREST dan autentikasi, serta skema SQL dan kebijakan RLS terkait.
---

# Supabase pada React Native Expo

## Tujuan

Menstandarkan integrasi Supabase melalui `@supabase/supabase-js` pada aplikasi React Native Expo: cara membaca konfigurasi lingkungan, membuat satu klien tunggal yang aman saat belum dikonfigurasi, mengetikkan database secara eksplisit, memvalidasi baris hasil kueri dengan Zod, menulis repository per entitas, menangani galat tanpa menyamarkannya sebagai data kosong, memakai autentikasi email dan token penyedia identitas, serta menjaga skema SQL dan kebijakan RLS tetap selaras dengan kode. Tujuannya agar kegagalan konfigurasi, jaringan, validasi, dan izin selalu terlihat sebagai kegagalan, bukan sebagai daftar kosong.

Skill ini berlaku untuk aplikasi Expo dengan TypeScript yang memakai `@supabase/supabase-js`. Periksa versi paket yang benar-benar terpasang di `package.json` sebelum mengasumsikan bentuk API; jangan menyalin contoh dari versi lain tanpa verifikasi.

## Kondisi aktual proyek acuan

Contoh terpasang berikut berasal dari repository `toko-apk` dan hanya menjadi bukti pola, bukan norma yang mengunci repository lain:

- Paket `@supabase/supabase-js` versi `^2.120.0` terpasang (`package.json`), tanpa plugin config khusus.
- Klien tunggal dibuat di `src/lib/supabase.ts` dari dua variabel lingkungan `EXPO_PUBLIC_SUPABASE_URL` dan `EXPO_PUBLIC_SUPABASE_ANON_KEY`; bila salah satunya kosong, klien bernilai `null`, bukan klien yang setengah jalan.
- Tipe database `DatabaseTokoApk` dan seluruh skema Zod baris tinggal di `src/repo/baris-supabase.ts`; repository per entitas tinggal di `src/repo/apk-repo.ts`, `src/repo/pengguna-repo.ts`, `src/repo/koleksi-repo.ts`, dan `src/repo/ulasan-repo.ts`.
- Skema SQL tinggal di `supabase/schema.sql` dan dijalankan sekali oleh pemilik proyek di SQL Editor dashboard Supabase.

Pada repository lain, pertahankan struktur yang sudah ada di sana dan terapkan polanya, bukan memaksa nama berkas contoh ini.

## Arsitektur yang harus dipertahankan

Pisahkan tanggung jawab berikut dan jangan mencampurnya dalam satu file:

1. **`src/lib/supabase.ts`** — hanya pembuatan klien: pembacaan variabel lingkungan, adapter penyimpanan sesi, opsi autentikasi, ekspor `klienSupabase` yang boleh `null`, dan pemeriksaan kesiapan. Tidak berisi kueri tabel fitur.
2. **Berkas bersama repository** (misalnya `src/repo/baris-supabase.ts`) — hanya fondasi database: tipe database, skema Zod dan tipe baris per tabel, daftar kolom baca, pembaca hasil validasi bersama, helper penangan galat, dan fungsi pengambilan klien yang menolak keadaan belum dikonfigurasi. Tidak berisi pemetaan ke model aplikasi per entitas.
3. **`src/repo/<entitas>-repo.ts`** — repository per entitas: fungsi ambil, tambah, ubah, dan hapus milik satu tabel, pemetaan baris database ke model aplikasi, dan pemanggilan rantai PostgREST untuk entitas itu. Store, hook, dan komponen tidak menulis rantai kueri langsung.
4. **`supabase/schema.sql`** — hanya definisi database di sisi server: tabel, kolom, kunci asing, constraint, trigger, dan kebijakan RLS. Perubahan skema dikerjakan di berkas ini lalu dijalankan pemilik proyek di dashboard.
5. **Store atau layar** — hanya memanggil fungsi repository atau autentikasi klien dan menangani hasil serta galatnya sesuai makna bisnis dan antarmuka.

## Pola

### 1. Konfigurasi lingkungan dan klien tunggal `null` saat belum siap

- Nama variabel lingkungan memakai awalan `EXPO_PUBLIC_` agar ikut masuk bundle Expo, dibaca dengan `trim` dan nilai cadangan string kosong, lalu kesiapan ditentukan dari kedua nilai yang tidak kosong.
- Ekspor klien sebagai `null` bila belum dikonfigurasi. Pemakai yang tidak boleh melanjutkan tanpa database wajib memeriksa `null` itu lebih dulu dan menampilkan pesan konfigurasi, sedangkan jalur data wajib melempar galat yang jelas lewat helper pengambilan klien, bukan diam-diam memakai klien kosong.
- Variabel `EXPO_PUBLIC_` ditempelkan ke bundle saat build, sehingga mengubah nilainya di `.env` atau variabel GitHub mewajibkan build APK baru; reload JavaScript saja tidak cukup. Pesan galat konfigurasi wajib menyebut kebutuhan build ulang itu.
- Sesi autentikasi pada React Native disimpan lewat adapter ke penyimpanan aman perangkat (`expo-secure-store` pada contoh terpasang), bukan AsyncStorage biasa, karena sesi memuat token akses dan token segar. Opsi klien yang terpasang pada contoh adalah `autoRefreshToken` aktif, `persistSession` aktif, dan `detectSessionInUrl` nonaktif untuk aplikasi native.
- Klien dibuat dengan generik tipe database, misalnya `createClient<DatabaseTokoApk>(url, anonKey, opsi)`, agar rantai tabel tidak mengembalikan tipe `any` yang melanggar aturan keselamatan tipe proyek.
- Tipe database wajib berbentuk alias `type`, bukan `interface`. Pada versi terpasang di proyek acuan, bentuk `interface` terbukti membuat hasil `insert` dan `update` PostgREST ter-resolve menjadi `never`; bentuk alias adalah pola yang terverifikasi bekerja.
- Jangan pernah mencatat nilai kunci, kata sandi, token, atau token identitas ke log. Catat hanya boolean kesiapan dan nama operasi. URL proyek bukan rahasia, tetapi nilai kredensial tidak boleh masuk log baru.

### 2. Tipe database dan validasi baris dengan Zod

- Satu skema Zod per bentuk baris database, dengan kunci snake_case persis seperti kolom SQL, lalu tipe baris diturunkan lewat `z.infer`. Jangan menulis tipe baris manual terpisah dari skemanya, dan jangan memakai type assertion untuk membuat baris terlihat selalu valid.
- Pemeriksaan hasil kueri memakai `safeParse` dan hanya memakai `data` hasil parse yang sukses sebelum memetakannya ke model aplikasi.
- Pembacaan daftar memakai helper penyaring bersama: respons bukan array dilempar sebagai galat, baris tidak valid dilewati satu per satu dengan log `warn` berisi nama entitas, dan daftar hasil tetap dikembalikan. Satu baris tidak valid tidak menggagalkan seluruh daftar.
- Pembacaan tunggal memakai helper baris tunggal bersama: baris tidak valid atau tidak ada dilempar sebagai galat dengan nama operasi dan entitas pada log, bukan diganti objek kosong.
- Pembacaan memilih kolom secara eksplisit sesuai skema, bukan `select('*')`. Daftar kolom baca APK pada contoh diturunkan dari kunci skema lewat `Object.keys(skemaBarisApk.shape).join(', ')` supaya daftar kolom dan skema tidak berubah tidak sinkron; hasil tulis tetap memakai `select()` bawaan setelah `insert` atau `update` agar baris hasil operasi yang diminta tidak berubah.
- Nilai `null` dari kolom yang memang nullable dipertahankan sebagai keadaan sah dan dipetakan secara eksplisit ke nilai aplikasi, misalnya `idPenambah` mentah yang `null` menjadi `undefined` pada model.

### 3. Repository per entitas

- Satu repository untuk satu tabel. Nama fungsi memakai bahasa Indonesia yang jelas, misalnya `ambilSemuaApk`, `ambilApkBerdasarkanId`, `tambahApk`, `ubahApk`, dan `hapusApk`.
- Setiap fungsi mengambil klien hanya lewat helper pengambilan klien bersama dengan nama operasi yang sesuai, misalnya `ambilKlienDatabase('ambilSemuaApk')`, sehingga keadaan belum dikonfigurasi selalu gagal dengan pesan yang sama dan dapat ditelusuri.
- Semua nilai dari pemanggil dikirim sebagai argumen metode PostgREST (`insert`, `update`, `eq`, dan sejenisnya), tidak pernah ditempel ke teks kueri. Nama tabel hanya boleh berasal dari daftar tabel bertipe pada tipe database.
- Setelah setiap operasi, galat diperiksa lewat helper penangan galat bersama sebelum `data` disentuh. Helper itu mencatat galat lewat `log.error` dengan variabel `namaOperasi`, `namaEntitas`, dan `pesanKesalahan` dari pesan galat, lalu melempar `Error` berisi pesan yang sama.
- Hasil tulis dibaca kembali lewat `.select().single()` atau `.maybeSingle()` sesuai kontrak fungsi, divalidasi sebagai baris tunggal, lalu dipetakan ke model aplikasi di berkas repository entitas itu sendiri.
- Fungsi ubah pada repository bersifat parsial: hanya field yang nilainya bukan `undefined` yang dikirim ke `update`. Akibatnya, mengosongkan field opsional dengan mengirim `undefined` tidak menghapus nilai di database; baris hasil `update` tetap memuat nilai lama dan daftar lokal yang memakai baris hasil repository akan menampilkan nilai lama itu secara konsisten. Bila pengosongan field harus persisten, kontrak fungsi ubah wajib mendukung nilai `null` eksplisit untuk field tersebut dan memetakannya ke kolom database, bukan mengandalkan `undefined`.
- Nilai yang belum tersedia sebagai variabel wajib dijadikan variabel terlebih dahulu sebelum masuk log, mengikuti skill `panduan-log`; pesan error hasil tangkapan wajib diturunkan lewat `ambilPesanKesalahan` dari logger bersama.

Contoh bentuk repository yang benar (nama tabel dan model menyesuaikan entitas proyek):

```typescript
export async function ambilSemuaContoh(): Promise<Contoh[]> {
  const klien = ambilKlienDatabase('ambilSemuaContoh');
  const hasil = await klien
    .from('contoh')
    .select(kolomBarisContoh)
    .order('created_at');
  tanganiGalatSupabase(hasil.error, 'ambilSemuaContoh', 'contoh');
  const dataMentah: unknown = hasil.data;
  const daftarBaris = saringBarisTervalidasi<BarisContoh>(
    dataMentah,
    validasiBarisContoh,
    'contoh'
  );
  const daftarContoh = daftarBaris.map(petakanBarisContoh);
  return daftarContoh;
}
```

### 4. Identitas baris yang dibuat database

- Bila kolom `id` dibuat database, misalnya `uuid primary key default gen_random_uuid()`, pemanggil tidak mengirim nilai `id` buatan lokal. Pada pola terpasang, string `id` kosong dipetakan menjadi `undefined` sebelum insert sehingga nilai bawaan database yang berlaku, dan baris hasil insert yang dikembalikan menjadi satu-satunya sumber `id` untuk daftar lokal.
- Jangan mengirim `id` numerik urutan lokal atau `id` dummy ke kolom `uuid`; nilai semacam itu ditolak database dan hanya menimbulkan galat yang sebenarnya dapat dihindari sejak awal.
- Bila keputusan proyek adalah UUID dibuat aplikasi agar nilai lokal langsung sah untuk kolom `uuid` dan kunci asing yang menunjuknya, pembuat ID wajib menghasilkan UUID versi 4 dan repository tetap wajib memvalidasi bentuknya sebelum insert. Pada contoh terpasang, formulir memakai `Crypto.randomUUID()` dari `expo-crypto`, yang deklarasi tipenya di `node_modules/expo-crypto/build/Crypto.d.ts:57` sampai `node_modules/expo-crypto/build/Crypto.d.ts:67` menyatakan hasil berupa UUIDv4 sinkron dengan nilai acak aman kriptografis; contoh pemakaiannya berada di `src/app/form-apk.tsx:163` dan `src/app/form-apk.tsx:184`. Jangan mengarang bahwa paket `uuid` di React Native selalu bebas build ulang: dokumentasi resminya pada pemeriksaan proyek masih mengarahkan kebutuhan penambal `react-native-get-random-values` bila `crypto.getRandomValues()` bawaan tidak tersedia, sehingga pilihan paket wajib diverifikasi pada versi proyek yang sebenarnya dan tidak boleh dinyatakan lebih ringan hanya karena kode JavaScript-nya.
- Validasi insert adalah penjaga terakhir di repository dan tidak boleh dihapus hanya karena pembuat ID di formulir sudah menghasilkan UUID. Pada contoh terpasang helper bersama `idUuidUntukInsert` di `src/repo/baris-supabase.ts:123` memakai pola khusus UUID versi 4 `polaUuidV4` di `src/repo/baris-supabase.ts:120`, yang mewajibkan digit versi `4` dan huruf varian `8`, `9`, `a`, atau `b`. Keputusan pengguna pada contoh ini adalah menolak pola umum semua versi dan helper tanpa log yang diusulkan; helper yang dipertahankan tetap mencatat variabel `id`, `bentukUuidSah`, dan `idSiapInsert` lewat log di `src/repo/baris-supabase.ts:126`, sesuai larangan mengubah log lama tanpa izin pada skill `panduan-log`.
- Helper itu hanya meneruskan ID yang lolos pola versi 4. ID kosong, ID lokal numerik seperti `4`, dan UUID versi non-4 diubah menjadi `undefined`, sehingga nilai bawaan database `gen_random_uuid()` berlaku pada kolom primary key. Pada contoh terpasang helper dipakai untuk ID utama baris pada tambah APK, pengguna, koleksi, dan ulasan; cakupan itu tidak otomatis berarti kolom kunci asing lain sudah ikut divalidasi. Kolom rujukan seperti `id_apk` wajib diperiksa terpisah mengikuti kontrak repository dan skema proyek.
- Padanan pola lama dan pola baru pada contoh terpasang adalah: pola yang tidak diinginkan adalah membuat ID lokal numerik lalu mengirimnya mentah ke kolom `uuid`, sebab PostgreSQL menolaknya dengan galat `invalid input syntax for type uuid`; pola yang diinginkan adalah membuat UUID versi 4 di aplikasi bila nilai lokal memang dibutuhkan, lalu tetap melewati validasi repository sebelum insert. Bila proyek justru menyerahkan identitas penuh ke database, pola `undefined` tanpa ID lokal tetap sah dan tidak perlu memaksa pembuatan UUID di aplikasi.
- Constraint database seperti `unique`, `check`, dan kunci asing adalah penjaga terakhir. Pelanggaran constraint muncul sebagai galat PostgREST dari helper penangan galat dan harus diteruskan sampai pemanggil dapat menampilkan pesan yang masuk akal, bukan ditelan diam-diam.

### 5. Autentikasi

- Hasil autentikasi supabase-js berbentuk `{ data, error }` dan galat autentikasi umumnya dikembalikan sebagai objek `error`, bukan dilempar. Pemanggil wajib memeriksa `error` secara eksplisit, mencatat `pesanKesalahan` hasil `ambilPesanKesalahan(error)`, dan menampilkan pesan itu atau pesan ringkas turunannya.
- Kata sandi dan token identitas tidak pernah dicatat nilainya. Pola pencatatan yang benar adalah boolean, misalnya `punyaKataSandi` dan `punyaIdToken`, yang dibuat sebagai variabel sebelum log.
- Setelah `signUp` berhasil, pengguna masih dapat berupa `undefined` bila konfirmasi email aktif. Cabang ini wajib ditangani secara terpisah sebagai pendaftaran berhasil tanpa sesi, bukan diperlakukan sebagai kegagalan dan bukan dipaksa masuk.
- Masuk dengan token penyedia identitas memakai `auth.signInWithIdToken({ provider: 'google', token })` setelah alur native penyedia selesai. Pada contoh terpasang alurnya adalah konfigurasi Google Sign-In native, pemeriksaan layanan Google Play, `signIn()` native, pemeriksaan `idToken` tidak kosong, barulah token dikirim ke Supabase. Penyedia wajib sudah diaktifkan dan dikonfigurasi di dashboard Supabase oleh pemilik proyek; token identitas yang gagal diverifikasi server muncul sebagai galat autentikasi biasa.
- Keluar wajib membersihkan kedua sisi bila penyedia native dipakai: sign-out pada penyedia native lebih dulu, lalu `auth.signOut()` Supabase, dengan galat Supabase diperiksa dan dicatat. Jangan membersihkan sesi lokal sebelum sign-out server selesai diperiksa pada alur yang memakai sesi server.
- Pemetaan profil lokal dari pengguna Supabase dikerjakan pemanggil sesudah autentikasi berhasil, dengan nilai yang memang tersedia dari respons penyedia; jangan mengarang nama, foto, atau email yang tidak dikembalikan.
- Bila pemanggil menyimpan profil awal ke tabel profil sesudah autentikasi, penyimpanan itu wajib ditunggu hasilnya sebelum aplikasi masuk sesi, dan hanya boleh dicoba bila sesi benar-benar ada (pengguna hasil autentikasi terdefinisi), karena kebijakan RLS pada pola terpasang hanya mengizinkan tulis untuk pengguna masuk. Kegagalan penyimpanan profil wajib membatalkan masuk dengan pesan galat yang terlihat, bukan ditelan sambil tetap masuk; hal ini penting terutama bila pemeriksaan profil-sudah-ada hanya membaca daftar lokal yang belum dimuat dari database, sehingga insert dapat gagal sebagai duplikat kunci utama untuk baris yang sebenarnya sudah ada.

### 6. Skema SQL dan RLS

- Tabel memakai nama dan kolom snake_case, `id` berupa `uuid` dengan nilai bawaan `gen_random_uuid()` bila pembuatan identitas diserahkan ke database, kolom waktu `created_at` dan `updated_at`, trigger pengisi `updated_at`, constraint `unique`, `check`, dan kunci asing dengan perilaku `on delete` yang dipilih secara sadar.
- RLS diaktifkan pada setiap tabel, dengan kebijakan yang ditulis eksplisit per operasi. Contoh terpasang memakai kebijakan aplikasi pribadi: siapa pun yang memegang anon key boleh membaca, dan hanya pengguna masuk (`auth.uid()` tidak kosong) yang boleh menulis, mengubah, atau menghapus. Kebijakan baca publik semacam itu tidak boleh disalin mentah ke aplikasi publik; nilai kebijakannya wajib dipilih ulang sesuai kebutuhan.
- Berkas `schema.sql` dijalankan sekali oleh pemilik proyek di SQL Editor dashboard. Agent tidak menjalankan perubahan dashboard, tidak mengetahui nilai service role key, dan tidak pernah menulis kunci service role ke berkas, bundle aplikasi, atau log.
- Bila autentikasi berhasil tetapi operasi tabel profil gagal dengan pesan bahwa tabel tidak ditemukan pada cache skema, jangan menyimpulkan provider atau token salah; pisahkan galat autentikasi dari galat PostgREST sesudah autentikasi. Pada pola terpasang, repository profil membaca dan menulis tabel lewat `.from('pengguna')` di `src/repo/pengguna-repo.ts:36` dan `src/repo/pengguna-repo.ts:93`, sehingga tabel `public.pengguna` wajib ada pada proyek Supabase yang URL dan anon key-nya terisi di lingkungan aplikasi; definisi tabelnya berada di `supabase/schema.sql:27` dan kebijakan RLS-nya di `supabase/schema.sql:94`. Pemeriksaan urutannya: pastikan proyek pada variabel lingkungan aplikasi sama dengan proyek dashboard yang menjalankan SQL, jalankan seluruh `supabase/schema.sql` sekali di SQL Editor proyek itu, lalu coba lagi alur masuk profil. Berkas skema kanonik tetap `supabase/schema.sql`; berkas pintas per tabel seperti `supabase/pengguna.sql:25` hanya bukti contoh perbaikan setempat dan bukan pengganti skema penuh bila proyek belum menjalankan keseluruhan skema.
- Tabel yang baru dibuat lewat SQL Editor kadang belum dikenal PostgREST, yaitu perantara API database Supabase, sehingga operasi sesudah pembuatan tabel masih dapat membalas tabel tidak ditemukan pada cache skema walaupun tabel sudah ada di database. Setelah menjalankan perubahan skema, bila gejala itu muncul, pemilik proyek menjalankan `notify pgrst, 'reload schema';` di SQL Editor proyek yang sama atau memeriksa ulang daftar tabel pada dashboard; contoh terpasang baris muat ulangnya berada di `supabase/pengguna.sql:64`. Jangan menjalankan perintah itu dari aplikasi, jangan menganggap reload JavaScript sudah memuat ulang cache skema server, dan jangan menyatakan tabel sudah benar hanya dari mock repository karena mock tidak membuktikan proyek dashboard yang nyata.
- Anon key memang dapat dipakai di aplikasi dan dilindungi terutama oleh RLS, bukan oleh kerahasiaannya. Karena itu kebocoran satu-satunya batas keamanan adalah kebijakan RLS dan constraint, yang wajib diperiksa setiap kali skema berubah.
- Menambah kolom baru pada tabel yang sudah ada di database gunakan `ALTER TABLE public.<tabel> ADD COLUMN IF NOT EXISTS <kolom> <tipe> NOT NULL DEFAULT '';`, diikuti `notify pgrst, 'reload schema';` agar PostgREST segera mengenali kolom baru. Pola ini cocok untuk tabel lama yang sudah dibuat sebelum kolom baru ada; baris lama mendapat nilai default kosong tanpa menghapus data yang sudah ada. Contoh terpasang ada di `supabase/pengguna.sql` untuk kolom `url_profil` pada tabel `public.pengguna`.
- Kebijakan RLS `INSERT` pada `storage.objects` (Supabase Storage) hanya boleh menggunakan klausa `WITH CHECK`, tidak boleh menggunakan klausa `USING`. Klausa `USING` hanya berlaku untuk `select`, `update`, dan `delete`; menyertakannya pada `insert` menghasilkan error `42601: only WITH CHECK expression allowed for INSERT`. Contoh pola yang benar ada di `supabase/schema.sql` kebijakan `berkas apk hanya diunggah pengguna masuk`, yang hanya mencantumkan `with check (bucket_id = 'apk-berkas' and auth.uid() is not null)` tanpa `using`.

## Langkah

1. Periksa versi `@supabase/supabase-js` terpasang, berkas klien dan folder repository yang sudah ada, lalu catat pola yang sudah dipakai; jangan membuat klien kedua atau jalur akses data kedua.
2. Tetapkan kebutuhan data: tabel apa, kolom apa, siapa yang boleh membaca dan menulis menurut RLS, mana identitas yang dibuat database, dan data apa yang tidak boleh masuk database aplikasi.
3. Daftarkan tabel pada tipe database alias `type`, satu skema Zod dan satu tipe `z.infer` per baris, daftar kolom baca dari kunci skema, dan helper validasi bersama di berkas fondasi repository.
4. Tulis repository per entitas dengan helper pengambilan klien, pemeriksaan galat bersama, validasi `unknown`, dan pemetaan ke model aplikasi.
5. Sambungkan repository ke store atau layar pada titik yang benar, termasuk penanganan `null` klien, penangkapan galat repository, dan pembaruan daftar dari baris hasil repository, bukan dari objek tebakan lokal. Pada store, mulai daftar dari `[]` dan pisahkan penanda sudah dimuat sebagai penanda boolean tersendiri (mis. `sudahDimuatApk`), bukan dari panjang daftar atau daftar awal dummy; sediakan aksi muat sekali yang memeriksa penanda lebih dulu, hanya menetapkan penanda sesudah repository berhasil, dan membiarkannya `false` pada kegagalan agar dapat dicoba lagi, di samping aksi muat paksa bila diperlukan. Aksi muat sekali dipanggil dari satu titik pemuatan awal yang ditetapkan (mis. efek layout root bersama pemuatan tema dan sesi). Detail pola muat sekali, alias import `DiRepo`, dan larangan panjang daftar sebagai penanda mengikuti skill `penanganan-data-null-expo` bagian memuat daftar sekali saat aplikasi mulai pada store. Pencarian berdasarkan id dari daftar berjalan di store tetap pencarian lokal sinkron, sedangkan tambah dan ubah memakai baris hasil repository untuk daftar lokal dan hapus menghapus di repository lebih dulu sebelum menyaring daftar lokal.
6. Untuk autentikasi, sambungkan pemanggil pada pemeriksaan galat `{ data, error }`, cabang pengguna belum ada, dan pencatatan boolean untuk kata sandi serta token.
7. Selaraskan `supabase/schema.sql` dan kebijakan RLS dengan skema kode, lalu serahkan pelaksanaannya di dashboard kepada pemilik proyek. Bila autentikasi berhasil tetapi tabel profil membalas tabel tidak ditemukan pada cache skema, ikuti urutan pemeriksaan pada bagian Skema SQL dan RLS: samakan proyek dashboard dengan proyek pada variabel lingkungan aplikasi, jalankan seluruh skema pada proyek itu, lalu muat ulang cache skema PostgREST hanya bila gejala yang sama masih muncul.
8. Tulis atau perbarui unit test repository dengan mock klien pada modul `src/lib/supabase` dan mock logger bersama, mengikuti pola rantai yang terpasang.
9. Verifikasi dengan pemeriksaan non-build, lalu serahkan verifikasi runtime ke perangkat melalui APK yang dibangun manual oleh pengguna.

## Penanganan kegagalan dan data kosong

1. Klien `null` berarti belum dikonfigurasi dan wajib gagal dengan pesan yang menyebut variabel lingkungan dan kebutuhan build ulang; jangan mengubahnya menjadi aplikasi kosong yang tampak berhasil.
2. Galat PostgREST dan autentikasi dikembalikan sebagai objek `error` pada hasil, bukan dilempar oleh pustaka. Repository mengubahnya menjadi lemparan lewat helper bersama; pemanggil autentikasi memeriksanya secara eksplisit. Keduanya mencatat pesan kesalahan sebagai variabel, tidak mencetak objek galat utuh.
3. Daftar kosong dari kueri yang berhasil adalah hasil yang sah dan berbeda dari kegagalan. Jangan menukar galat jaringan atau galat server menjadi daftar kosong.
4. Baris yang gagal validasi pada daftar dilewati dengan peringatan; baris tunggal yang tidak valid atau tidak ditemukan dilempar sebagai galat agar pemanggil tidak bekerja dari data karangan.
5. Nilai sah seperti `0`, `false`, string kosong yang diizinkan constraint, dan `null` pada kolom nullable tidak boleh tertukar dengan data hilang. Pemeriksaan wajib eksplisit sesuai arti kolom.
6. Kegagalan autentikasi penyedia identitas, misalnya token kosong atau penyedia belum diaktifkan di dashboard, ditangani pada cabang masing-masing dengan pesan yang dapat ditindaklanjuti pengguna, bukan satu pesan generik untuk semua penyebab.

## Logging dan keamanan

- Ikuti skill `panduan-log`: pakai logger bersama `log` dari `shared_react_native/src/log/logger.ts`, bukan `console.*` baru.
- Setiap nilai yang dicatat dibuatkan variabel terlebih dahulu, lalu log memakai object shorthand berisi variabel itu saja.
- Pesan error hasil tangkapan dan properti `error` hasil autentikasi diturunkan lewat `ambilPesanKesalahan` dari file logger yang sama.
- Jangan mengubah log lama tanpa izin pengguna untuk log dan lokasi tersebut.
- Jangan mencatat isi baris penuh, payload respons penuh, kata sandi, token akses, token segar, token identitas, atau kunci apa pun. Catat hanya nama operasi, nama entitas, boolean kesiapan atau keberadaan token, jumlah baris, dan pesan kesalahan.

## Verifikasi

1. Jalankan pemeriksaan statis sesuai aturan repository untuk Expo (Prettier pada berkas yang diubah, ESLint, dan pemeriksaan tipe tanpa output build) serta unit test terkait.
2. Uji minimal pada repository: daftar kosong yang sah, baris valid terbaca kembali sama, baris tidak valid pada daftar dilewati, baris tunggal tidak valid melempar galat, galat server diteruskan sebagai lemparan, dan insert tanpa `id` memakai nilai bawaan database pada mock rantai.
3. Mock klien Supabase pada unit test hanya menguji logika repository dan pemanggil; itu tidak membuktikan skema SQL, RLS, atau konfigurasi dashboard benar. Pemeriksaan itu hanya dapat dilakukan pada proyek Supabase nyata oleh pemilik proyek.
4. Verifikasi runtime memerlukan skema SQL yang sudah dijalankan pemilik proyek, variabel `EXPO_PUBLIC_` terisi, penyedia autentikasi yang dipakai sudah aktif di dashboard, dan APK yang dibangun manual oleh pengguna melalui GitHub Actions. Jangan menjalankan build lokal atau memicu GitHub Actions bila aturan repository melarangnya.
5. Perubahan nilai variabel `EXPO_PUBLIC_` hanya berlaku setelah APK dibangun ulang; reload JavaScript tidak cukup.
6. Laporkan hasil pemeriksaan dan hal yang belum terverifikasi secara terpisah. Jangan menyatakan integrasi Supabase selesai hanya karena kode lolos pemeriksaan tipe.

## Pemicu penggunaan

Gunakan skill ini saat:

- Perlu menambahkan, memeriksa, atau mengubah klien Supabase, variabel `EXPO_PUBLIC_SUPABASE_*`, atau penyimpanan sesi Supabase pada aplikasi Expo.
- Perlu membuat repository Supabase baru atau mengubah kueri, validasi baris Zod, tipe database, atau pemetaan baris ke model aplikasi.
- Perlu menangani galat PostgREST, constraint, atau RLS yang muncul dari repository.
- Perlu memakai autentikasi Supabase, termasuk email dan kata sandi atau token penyedia identitas seperti Google dari sign-in native.
- Perlu membuat atau mengubah `supabase/schema.sql`, tabel, constraint, trigger, atau kebijakan RLS yang melayani repository aplikasi.
- Perlu menulis atau memperbaiki mock klien Supabase pada unit test repository.

## Yang tidak dilakukan

- Jangan membuat klien Supabase kedua di komponen, store, atau helper lain di luar berkas klien tunggal.
- Jangan mengembalikan tipe `any` dari klien bertipe database, dan jangan memakai `interface` untuk tipe database pada versi yang terbukti menghasilkan `never` untuk hasil tulis.
- Jangan memakai `select('*')` untuk pembacaan repository yang bentuk barisnya sudah mempunyai skema.
- Jangan menelan galat menjadi `null`, daftar kosong, atau objek kosong pada repository.
- Jangan mengirim `id` numerik lokal atau `id` dummy ke kolom `uuid` yang dibuat database.
- Jangan menjalankan SQL langsung di komponen, store, atau hook; semua akses data lewat repository.
- Jangan menulis atau menjalankan perubahan dashboard Supabase atas nama pemilik proyek, dan jangan pernah meminta, mencetak, atau menyimpan kunci service role di repository, bundle, maupun log.
- Jangan mencatat kata sandi, token, atau isi payload penuh ke log.
- Jangan menganggap mock test sebagai bukti database nyata sudah benar.
- Jangan menyimpulkan provider atau token salah hanya karena operasi profil sesudah autentikasi membalas tabel tidak ditemukan pada cache skema; pisahkan galat autentikasi dari galat PostgREST sesudah autentikasi dan periksa keberadaan tabel pada proyek dashboard yang sama, bukan menjalankan muat ulang cache skema dari aplikasi.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi repository yang dibuat mengikuti skill ini.
2. Nama variabel, parameter, dan fungsi TypeScript baru memakai bahasa Indonesia yang alami; nama resmi API `@supabase/supabase-js` tidak diterjemahkan, misalnya `createClient`, `signInWithIdToken`, dan `signInWithPassword`.
3. Nama tabel dan kolom database memakai snake_case dan didaftarkan terpusat pada tipe database serta skema berkas fondasi repository.
4. Koneksi hanya lewat klien tunggal dari berkas klien; repository mengambilnya lewat helper bersama yang menolak keadaan belum dikonfigurasi.
5. Baris hasil kueri wajib divalidasi dengan Zod memakai `safeParse` sebelum dipakai; respons bukan array pada daftar dan baris tunggal yang tidak valid wajib dilempar sebagai galat.
6. Galat server dan autentikasi wajib dicatat dengan variabel relevan lewat logger bersama dan diteruskan dengan jelas, tidak disamarkan sebagai data kosong.
7. Nilai kredensial, kata sandi, token, dan token identitas tidak pernah masuk berkas, log, atau bundle sebagai nilai literal selain kunci anon publik lewat variabel lingkungan build.
8. Perubahan skema wajib tercermin di `schema.sql`, tipe database, skema Zod, dan kebijakan RLS secara bersamaan; pelaksanaannya di dashboard tetap tindakan pemilik proyek.
9. Perubahan diverifikasi dengan pemeriksaan non-build; verifikasi runtime menunggu proyek Supabase nyata dan APK yang dijalankan manual oleh pengguna melalui GitHub Actions.
10. Galat tabel tidak ditemukan pada cache skema sesudah autentikasi wajib dipisahkan dari galat autentikasi dan ditelusuri ke keberadaan tabel serta cache skema PostgREST pada proyek dashboard yang sama dengan variabel lingkungan aplikasi.

## Pemicu sinkronisasi indeks

Setelah skill ini dibuat atau diubah isinya, pastikan entri `supabase-expo` terdaftar di `.agents/rules/skill_index/react_expo.md` dengan deskripsi yang sama persis dengan frontmatter `description` file ini, mengikuti skill `panduan-pembuatan-skill` dan `skill-index`.

## Referensi

- Dokumentasi resmi pemilihan kolom Supabase: https://supabase.com/docs/reference/javascript/select
- Dokumentasi resmi masuk dengan token identitas Supabase: https://supabase.com/docs/reference/javascript/auth-signinwithidtoken
- Dokumentasi resmi JavaScript Supabase: https://supabase.com/docs/reference/javascript
- Skill terkait: `panduan-log` untuk pencatatan, `penyiapan-workflow-android` untuk build APK dan sidik jari penandatanganan pada OAuth Android, `pengelolaan-dependensi` untuk perubahan paket `@supabase/supabase-js`, serta `panduan-pembuatan-skill` bersama `skill-index` untuk pendaftaran skill ini.
