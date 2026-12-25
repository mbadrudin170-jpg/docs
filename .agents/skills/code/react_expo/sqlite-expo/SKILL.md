---
name: sqlite-expo
description: Gunakan saat perlu membuat, memeriksa, atau mengubah penyimpanan SQLite dengan expo-sqlite pada aplikasi React Native Expo, termasuk pembuatan tabel, skema, repository, kueri berparameter, dan penanganan baris yang tidak ditemukan.
---

# SQLite pada React Native Expo

## Tujuan

Menstandarkan penggunaan SQLite melalui `expo-sqlite` pada aplikasi React Native Expo: cara membuka koneksi, mendefinisikan skema dan tabel, menulis repository, menjalankan kueri yang aman, menangani baris yang tidak ditemukan, serta memverifikasi perubahan. Tujuannya agar penyimpanan lokal konsisten antarfitur, mudah ditelusuri, dan tidak menyembunyikan kegagalan sebagai data kosong.

Skill ini berlaku untuk aplikasi Expo dengan TypeScript yang memakai `expo-sqlite`. Periksa versi paket yang benar-benar terpasang di `package.json` dan `node_modules/expo-sqlite` sebelum mengasumsikan bentuk API; jangan menyalin contoh dari SDK atau versi lain tanpa verifikasi.

## Pemicu penggunaan

Gunakan skill ini saat:

- Perlu menyimpan data lokal persisten (riwayat, terakhir diputar, pengaturan lanjutan, antrean offline, dan sejenisnya) dengan SQLite.
- Perlu membuat, mengubah, atau memigrasi tabel, kolom, indeks, atau constraint.
- Perlu membaca atau menulis baris dengan `getFirstAsync`, `getAllAsync`, `runAsync`, `execAsync`, atau transaksi.
- Perlu meninjau file pada folder database, misalnya `src/db/sqlite.ts`, `src/db/schema.ts`, `src/db/create-tabel.ts`, atau file repository database.
- Perlu men-debug error SQLite seperti tabel tidak ada, constraint gagal, parameter tidak terikat, atau database terkunci.
- Perlu memutuskan apakah data cukup disimpan di SQLite atau cukup di memori/state.

## Kondisi aktual proyek acuan

Pada repository `music-r` kondisi awalnya adalah berikut; periksa ulang pada repository lain sebelum menganggap sama:

- Paket `expo-sqlite` versi `~58.0.19` terpasang (`package.json`) dan plugin config `expo-sqlite` sudah terdaftar di `app.json`.
- Koneksi dibuka malas (lazy) sebagai singleton lewat `ambilDatabase()` di `src/db/sqlite.ts`, dengan nama database `music-r.db` dan PRAGMA per koneksi: `journal_mode = WAL`, `synchronous = NORMAL`, `busy_timeout = 5000`, dan `foreign_keys = ON`.
- Berkas `src/db/schema.ts` dan `src/db/create-tabel.ts` disediakan sebagai rumah definisi skema dan pembuatan tabel, mengikuti komentar pada `src/db/sqlite.ts`. Keduanya mulai kosong pada awalnya, jadi helper dan tabel pertama dibuat mengikuti pola pada skill ini, bukan dianggap sudah ada.
- Berkas database `.db` dibuat otomatis oleh `expo-sqlite` di penyimpanan internal aplikasi saat database pertama dibuka. Berkas tersebut tidak pernah dibuat manual, tidak disimpan di repository, dan tidak di-commit.

## Arsitektur yang harus dipertahankan

Pisahkan tanggung jawab berikut dan jangan mencampurnya dalam satu file:

1. **`src/db/sqlite.ts`** — hanya koneksi: nama database, opsi buka database, PRAGMA per koneksi, dan singleton `ambilDatabase()`. Tidak berisi SQL tabel fitur.
2. **`src/db/schema.ts`** — hanya definisi skema: nama tabel, konstanta nama kolom, dan helper penyusun SQL berbasis konstanta. Tidak membuka koneksi dan tidak menjalankan kueri.
3. **`src/db/create-tabel.ts`** — pembuatan tabel dan migrasi. Inilah satu-satunya tempat `CREATE TABLE`, `CREATE INDEX`, dan perubahan skema.
4. **`src/db/<nama>-repo.ts`** — repository per fitur: fungsi simpan, baca, ubah, dan hapus milik satu tabel. Store, hook, dan komponen tidak menulis SQL langsung.
5. **Store atau pemakai** — hanya memanggil fungsi repository dan menangani hasil `null`/kosong sesuai makna bisnisnya.

## Pola

### 1. Skema di `schema.ts`

Nama tabel dan kolom memakai snake_case (huruf kecil dengan garis bawah, misalnya `lagu_terakhir` dan `id_aset`), sedangkan properti TypeScript memakai camelCase. Pemetaan disimpan terpusat sebagai konstanta dengan kunci UPPER_SNAKE_CASE agar nama kolom tidak tersebar sebagai teks bebas:

```typescript
// Contoh pola — sesuaikan nama tabel dan kolom dengan fitur yang dibuat.
export const LAGU_TERAKHIR_TABLE = 'lagu_terakhir';

export const LaguTerakhirColumn = {
  ID: 'id',
  ID_ASET: 'id_aset',
  URL: 'url',
  JUDUL: 'judul',
  DURASI: 'durasi',
  SUMBER: 'sumber',
  POSISI_DETIK: 'posisi_detik',
  DIPERBARUI_PADA: 'diperbarui_pada',
} as const;
```

Contoh di atas adalah pola usulan untuk tabel `lagu_terakhir`, bukan kode yang sudah ada. Ganti nama tabel dan kolom mengikuti fitur aktual, lalu pakai konstanta yang sama di `create-tabel.ts` dan repository — jangan mengetik ulang nama tabel atau kolom di tempat lain.

Bila repository pertama dibuat, sediakan juga helper kecil di `schema.ts` untuk menyusun daftar kolom dari konstanta (misalnya `selectColumns`) dan urutan kolom `INSERT`, supaya kesalahan ketik nama kolom menjadi error TypeScript, bukan error SQL saat runtime.

### 2. Pembuatan tabel di `create-tabel.ts`

- Gunakan `CREATE TABLE IF NOT EXISTS` untuk pembuatan awal agar aman dipanggil berulang setiap aplikasi dibuka.
- Pastikan pembuatan tabel selesai sekali sebelum kueri pertama fitur berjalan, misalnya dipanggil pada jalur pembukaan database atau tepat sebelum pemakaian repository pertama. Jangan berasumsi tabel ada hanya karena koneksi berhasil dibuka.
- Perubahan bentuk tabel pada aplikasi yang sudah terpasang wajib migrasi eksplisit (misalnya dengan `PRAGMA user_version`): tambah kolom lewat `ALTER TABLE`, isi nilai lama, baru pakai kolom baru. Jangan menghapus tabel atau membuat ulang database untuk mengubah skema tanpa persetujuan dan rencana pemulihan data.
- Rancang kolom wajib, `PRIMARY KEY`, `UNIQUE`, dan `NOT NULL` sejak awal untuk invarian yang memang harus dijaga (misalnya satu baris lagu terakhir), bukan ditambal kemudian.

Contoh pola (nama tabel dan kolom mengikuti `schema.ts` versi repo):

```typescript
const perintahBuatTabel = `
CREATE TABLE IF NOT EXISTS lagu_terakhir (
  id INTEGER PRIMARY KEY CHECK (id = 1),
  id_aset TEXT NOT NULL,
  url TEXT NOT NULL,
  judul TEXT NOT NULL,
  durasi REAL,
  sumber TEXT NOT NULL,
  posisi_detik REAL,
  diperbarui_pada INTEGER NOT NULL
);
`;

export async function buatTabel(database: SQLiteDatabase): Promise<void> {
  await database.execAsync(perintahBuatTabel);
}
```

`CHECK (id = 1)` pada contoh adalah cara menjaga tabel tetap satu baris; pola lain yang sah adalah satu baris per kunci dengan `INSERT ... ON CONFLICT(key) DO UPDATE`. Pilih satu pola per tabel dan dokumentasikan alasannya di repository-nya.

### 3. Repository di `src/db/<nama>-repo.ts`

- Satu repository untuk satu tabel. Nama fungsi memakai bahasa Indonesia yang jelas, misalnya `simpanLaguTerakhir` dan `ambilLaguTerakhir`.
- Ambil koneksi hanya lewat `ambilDatabase()`; jangan membuka database baru per fungsi.
- Semua nilai dari pemanggil wajib dikirim sebagai parameter terikat (bind parameter), tidak pernah ditempel ke teks SQL. Nama tabel dan kolom hanya boleh berasal dari konstanta `schema.ts`.
- Tipe baris hasil kueri dinyatakan eksplisit, lalu divalidasi sebelum diubah menjadi model aplikasi (lihat bagian penanganan baris di bawah).
- Validasi bentuk baris dari SQLite wajib memakai Zod: satu `z.object` per bentuk baris, tipe baris diturunkan dengan `z.infer`, dan pemeriksaan memakai `safeParse`. Jangan menulis type guard manual kolom per kolom sebagai pengganti schema Zod, dan jangan memakai type assertion.

Bentuk parameter yang didukung versi terpasang: array untuk parameter `?`, objek untuk parameter bernama `$nama`, atau argumen variadic. Contoh ketiganya tersedia pada dokumentasi tipe `node_modules/expo-sqlite/build/SQLiteDatabase.d.ts`.

```typescript
// Contoh pola repository — nama tabel dan kolom mengikuti schema.ts versi repo.
import {
  ambilPesanKesalahan,
  log,
} from '../../shared_react_native/src/log/logger';

import { ambilDatabase } from './sqlite';

type BarisLaguTerakhir = {
  id_aset: string;
  url: string;
  judul: string;
  durasi: number | null;
  sumber: string;
  posisi_detik: number | null;
  diperbarui_pada: number;
};

export async function ambilLaguTerakhir(): Promise<BarisLaguTerakhir | null> {
  const database = await ambilDatabase();
  const baris = await database.getFirstAsync<BarisLaguTerakhir>(
    'SELECT id_aset, url, judul, durasi, sumber, posisi_detik, diperbarui_pada FROM lagu_terakhir WHERE id = 1'
  );
  return baris; // null berarti memang belum ada baris — bukan error.
}
```

Catatan: nomor baris pada kutipan di atas menunjuk file contoh pola ini sendiri; pada implementasi nyata, daftar kolom dan nama tabel datangkan dari konstanta `schema.ts`, bukan teks bebas.

### 4. Operasi async sebagai bawaan

Pakai API async (`execAsync`, `runAsync`, `getFirstAsync`, `getAllAsync`, `prepareAsync`) secara bawaan. API sinkron (`runSync`, `getFirstSync`, dan sejenisnya) hanya bila ada kebutuhan terukur, karena tugas berat pada API sinkron dapat memblokir thread JavaScript.

Beberapa pernyataan tulis yang harus atomik (seluruhnya berhasil atau seluruhnya dibatalkan) dibungkus `database.withTransactionAsync(...)`. Satu pernyataan tunggal tidak perlu transaksi eksplisit.

## Langkah

1. Periksa versi `expo-sqlite` terpasang, plugin config di `app.json`/`app.config.*`, dan berkas yang sudah ada di folder database. Catat pola koneksi yang sudah dipakai; jangan membuat jalur koneksi kedua.
2. Tetapkan kebutuhan data: tabel apa, kolom apa, invarian apa (satu baris, banyak baris, unik per kunci), dan data mana yang tidak boleh masuk SQLite (misalnya byte gambar, URL stream bertanda tangan yang kedaluwarsa, atau rahasia).
3. Daftarkan nama tabel dan kolom di `schema.ts`, lalu buat tabelnya di `create-tabel.ts` dengan `CREATE TABLE IF NOT EXISTS` atau migrasi eksplisit bila tabel sudah terpasang di perangkat pengguna.
4. Tulis repository per fitur di `src/db/<nama>-repo.ts` dengan kueri berparameter dan tipe baris eksplisit.
5. Sambungkan repository ke pemakai pada titik yang benar (store atau layanan), termasuk memastikan pembuatan tabel selesai sebelum pembacaan pertama.
6. Tangani hasil kosong secara eksplisit di pemakai: bedakan belum ada data, data tidak valid, dan operasi gagal. Log kegagalan dengan variabel relevan lewat logger bersama.
7. Verifikasi dengan pemeriksaan non-build, lalu serahkan verifikasi runtime ke perangkat melalui APK yang dibangun manual oleh pengguna (lihat bagian verifikasi).

## Penanganan baris yang tidak ditemukan dan tidak valid

1. `getFirstAsync` mengembalikan `null` bila tidak ada baris yang cocok. Itu keadaan normal yang berarti data belum pernah disimpan — tangani sebagai tidak ada data, bukan sebagai error, dan jangan menggantinya dengan objek kosong.
2. `getAllAsync` mengembalikan array kosong bila tidak ada baris. Bedakan array kosong yang sudah pasti (kueri selesai, hasil kosong) dari keadaan belum selesai dimuat; jangan memakai satu nilai `null` untuk keduanya.
3. Baris yang ada tetapi kolom wajibnya kosong atau bertipe salah adalah data tidak valid: catat dengan log berisi identifier relevan, perlakukan sebagai tidak dapat dipakai untuk fitur itu, dan jangan langsung menghapus baris tersimpan hanya karena satu kali pembacaan gagal divalidasi tanpa memahami penyebabnya.
4. Nilai yang sah seperti `0`, `false`, dan string kosong yang memang diizinkan skema tidak boleh tertukar dengan data hilang. Pemeriksaan wajib memakai cek eksplisit (`== null`, `typeof`, panjang string) sesuai arti kolomnya, bukan kebenaran umum (truthy) secara membabi buta.
5. Jangan memakai type assertion (`as`) atau non-null assertion (`!`) untuk membuat baris hasil kueri terlihat selalu valid. Validasi bentuk baris wajib memakai Zod: definisikan satu `z.object` per bentuk baris di repository, turunkan tipe barisnya dengan `z.infer`, periksa hasil kueri dengan `safeParse`, dan hanya pakai `data` hasil parse yang sukses sebelum memetakannya ke model aplikasi. Pada cabang gagal, catat jumlah isu validasi lewat variabel yang sudah dijadikan variabel terlebih dahulu, misalnya `jumlahIsuValidasi` dari panjang array `issues`, lalu perlakukan baris sebagai tidak dapat dipakai. Jangan menulis type guard manual kolom per kolom sebagai pengganti schema Zod.
6. Kegagalan membuka database, membuat tabel, atau menjalankan kueri dilempar dan dicatat penyebabnya; jangan diubah diam-diam menjadi `null` atau array kosong di repository.

## Keamanan kueri

1. Semua nilai pemanggil wajib menjadi bind parameter. Dilarang menyisipkan nilai ke teks SQL dengan template string atau penggabungan string.
2. Nama tabel, nama kolom, dan arah urutan hanya boleh berasal dari konstanta di `schema.ts` yang ditulis pengembang, tidak pernah dari input pengguna atau respons jaringan.
3. Jangan menjalankan SQL yang diterima mentah dari jaringan, berkas, atau input pengguna.
4. Jangan mencatat isi baris penuh, token, kata sandi, atau data pribadi ke log. Catat hanya identifier, jumlah baris (`changes` dari `runAsync`), dan pesan kesalahan yang relevan.

## Logging

- Ikuti `panduan-log`: pakai logger bersama `log` dari `shared_react_native/src/log/logger.ts`, bukan `console.*` baru.
- Setiap nilai yang dicatat dibuatkan variabel terlebih dahulu, lalu log memakai object shorthand berisi variabel itu saja.
- Pesan error hasil tangkapan memakai `ambilPesanKesalahan` dari file logger yang sama.
- Jangan mengubah log lama tanpa izin pengguna.

## Verifikasi

1. Jalankan pemeriksaan statis sesuai aturan repository (untuk Expo: lint dan pemeriksaan tipe tanpa output build) serta unit test terkait bila ada.
2. Uji minimal kasus berikut pada repository atau perangkat: belum ada baris, baris valid terbaca kembali sama, penimpaan satu baris (upsert) tidak membuat baris ganda, baris dengan kolom wajib tidak valid ditangani, dan tabel tetap ada setelah aplikasi dibuka ulang.
3. Mock `expo-sqlite` pada unit test hanya menguji logika pemanggil; itu tidak membuktikan SQL benar-benar jalan di perangkat. Verifikasi runtime memerlukan APK yang dibangun ulang dan dijalankan di perangkat Android. Jangan menjalankan build lokal atau memicu GitHub Actions bila aturan repository melarangnya; build hanya dimulai manual oleh pengguna melalui GitHub Actions.
4. Perubahan plugin config atau dependensi native hanya berlaku setelah APK dibuat ulang; muat ulang JavaScript tidak cukup.
5. Laporkan hasil pemeriksaan dan hal yang belum terverifikasi secara terpisah. Jangan menyatakan fitur SQLite selesai hanya karena kode lolos pemeriksaan tipe.

## Pemicu sinkronisasi indeks

Setelah skill ini dibuat atau diubah isinya, pastikan entri `sqlite-expo` terdaftar di `.agents/rules/skill_index/react_expo.md` dengan deskripsi yang sama persis dengan frontmatter `description` file ini, mengikuti skill `panduan-pembuatan-skill` dan `skill-index`.

## Yang tidak dilakukan

- Jangan membuat atau menyimpan berkas `.db` manual di repository.
- Jangan menulis SQL langsung di store, komponen, atau hook.
- Jangan menempelkan nilai pemanggil ke teks SQL.
- Jangan membuka database baru per panggilan atau memakai nama database berbeda di tempat lain.
- Jangan menggunakan API sinkron untuk pekerjaan berat tanpa bukti kebutuhan.
- Jangan menghapus tabel, mengosongkan database, atau menghapus data tersimpan hanya karena kode berubah, tanpa migrasi dan persetujuan.
- Jangan menambahkan dependency SQLite lain di samping `expo-sqlite` tanpa kebutuhan dan persetujuan.
- Jangan menjalankan build lokal atau memicu GitHub Actions untuk memverifikasi skill ini bila aturan repository melarangnya.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi repository yang dibuat mengikuti skill ini.
2. Nama variabel, parameter, dan fungsi TypeScript baru memakai bahasa Indonesia yang alami; nama resmi API `expo-sqlite` tidak diterjemahkan (misalnya `getFirstAsync`, `runAsync`, `execAsync`).
3. Nama tabel dan kolom di SQLite memakai snake_case dan didaftarkan terpusat di `src/db/schema.ts`.
4. Pembuatan dan perubahan skema hanya berada di `src/db/create-tabel.ts`.
5. Koneksi hanya lewat `ambilDatabase()` di `src/db/sqlite.ts`.
6. Semua nilai pemanggil dikirim sebagai bind parameter; nama tabel dan kolom hanya dari konstanta `schema.ts`.
7. Baris hasil kueri divalidasi sebelum dipakai dengan Zod memakai `safeParse` terhadap satu `z.object` per bentuk baris; `null` dari `getFirstAsync` berarti tidak ada baris, bukan error dan bukan objek kosong.
8. Kegagalan database dicatat dengan variabel relevan lewat logger bersama dan diteruskan dengan jelas, tidak disamarkan sebagai data kosong.
9. Berkas database tidak dibuat manual dan tidak masuk repository.
10. Perubahan diverifikasi dengan pemeriksaan non-build; verifikasi runtime menunggu APK yang dijalankan manual oleh pengguna melalui GitHub Actions.

## Referensi

- Dokumentasi resmi expo-sqlite: https://docs.expo.dev/versions/latest/sdk/sqlite/
- Dokumentasi resmi Zod untuk validasi bentuk baris: https://zod.dev/
- Tipe terpasang pada proyek: `node_modules/expo-sqlite/build/SQLiteDatabase.d.ts` — periksa tanda tangan `execAsync`, `runAsync`, `getFirstAsync`, `getAllAsync`, dan `withTransactionAsync` pada versi yang benar-benar dipakai sebelum menulis kode.
- Koneksi proyek acuan: `src/db/sqlite.ts`.
- Skill terkait: `penanganan-data-null-expo` untuk data kosong dan tidak valid, `panduan-log` untuk pencatatan, dan `panduan-pembuatan-skill` bersama `skill-index` untuk pendaftaran skill ini.
