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

- **Setiap log baru yang ditambahkan oleh command ini wajib menggunakan `log.debug`.** Command ini khusus untuk menambahkan log debugging sementara; jangan gunakan `log.info`, `log.warn`, `log.error`, atau `log.trace` untuk log baru.
- Gunakan `log.debug` juga saat mencatat cabang gagal atau exception yang sedang diinvestigasi. Jangan mengubahnya menjadi `log.error`, karena command ini tidak membuat log operasional permanen.
- Jika logger proyek tidak menyediakan `log.debug`, jangan menggantinya diam-diam dengan `console.log`, `debugPrint`, `Log.d`, atau level lain. Laporkan ketidakcocokan logger dan minta arahan sebelum menambahkan log.
- Aturan ini hanya mengatur log baru yang ditambahkan melalui command debugging ini; log permanen operasional tetap mengikuti skill `panduan-log`.
- Utamakan bukti diagnostik yang cukup, bukan jumlah log.
- **Masukkan variabel yang benar-benar ingin diperiksa secara langsung dengan object shorthand.** Contoh yang diutamakan: `log.debug({ ssid, idSsid, daftar });`. Dengan cara ini nama variabel dan nilainya tampil bersama.
- Jangan membuat properti metadata atau label buatan seperti `tipe: 'completed'`, `fungsi: 'useEffect:opsiSandi'`, atau `jumlah: daftar.length` hanya untuk mempercantik log. Jangan mengganti variabel asli dengan hasil turunan seperti `.length`, kecuali pengguna memang meminta nilai turunan tersebut atau nilai itu penting untuk diagnosis.
- Jangan membungkus variabel dalam objek dengan nama properti yang dibuat-buat. Gunakan nama variabel asli sebagai shorthand: `{ ssid, idSsid, daftar }`, bukan `{ namaSsid: ssid, jumlah: daftar.length }`.
- Jika hanya satu nilai yang diperlukan, boleh gunakan `log.debug(namaVariabel)`; jika beberapa variabel, utamakan `log.debug({ namaVariabel, variabelLain })` agar nama dan nilai mudah dikenali.
- Setiap log baru wajib menyertakan variabel yang relevan beserta nilainya. Untuk data rahasia, tetap gunakan nama variabel tetapi samarkan nilainya; jangan mencetak nilai rahasia mentah.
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

- Gunakan `log.debug` dari logger proyek yang sudah tersedia. Jika logger tidak menyediakan API tersebut, hentikan penambahan log dan laporkan kendalanya.
- Untuk error, sertakan exception dan stack trace; jangan menelan error.
- Perhatikan `Future`, `Stream`, callback, timer, lifecycle widget, `initState`, `dispose`, dan `build`.
- Untuk Riverpod atau state management lain, catat pemicu, perubahan state, dan hasil pada titik yang berada di file yang diizinkan.
- Jangan menambahkan log setiap kali `build` berjalan kecuali memang diperlukan untuk mendiagnosis rebuild.
- Untuk MethodChannel/EventChannel, catat sisi yang memang berada dalam cakupan. Jangan mengedit implementasi Kotlin/Swift jika tidak diizinkan.

### React Native / Expo / TypeScript

- Gunakan `log.debug` dari logger proyek yang sudah tersedia. Jika logger tidak menyediakan API tersebut, hentikan penambahan log dan laporkan kendalanya.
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
- Untuk setiap log baru dari command ini, gunakan hanya `log.debug`; jangan memilih level lain berdasarkan jenis peristiwa.
- Jangan menganggap log otomatis hilang di release. Ikuti konfigurasi/filter logger proyek; jangan mengubah kebijakan release tanpa izin.
- Jangan menghapus log lama yang berisiko membocorkan data. Laporkan lokasi dan risikonya, lalu minta izin untuk mengubahnya.

## 7. Verifikasi wajib setelah menambahkan log

**Jangan berhenti setelah menulis log. Periksa setiap log yang ditambahkan dan jalankan pemeriksaan yang sesuai sebelum menyatakan pekerjaan selesai.**

1. Periksa setiap pemanggilan logger: API dan argumennya valid untuk versi framework/logger proyek, semua variabel benar-benar tersedia dalam scope, nama variabel benar, tipe/nullability sesuai, import tersedia, dan tidak ada referensi undefined.
2. Pastikan object shorthand hanya memakai variabel yang memang ada, misalnya `log.debug({ ssid, idSsid, daftar })`. Pastikan tidak ada metadata buatan atau ekspresi turunan yang tidak diminta.
3. Pastikan logging tidak mengubah alur, nilai return, urutan operasi, timing, perilaku async, atau mengevaluasi ekspresi yang memiliki efek samping lebih dari sekali.
4. Jalankan pemeriksaan non-build yang tersedia dan sesuai konfigurasi proyek, dengan target sesempit mungkin:
   - **Flutter/Dart:** jalankan formatter check pada file yang diizinkan, lalu `dart analyze` atau `flutter analyze` sesuai proyek. Jangan menjalankan build.
   - **Expo/React Native/TypeScript:** jalankan formatter/linter yang dikonfigurasi proyek pada file yang diizinkan, lalu `tsc --noEmit` atau pemeriksaan tipe resmi proyek jika tersedia. Jangan menganggap `tsc` tersedia bila proyek tidak menggunakannya.
   - **Teknologi lain:** gunakan formatter, linter, analyzer, atau type checker resmi yang benar-benar dikonfigurasi proyek.
5. Periksa skrip dan konfigurasi proyek terlebih dahulu. Jangan memasang dependency, mengunduh tool, atau mengubah konfigurasi hanya untuk menjalankan pemeriksaan.
6. Jika pemeriksaan menemukan error, tentukan apakah error berasal dari log baru atau sudah ada sebelumnya. Perbaiki hanya error yang disebabkan oleh log baru dan hanya di file yang diizinkan. Jangan memperbaiki kode bisnis atau error lama yang tidak terkait.
7. Jika perbaikan membutuhkan perubahan di luar cakupan file, jangan lakukan. Laporkan error dan minta izin.
8. Jika pemeriksaan tidak tersedia atau tidak dapat dijalankan, laporkan dengan jelas; jangan mengklaim log bebas error atau tervalidasi.
9. Pemeriksaan statis yang lolos bukan jaminan mutlak bebas dari semua error runtime. Jelaskan batas verifikasi secara akurat.

## 8. Perlindungan perubahan lain

1. Periksa `git diff` setelah perubahan.
2. Pastikan **setiap file yang berubah termasuk dalam daftar file yang secara eksplisit diizinkan pengguna**.
3. Pastikan tidak ada perubahan sampingan pada file import, dependency, konfigurasi, generated file, atau file lain.
4. Jika ditemukan perubahan di luar cakupan yang dibuat oleh pekerjaan ini, jangan menghapus atau memulihkannya secara otomatis. Identifikasi sumber perubahan, pertahankan perubahan pengguna, lalu minta izin untuk tindakan koreksi.

## 9. Format laporan

Laporkan secara ringkas:

1. **Cakupan yang diizinkan:** daftar file yang pengguna tentukan.
2. **File yang diubah:** daftar aktual; harus merupakan bagian dari cakupan yang diizinkan.
3. **File yang hanya dibaca:** sebutkan dependency penting yang ditelusuri tanpa diedit.
4. **Log yang ditambahkan:** lokasi/fungsi dan pertanyaan diagnostik yang dijawab.
5. **Keterbatasan:** titik yang membutuhkan instrumentasi di file luar cakupan.
6. **Verifikasi:** pemeriksaan non-build dan hasilnya.
7. **Build:** tegaskan bahwa tidak ada build lokal atau pemicu GitHub Actions.

**Prinsip akhir: pahami alur aplikasi seluas yang diperlukan, tetapi ubah hanya file yang secara eksplisit diizinkan pengguna.**
