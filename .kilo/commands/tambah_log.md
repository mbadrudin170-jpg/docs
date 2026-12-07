---
description: Tambahkan log diagnostik terarah hanya pada file yang diizinkan pengguna
agent: code
---

# Tambah Log Diagnostik Terarah

## 1. Batas perubahan — prioritas tertinggi

**Batas file yang disebutkan pengguna adalah batas mutlak perubahan. Menelusuri seluruh repo bukan izin untuk mengedit seluruh repo.**

1. Jika pengguna menyebut satu file, hanya file tersebut yang boleh diubah.
2. Jika pengguna menyebut beberapa file, hanya file yang disebutkan tersebut yang boleh diubah.
3. File lain boleh dibaca untuk memahami import, pemanggil, fungsi, state, service, repository, callback, API, database, atau native module. Membaca bukan izin untuk mengedit.
4. Dilarang menambahkan, mengubah, memindahkan, memformat ulang, atau menghapus log maupun kode di file di luar daftar yang diizinkan. Larangan ini berlaku untuk file yang diimpor langsung/tidak langsung, file pemanggil, dependency, generated file, konfigurasi, dan file lain di repo.
5. Jangan memperluas cakupan karena merasa log di file lain diperlukan agar investigasi lengkap.
6. Jika titik diagnostik berada di luar file yang diizinkan, jangan mengeditnya. Catat keterbatasan tersebut dalam laporan dan minta izin sebelum memperluas cakupan.
7. Jika pengguna tidak menentukan file, tentukan kandidat file paling relevan dari gejala dan arsitektur. Sebelum mengedit, nyatakan file yang akan disentuh dan minta konfirmasi bila cakupannya tidak jelas. Jangan menganggap permintaan debugging sebagai izin instrumentasi seluruh repo.
8. Jika pengguna secara eksplisit meminta instrumentasi seluruh repo atau fitur lintas file, cakupan hanya seluas yang disebutkan. Tetap jangan mengubah file yang tidak relevan.
9. Instruksi ini mengalahkan frasa umum seperti "telusuri seluruh alur", "instrumentasi menyeluruh", atau kebutuhan diagnostik yang muncul saat membaca dependency.

## 2. Pemeriksaan sebelum mengedit

1. Identifikasi root workspace dan repository aktif. Jika repo tidak memiliki branch `master`, gunakan `main`.
2. Baca instruksi awal repository, `.agents.md` jika tersedia, `README.md`, `AGENTS.md`, `MEMORI.md`, aturan yang berlaku, dan skill relevan.
3. Periksa referensi proyek yang relevan sesuai aturan repository; jangan mengubah repository referensi.
4. Identifikasi framework, bahasa, versi SDK, arsitektur, logger, konfigurasi level, dan pola log yang sudah digunakan.
5. Baca seluruh file yang diizinkan untuk diedit. Baca file dependency seperlunya hanya untuk memahami alur dan API.
6. Catat kondisi awal Git status/diff agar perubahan pengguna yang sudah ada tidak tertimpa atau dianggap sebagai hasil command ini.
7. Tentukan pertanyaan diagnostik dan titik log minimum yang dapat menjawabnya. Jangan menambahkan log hanya karena sebuah fungsi ditemukan saat penelusuran.

## 3. Aturan instrumentasi

- Utamakan bukti diagnostik yang cukup, bukan jumlah log.
- Setiap log baru wajib menyertakan nama variabel dan nilai relevan. Untuk data rahasia, tetap sertakan nama variabel tetapi samarkan nilainya.
- Catat hanya variabel yang membantu membuktikan alur, keputusan, perubahan state, hasil, atau penyebab kegagalan.
- Jangan mencatat semua parameter/lokal secara otomatis kecuali pengguna secara eksplisit meminta pencatatan seluruh variabel dalam cakupan yang diizinkan.
- Jangan mengevaluasi ekspresi dua kali hanya untuk logging. Simpan hasil perhitungan dan gunakan nilai yang sama.
- Jangan mencetak seluruh objek, array, atau payload besar jika ringkasan terstruktur sudah cukup.
- Jangan membuat log duplikat yang tidak menambah bukti.
- Jangan mengubah perilaku bisnis, urutan operasi, kondisi, nilai return, penanganan error, atau timing hanya demi logging.
- Jangan mengganti logger atau menambah dependency tanpa kebutuhan terbukti dan persetujuan jika diperlukan.
- Jangan menghapus, mengubah, memindahkan, atau merapikan log lama maupun log baru tanpa izin eksplisit pengguna.

## 4. Jejak pemanggilan fungsi

Di dalam file yang diizinkan, tambahkan log pada titik yang relevan untuk membedakan:

- `call_requested`: pemanggil meminta fungsi dijalankan.
- `started`: eksekusi benar-benar memasuki badan fungsi.
- `completed`: fungsi selesai normal, termasuk jalur `return` dini jika relevan.
- `failed`: fungsi gagal; sertakan error dan stack trace pada batas penanganan yang tepat.
- `skipped`: fungsi/langkah dilewati; catat kondisi dan alasan.
- `scheduled`: pekerjaan masuk timer, antrean, scheduler, atau mekanisme async.
- `pending` / `unknown`: belum ada hasil akhir atau bukti belum cukup.
- `cancelled`: operasi dibatalkan, jika mekanisme cancellation tersedia.

Jangan menyimpulkan fungsi tidak dipanggil hanya karena log `started` tidak muncul. Bisa jadi pemanggil tidak berjalan, callback belum dipicu, pekerjaan masih antre, atau instrumentasi berada di file lain yang tidak diizinkan untuk diubah.

Telusuri call chain lintas file dengan membaca kode, tetapi pasang log hanya pada file yang diizinkan. Jika bukti pemanggilan membutuhkan log tambahan di luar cakupan, laporkan kebutuhan itu dan minta izin.

Untuk operasi asynchronous, bedakan pendaftaran callback, event diterima, callback mulai, hasil `await`, penyelesaian, timeout, cancellation, dan error. Pastikan error fire-and-forget tidak hilang.

Gunakan ID invocation/correlation bila diperlukan dan dapat diterapkan tanpa mengubah kontrak atau perilaku aplikasi.

## 5. Penyesuaian berdasarkan framework

Identifikasi framework dari manifest dan kode aktual. Jangan mencampur API antarframework.

### Flutter / Dart

- Ikuti logger yang sudah dipakai. Jika belum ada, gunakan fasilitas yang sesuai seperti `debugPrint` atau `dart:developer` setelah memeriksa pola proyek.
- Untuk error, sertakan exception dan stack trace; jangan menelan error.
- Perhatikan `Future`, `Stream`, callback, timer, lifecycle widget, `initState`, `dispose`, dan `build`.
- Untuk Riverpod atau state management lain, catat pemicu, perubahan state, dan hasil pada titik yang berada di file yang diizinkan.
- Jangan menambahkan log setiap kali `build` berjalan kecuali memang diperlukan untuk mendiagnosis rebuild.
- Untuk MethodChannel/EventChannel, catat sisi yang memang berada dalam cakupan. Jangan mengedit implementasi Kotlin/Swift jika tidak diizinkan.

### React Native / Expo / TypeScript

- Ikuti logger yang sudah dipakai; jika belum ada, gunakan fasilitas yang sesuai dengan pola proyek.
- Untuk Promise, `async/await`, dan callback, catat awal, hasil, error, serta durasi bila relevan.
- Perhatikan render komponen, `useEffect`, cleanup, dependency, event handler, navigation, dan lifecycle aplikasi.
- Untuk Zustand, Context, atau state management lain, catat action dan perubahan state pada file yang diizinkan.
- Jangan menambahkan log pada setiap render atau setiap perubahan state tanpa pertanyaan diagnostik yang jelas.
- Untuk Expo Modules/native Android/iOS, jangan mengedit file Kotlin/Swift atau konfigurasi native jika tidak termasuk daftar file yang diizinkan.

### Teknologi lain

Gunakan API logging resmi atau logger yang sudah digunakan proyek. Verifikasi versi dan perilakunya. Jangan mengasumsikan API Flutter atau Expo tersedia pada teknologi lain.

## 6. Keamanan dan level log

- Jangan pernah mencatat password, token, API key, secret, kredensial, cookie, private key, isi `.env`, atau data autentikasi mentah.
- Untuk nilai sensitif, catat nama variabel dengan nilai aman seperti `[REDACTED]`, `provided`, atau `missing`.
- Hindari data pribadi dan identifier perangkat/jaringan yang tidak diperlukan.
- Gunakan level yang didukung logger proyek: TRACE/DEBUG untuk detail diagnostik, INFO untuk ringkasan, WARNING untuk kondisi tidak ideal, ERROR untuk kegagalan.
- Jangan menganggap log otomatis hilang di release. Ikuti konfigurasi/filter logger proyek; jangan mengubah kebijakan release tanpa izin.
- Jangan menghapus log lama yang berisiko membocorkan data. Laporkan lokasi dan risikonya, lalu minta izin untuk mengubahnya.

## 7. Verifikasi dan perlindungan perubahan lain

1. Jalankan pemeriksaan non-build yang diizinkan dan sesuai framework. Jangan menjalankan build lokal atau memicu GitHub Actions.
2. Periksa `git diff` setelah perubahan.
3. Pastikan **setiap file yang berubah termasuk dalam daftar file yang secara eksplisit diizinkan pengguna**.
4. Pastikan tidak ada perubahan sampingan pada file import, dependency, konfigurasi, generated file, atau file lain.
5. Jika ditemukan perubahan di luar cakupan yang dibuat oleh pekerjaan ini, jangan menghapus atau memulihkannya secara otomatis. Identifikasi sumber perubahan, pertahankan perubahan pengguna, lalu minta izin untuk tindakan koreksi.
6. Jangan menyatakan verifikasi berhasil jika pemeriksaan tidak dijalankan atau gagal.

## 8. Format laporan

Laporkan secara ringkas:

1. **Cakupan yang diizinkan:** daftar file yang pengguna tentukan.
2. **File yang diubah:** daftar aktual; harus merupakan bagian dari cakupan yang diizinkan.
3. **File yang hanya dibaca:** sebutkan dependency penting yang ditelusuri tanpa diedit.
4. **Log yang ditambahkan:** lokasi/fungsi dan pertanyaan diagnostik yang dijawab.
5. **Keterbatasan:** titik yang membutuhkan instrumentasi di file luar cakupan.
6. **Verifikasi:** pemeriksaan non-build dan hasilnya.
7. **Build:** tegaskan bahwa tidak ada build lokal atau pemicu GitHub Actions.

**Prinsip akhir: pahami alur aplikasi seluas yang diperlukan, tetapi ubah hanya file yang secara eksplisit diizinkan pengguna.**
