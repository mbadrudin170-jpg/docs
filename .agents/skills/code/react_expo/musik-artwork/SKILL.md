---
name: musik-artwork
description: Gunakan saat menangani cover album pada pemutar musik React Native Expo, khususnya ekstraksi gambar tertanam Android melalui Kotlin, integrasi Local Expo Module, cache lokal, fallback gambar, dan debugging expo-media-library.
---

# Skill Musik Artwork (React Native Expo)

## Tujuan dan pemicu

Gunakan skill ini saat membuat, meninjau, atau memperbaiki tampilan cover album pada aplikasi pemutar musik React Native Expo, terutama untuk file audio lokal Android.

Cakupan:

- Membaca daftar audio dari perangkat menggunakan `expo-media-library`.
- Mengekstrak gambar sampul yang tertanam di metadata file audio.
- Menghubungkan Kotlin Android ke TypeScript melalui Expo Modules API.
- Menyimpan hasil ekstraksi ke cache aplikasi dan menggunakan URI file lokal.
- Mengelola artwork di store aplikasi, misalnya Zustand.
- Menampilkan gambar dengan fallback melalui `expo-image`.
- Menguji perilaku native, cache, izin, dan kegagalan pemuatan gambar.

Di luar cakupan: mencari cover dari internet, layanan metadata musik, atau sumber streaming. Jangan menambahkan API eksternal kecuali pengguna memintanya.

## Arsitektur yang harus dipertahankan

Pisahkan tanggung jawab berikut:

1. `expo-media-library` — meminta izin audio, menemukan aset lagu, serta menyediakan Asset ID dan URI sumber.
2. Local Expo Module Kotlin — membaca metadata dan mengekstrak embedded picture pada Android.
3. Cache aplikasi — menyimpan byte gambar sebagai file lokal dan mengembalikan URI `file://`.
4. Store aplikasi — menyimpan URI artwork pada objek lagu.
5. `expo-image` — menampilkan artwork dan placeholder.
6. `react-native-track-player` — tetap menangani antrean dan pemutaran musik.

**Prinsip utama:** ganti hanya lapisan pengambilan artwork. Pertahankan `expo-media-library` untuk daftar lagu dan `react-native-track-player` untuk pemutaran. Jangan mengubah navigasi, lirik, antrean, atau perilaku pemutaran tanpa kebutuhan terpisah yang jelas.

## Akar masalah: ID album bukan ID artwork audio

Pola lama berikut tidak boleh digunakan untuk mengambil cover:

```ts
const albums = await new Asset(assetId).getAlbums();
const albumId = albums[0]?.id;
const artworkUri = `content://media/external/audio/albumart/${albumId}`;
```

Penjelasan:

- `Asset.getAlbums()` memberikan informasi album/folder yang menaungi aset pada Media Library; API ini bukan fungsi untuk mengekstrak byte gambar sampul.
- Pada implementasi Android Expo MediaLibrary yang menggunakan query album berbasis `MediaStore.BUCKET_ID`, ID tersebut adalah identitas bucket/folder. Jangan menganggapnya sama dengan `MediaStore.Audio.Albums.ALBUM_ID`.
- Jangan membangun URI legacy `content://media/external/audio/albumart/<id>` dari ID hasil `getAlbums()`. URI tersebut dapat menunjuk ke album yang tidak ada dan menghasilkan kegagalan seperti `FileNotFoundException`.
- Jangan mengandalkan `expo-image` untuk memperbaiki URI yang sumbernya salah. Perbaiki sumber artwork terlebih dahulu.

Periksa implementasi dan dokumentasi versi `expo-media-library` yang benar-benar dipakai proyek sebelum membuat klaim tentang bentuk ID atau URI. Jangan menganggap perilaku seluruh versi paket identik.

## Solusi utama: ekstrak embedded picture di Android

Android menyediakan `MediaMetadataRetriever.getEmbeddedPicture()` untuk mengambil gambar opsional yang terkait dengan sumber media setelah `setDataSource()` dipanggil. Hasilnya adalah byte gambar atau `null` jika gambar tidak ditemukan.

Perbedaan hasil:

- **Berhasil:** embedded picture ditemukan, divalidasi, disimpan ke cache, dan URI file lokal dikembalikan.
- **Tidak ada cover:** kembalikan `null`; ini kondisi normal, bukan exception.
- **Gagal membaca atau menyimpan:** lempar error native agar TypeScript dapat mencatat penyebabnya. Jangan mengubah semua error menjadi `null`.

### 1. Periksa proyek sebelum membuat Local Expo Module

Sebelum mengubah kode:

1. Baca aturan proyek, indeks skill, memori, `package.json`, lockfile, `app.json` atau `app.config.*`, konfigurasi Android, dan workflow build.
2. Catat versi Expo SDK, `expo-media-library`, `expo-image`, Kotlin, Android Gradle Plugin, serta struktur native yang benar-benar dipakai.
3. Cocokkan contoh API dengan dokumentasi versi proyek. Jangan menyalin contoh dari SDK lain tanpa verifikasi.
4. Periksa apakah direktori `android/` sudah dikelola langsung dan apakah proyek memakai Continuous Native Generation.
5. Periksa apakah `modules/` atau direktori modul native lain sudah ditentukan melalui konfigurasi Expo.

Untuk membuat modul lokal, utamakan generator resmi dari root aplikasi Expo (direktori yang memiliki `package.json`):

```bash
npx create-expo-module@latest --local
```

Ikuti pertanyaan generator dan tinjau semua file hasilnya. Jangan membuat struktur Gradle, package Kotlin, atau registrasi autolinking dengan menebak.

Jangan menjalankan `npx expo prebuild --clean` secara otomatis. Periksa dampaknya dahulu karena perintah tersebut dapat membuat ulang direktori native dan memengaruhi perubahan native yang sudah ada.

### 2. Struktur dan registrasi modul

Struktur umum modul lokal yang dihasilkan Expo:

```text
modules/
└── album-art/
    ├── android/
    │   └── src/main/java/<package>/AlbumArtModule.kt
    ├── src/
    ├── expo-module.config.json
    └── index.ts
```

Ketentuan:

- Nama pada `Name("Artwork")` harus sama dengan nama modul yang diminta wrapper JavaScript.
- `expo-module.config.json` harus mendaftarkan platform Android dan nama kelas Kotlin lengkap (package + class).
- Contoh bentuk konfigurasi Android-only; sesuaikan nama kelas dengan hasil generator:

```json
{
  "platforms": ["android"],
  "android": {
    "modules": ["expo.modules.albumart.AlbumArtModule"]
  }
}
```

- Jangan mendaftarkan iOS atau Web sebagai platform yang didukung jika implementasinya hanya tersedia di Android.
- Ikuti file dan pola registrasi yang dibuat generator; jangan menambahkan konfigurasi kedua yang bertentangan.

### 3. Implementasi Kotlin

Gunakan `AsyncFunction` dengan `Coroutine` pada Expo Modules API. Pembacaan media dan filesystem adalah pekerjaan I/O yang dapat memakan waktu; jangan menjalankannya sebagai fungsi native sinkron yang menahan JavaScript thread.

Kerangka konseptual:

```kotlin
class AlbumArtModule : Module() {
  override fun definition() = ModuleDefinition {
    Name("Artwork")

    AsyncFunction("getEmbeddedArtwork") Coroutine {
      sourceUri: String,
      cacheIdentity: String ->

      val context = appContext.reactContext
        ?: throw IllegalStateException("React context tidak tersedia")
      val uri = Uri.parse(sourceUri)
      val retriever = MediaMetadataRetriever()

      try {
        val picture = when (uri.scheme) {
          "content" -> {
            val deskriptorAset = context.contentResolver.openAssetFileDescriptor(uri, "r")
              ?: throw IllegalStateException("tidak bisa buka file descriptor")
            // Descriptor wajib tetap terbuka sampai embeddedPicture selesai dibaca.
            // MediaMetadataRetriever tidak menduplikasi file descriptor yang diberikan,
            // jadi menutupnya sebelum ekstraksi selesai dapat membuat fd dipakai ulang
            // pekerjaan lain dan menyebabkan setDataSource gagal (0xFFFFFFEA/0x80000000).
            deskriptorAset.use { deskriptor ->
              val panjangDeklarasi = deskriptor.declaredLength
              if (panjangDeklarasi < 0) {
                retriever.setDataSource(deskriptor.fileDescriptor)
              } else {
                retriever.setDataSource(deskriptor.fileDescriptor, deskriptor.startOffset, panjangDeklarasi)
              }
              retriever.embeddedPicture
            }
          }
          "file" -> {
            val path = uri.path
              ?: throw IllegalArgumentException("Path file kosong")
            val berkas = File(path)
            if (!berkas.exists() || berkas.length() == 0L) {
              throw IllegalStateException("berkas audio tidak ada atau kosong: $path")
            }
            try {
              FileInputStream(berkas).use { aliran ->
                retriever.setDataSource(aliran.fd)
                retriever.embeddedPicture
              }
            } catch (e: Exception) {
              // Fallback khusus jalur file: cari URI konten MediaStore dari path,
              // lalu baca dengan retriever baru.
              val uriKonten = cariUriKontenAudio(context, path) ?: throw e
              val retrieverCadangan = MediaMetadataRetriever()
              try {
                retrieverCadangan.setDataSource(context, uriKonten)
                retrieverCadangan.embeddedPicture
              } finally {
                retrieverCadangan.release()
              }
            }
          }
          else -> throw IllegalArgumentException("Skema URI tidak didukung")
        } ?: return@Coroutine null

        // Validasi byte gambar dan simpan melalui pengelola cache.
        // Kembalikan URI file lokal setelah penulisan berhasil.
      } finally {
        retriever.release()
      }
    }
  }
}
```

Kerangka tersebut menjelaskan alur, bukan implementasi siap tempel. Sesuaikan import, tipe context, exception Expo, dan signature dengan template serta versi Expo Modules API proyek.

Aturan native:

- Untuk skema `content://`, gunakan `contentResolver.openAssetFileDescriptor(uri, "r")` lalu `retriever.setDataSource(deskriptorAset.fileDescriptor, deskriptorAset.startOffset, panjangDeklarasi)` dengan `panjangDeklarasi = deskriptorAset.declaredLength`; bila nilainya negatif (`UNKNOWN_LENGTH`), pakai overload satu argumen `setDataSource(deskriptorAset.fileDescriptor)`. `startOffset` dan panjang adalah anggota `AssetFileDescriptor`, bukan `ParcelFileDescriptor` — hasil `openFileDescriptor()` tidak memiliki `startOffset`/`size` dan selalu gagal kompilasi Kotlin (`Unresolved reference`). Jangan pakai `retriever.setDataSource(context, uri)` langsung karena gagal pada beberapa content URI dengan kode error `0xFFFFFFEA` / `0x80000000`. Jaga descriptor tetap terbuka (misalnya di dalam blok `use`) sampai `embeddedPicture` selesai dibaca; `MediaMetadataRetriever` tidak menduplikasi fd yang diberikan, menutupnya lebih awal membuat fd dapat dipakai ulang pekerjaan lain dan memicu kegagalan yang sama.
- Untuk skema `file://`, validasi `uri.path`, keberadaan berkas, dan ukuran > 0 terlebih dahulu. `Asset.getUri()` expo-media-library Android mengembalikan `file://` dari kolom DATA MediaStore, jadi kegagalan jalur file tidak melewati cabang `content://` sama sekali. Baca lewat `FileInputStream(berkas).use { retriever.setDataSource(aliran.fd); retriever.embeddedPicture }` dengan aliran tetap terbuka sampai gambar selesai dibaca; bila gagal (mis. `setDataSource failed: status = 0xFFFFFFEA` / `0x80000000` atau akses path mentah ditolak scoped storage), fallback khusus jalur file memakai retriever baru melalui URI konten MediaStore yang dicari dari path (`setDataSource(context, uriKonten)`). Fallback ini hanya untuk jalur file, bukan pengganti jalur utama `content://` di atas.
- Tolak skema lain dengan error yang jelas. Jangan membuka URL jaringan sebagai file lokal.
- Panggil `release()` dalam blok `finally` pada seluruh jalur.
- Tangani `SecurityException`, URI tidak valid, file sudah dihapus, dan kegagalan I/O secara terpisah.
- `getEmbeddedPicture() == null` berarti tidak ada gambar yang tertanam; jangan mencatatnya sebagai error.
- Validasi byte gambar sebelum menyimpan. Periksa ukuran byte dan dimensi gambar agar file metadata yang rusak atau sangat besar tidak menghabiskan memori.
- Deteksi format gambar dari data atau hasil validasi. Jangan selalu memberi ekstensi `.jpg` jika byte aslinya PNG atau WebP.
- Jika perlu normalisasi gambar, lakukan secara eksplisit dan tetap batasi penggunaan memori.

### 4. Cache artwork

Simpan artwork di cache privat aplikasi, misalnya `context.cacheDir`, bukan di folder publik atau Media Library pengguna.

Ketentuan:

- Gunakan SHA-256 untuk nama file cache. Jangan memakai `String.hashCode()` sebagai identitas file karena dapat mengalami collision.
- Bentuk identitas cache dari Asset ID yang stabil dan informasi perubahan aset jika tersedia, misalnya modification time. Jangan hanya memakai nama lagu karena judul dapat sama.
- Periksa cache sebelum mengekstrak ulang. Pastikan file ada, tidak kosong, dan masih valid sebagai gambar.
- Tulis byte ke file sementara pada direktori yang sama, lalu pindahkan/rename ke nama final setelah penulisan berhasil. Jangan biarkan file setengah jadi dianggap cache valid.
- Tangani dua permintaan untuk aset yang sama agar tidak menulis file final secara bersamaan.
- Kembalikan URI menggunakan `Uri.fromFile(file).toString()` atau cara setara yang menghasilkan URI lokal `file://`.
- Sediakan strategi pembersihan cache lama atau manfaatkan kebijakan cache aplikasi. Jangan menyimpan salinan permanen tanpa alasan.
- Jika sumber atau metadata aset berubah, cache lama harus dapat diperbarui berdasarkan identitas cache baru.

### 5. Wrapper TypeScript dan dukungan platform

Buat satu wrapper untuk menyembunyikan detail native dari store. Gunakan tipe eksplisit:

```ts
type ArtworkModuleType = {
  getEmbeddedArtwork(
    sourceUri: string,
    cacheIdentity: string
  ): Promise<string | null>;
};
```

Untuk modul yang hanya tersedia di Android:

- Gunakan mekanisme optional native module dari paket `expo` (misalnya `requireOptionalNativeModule`) atau pola ekspor yang dibuat generator dan sesuai versi proyek.
- Pastikan pemanggilan di Web/iOS mengembalikan `null` secara aman, bukan menyebabkan aplikasi gagal saat modul diimpor.
- Pastikan nama modul yang diminta wrapper sama persis dengan `Name("Artwork")` di Kotlin.
- Jangan mengasumsikan `expo-modules-core` harus diimpor langsung jika API versi proyek mengekspornya melalui `expo`. Periksa ekspor paket yang terpasang.

### 6. Integrasi pada store musik

Pada fungsi pemindaian lagu:

1. Tetap minta izin audio menggunakan alur `expo-media-library` yang sudah dipakai proyek.
2. Ambil daftar aset audio dengan API dan tipe query yang cocok dengan versi paket proyek.
3. Ambil URI sumber aset, misalnya melalui `new Asset(asset.id).getUri()`.
4. Kirim URI sumber tersebut ke wrapper native. Jangan mengirim nama file sebagai pengganti URI.
5. Berikan cache identity stabil, minimal berdasarkan Asset ID; sertakan metadata waktu modifikasi bila tersedia.
6. Simpan URI hasil ekstraksi ke properti `artwork`. Jika hasil `null`, simpan nilai kosong agar UI memilih placeholder.
7. Pertahankan URL audio yang asli untuk `react-native-track-player`. Artwork hanya metadata tampilan.
8. Tangani error per aset. Satu file yang rusak atau tidak dapat dibaca tidak boleh menggagalkan pemindaian semua lagu.
9. Catat Asset ID, operasi, dan error yang relevan. Jangan mencatat byte gambar atau informasi sensitif yang tidak diperlukan.

Contoh penanganan per aset:

```ts
let artwork: string | undefined;

try {
  artwork = (await getEmbeddedArtwork(audioUri, cacheIdentity)) ?? undefined;
} catch (error) {
  console.warn('[artwork] ekstraksi gagal', assetId, error);
  artwork = undefined;
}
```

Jangan memakai `catch { artwork = undefined; }` tanpa log karena hal itu menghilangkan penyebab kegagalan.

### 7. Batas concurrency dan pengalaman pemuatan

Jangan mengekstrak 50 gambar sekaligus dengan satu `Promise.all(assets.map(...))`.

- Gunakan antrean atau worker pool dengan concurrency terbatas; nilai awal 3–4 aset dapat diuji pada perangkat sasaran.
- Pastikan error satu pekerjaan tidak menghentikan pekerjaan lain.
- Hindari pemindaian ulang dan ekstraksi ulang ketika cache masih valid.
- Untuk daftar lagu yang besar, utamakan tampilkan daftar audio lebih dahulu lalu isi artwork secara bertahap. Perbarui state per aset atau dalam batch kecil agar layar tidak menunggu semua cover selesai.
- Hindari pembaruan state usang ketika pemindaian baru dimulai; identifikasi sesi pemindaian atau pastikan hasil lama tidak menimpa daftar terbaru.

### 8. Fallback pada UI

Gunakan perilaku yang sama pada daftar lagu dan halaman pemutar musik.

- Jika `artwork` kosong, tampilkan placeholder yang benar-benar sudah ada di repo. Periksa aset dan path sebelum menggunakan `require()`; jangan mengarang path seperti `@/assets/placeholder.png`.
- Jika URI tersedia tetapi gambar gagal dimuat, `onError` harus mengubah state komponen sehingga sumber gambar benar-benar diganti menjadi placeholder. Logging saja tidak cukup.
- Reset status error saat URI artwork berubah agar lagu berikutnya dapat menampilkan cover normal.
- Pertahankan ukuran, rasio, `contentFit`, dan gaya desain yang sudah ada.
- Pertimbangkan membuat komponen artwork bersama agar daftar lagu dan pemutar tidak memiliki logika fallback berbeda.
- Jangan melakukan pencarian jaringan otomatis ketika artwork lokal gagal.

### 9. Izin dan batasan Android

- Pastikan izin audio Media Library sesuai dengan API dan versi Android sasaran.
- `READ_MEDIA_AUDIO` berlaku untuk akses audio pada Android modern; `READ_EXTERNAL_STORAGE` hanya relevan untuk kompatibilitas Android lama sesuai target dan konfigurasi proyek.
- Jangan menambah izin foto/video atau akses penyimpanan luas jika fitur hanya membaca audio dan tidak membutuhkannya.
- `MediaMetadataRetriever` hanya dapat membaca sumber yang benar-benar dapat diakses aplikasi. Tangani izin dicabut, aset dihapus, URI tidak valid, dan `SecurityException`.
- Modul Kotlin Android tidak otomatis tersedia di Web atau iOS. Platform tanpa implementasi harus memiliki hasil aman atau implementasi tersendiri bila diminta.
- Tidak semua file audio memiliki embedded picture. Jangan menjanjikan cover untuk file yang metadata-nya memang tidak menyimpan gambar.

## Pengujian dan verifikasi

### Pengujian TypeScript/unit

Uji setidaknya:

- Native module mengembalikan URI file ketika cover ditemukan.
- Native module mengembalikan `null` ketika file tidak mempunyai cover.
- Native module tidak tersedia pada platform non-Android dan wrapper mengembalikan `null`.
- Error native diteruskan dan dicatat oleh store.
- Kegagalan satu aset tidak menggagalkan aset lain.
- Batas concurrency dipatuhi.
- Cache hit menghindari ekstraksi ulang.
- Cache identity berubah ketika aset berubah.
- Gambar yang gagal dimuat diganti dengan placeholder.

Mock native module dan `expo-image` boleh digunakan untuk unit test logika JavaScript. Namun mock tidak membuktikan bahwa Kotlin benar-benar mengekstrak byte atau bahwa Android dapat menampilkan file hasil cache.

### Verifikasi Android nyata

Uji pada APK/perangkat Android dengan beberapa file:

- File audio dengan embedded cover.
- File audio tanpa embedded cover.
- URI sumber `content://`.
- URI sumber `file://`, jika alur proyek menghasilkannya.
- File yang tidak dapat diakses atau sudah dihapus.
- Cache yang sudah ada dan cache yang rusak.
- Gambar dengan format dan ukuran berbeda.

Pastikan URI hasil benar-benar menunjuk ke file cache yang ada dan dapat dibaca oleh `expo-image`. Pastikan daftar lagu serta pemutaran `react-native-track-player` tetap berfungsi.

Jangan menyatakan ekstraksi native berhasil hanya berdasarkan unit test yang memock native module.

## Build dan batas workflow

- Penambahan atau perubahan kode Kotlin mengubah binary native. Fast Refresh/Metro atau pembaruan JavaScript tidak memasukkan kode Kotlin baru ke APK yang sudah terpasang.
- Setelah Local Expo Module dibuat atau kode native berubah, APK harus dibangun ulang agar modul terdaftar di aplikasi.
- Ikuti workflow GitHub Actions yang sudah ditetapkan proyek. Jangan menjalankan build lokal jika aturan proyek melarangnya.
- Jangan mengubah workflow build tanpa permintaan eksplisit.
- Jangan menjalankan `prebuild --clean` tanpa memeriksa dampak pada native project.
- Jangan menyatakan build berhasil sebelum workflow selesai sukses dan artefak APK tersedia.

## Format laporan

Setelah menganalisis atau mengimplementasikan, laporkan:

1. Akar masalah dan bukti file/baris.
2. Versi Expo/paket dan API yang benar-benar diperiksa.
3. File yang diubah serta alasan tiap perubahan.
4. Hasil pengujian unit, lint, TypeScript, dan verifikasi Android yang benar-benar dijalankan.
5. Hal yang belum diuji atau belum dapat dipastikan.
6. Apakah APK baru diperlukan.
7. Konfirmasi bahwa `expo-media-library` dan `react-native-track-player` tetap dipertahankan.

## Referensi resmi

- Expo Modules API — https://docs.expo.dev/modules/get-started/
- Expo Module API (`AsyncFunction` dan Kotlin Coroutine) — https://docs.expo.dev/modules/module-api/
- Konfigurasi `expo-module.config.json` — https://docs.expo.dev/modules/module-config/
- Referensi `expo-media-library` — https://docs.expo.dev/versions/latest/sdk/media-library/
- Android `MediaMetadataRetriever` — https://developer.android.com/reference/android/media/MediaMetadataRetriever
- Implementasi Android Expo MediaLibrary — https://github.com/expo/expo/tree/main/packages/expo-media-library/android/src/main/java/expo/modules/medialibrary

Selalu periksa ulang dokumentasi yang sesuai dengan versi SDK dan paket yang terpasang. Contoh di skill ini adalah pola implementasi; detail import, tipe, package Kotlin, dan konfigurasi harus mengikuti generator serta versi proyek.
