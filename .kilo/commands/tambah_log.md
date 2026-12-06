---
description: Tambah instrumentasi log secara menyeluruh untuk debugging
agent: code
---

# Tambah Log untuk Debugging Intensif

## Tujuan

Saat pengguna memanggil command ini, lakukan instrumentasi log secara menyeluruh pada alur yang berpotensi menyebabkan bug atau perilaku aplikasi yang tidak diinginkan. Tujuannya adalah menemukan titik masalah berdasarkan bukti runtime, bukan menebak penyebab dari source code saja.

**Utamakan bukti yang cukup, bukan jumlah log.** Tambahkan log hanya pada titik yang membantu membuktikan alur, nilai, keputusan, atau penyebab masalah. Setiap log wajib menyertakan nama variabel dan nilainya yang relevan. Jangan membuat log berulang atau mencatat setiap langkah jika tidak memberi informasi baru. Jangan menghapus atau mengubah log yang sudah ada maupun log yang baru ditambahkan tanpa izin eksplisit pengguna.

Command ini bersifat global untuk semua repository, framework, bahasa, platform, dan kategori aplikasi. Identifikasi teknologi serta arsitektur proyek terlebih dahulu; jangan mengasumsikan proyek selalu menggunakan Flutter atau React Native Expo.

## 1. Pemeriksaan wajib sebelum mengubah kode

1. Pastikan root workspace dan repository aktif. Jika repository tidak memiliki branch `master`, gunakan branch `main`.
2. Ikuti instruksi awal repository: baca `.agents.md` jika tersedia, `README.md`, `AGENTS.md`, `MEMORI.md`, dan seluruh aturan yang berlaku.
3. Periksa folder `referensi_github/` sesuai aturan repository. Inventarisasi dan telusuri referensi yang relevan dengan fitur atau teknologi yang sedang di-debug. Jangan mengubah repository referensi.
4. Baca command ini, skill yang relevan, serta seluruh file skill yang dirujuk oleh indeks.
5. Periksa indeks dan daftar skill untuk menemukan skill yang benar-benar tersedia dan relevan dengan logging/observabilitas. Muat skill tersebut jika ditemukan. Jangan mengarang atau menganggap ada skill dengan nama tertentu. Jika tidak ada, lanjutkan berdasarkan aturan ini dan aturan global.
6. Identifikasi logger, package, konfigurasi level, format log, dan pola logging yang sudah dipakai. Gunakan sistem yang ada; jangan membuat logger, wrapper, package, atau backend duplikat tanpa alasan yang terbukti.
7. Baca implementasi dari pemicu awal sampai hasil akhir: pemanggil, fungsi yang dipanggil, state, service, repository, API, database, callback, native module, dan konfigurasi terkait sesuai alur.
8. Sebelum mengedit, baca seluruh file yang akan diubah. Jangan mengubah perilaku bisnis hanya untuk mempermudah logging.

Jika konteks bug sudah dijelaskan pengguna, langsung gunakan konteks itu. Jangan meminta pengguna mengulang informasi yang sudah tersedia. Jika penyebab belum diketahui, telusuri jalur paling mungkin dari gejala dan instrumentasikan semua titik relevan yang dapat membuktikan atau menggugurkan dugaan.

## 2. Cakupan instrumentasi

Tambahkan log hanya pada titik dalam alur yang relevan dan dapat membantu menguji dugaan penyebab. Telusuri alur dari UI/pemicu hingga sumber hasilnya, tetapi jangan memasang log di setiap fungsi atau setiap langkah secara otomatis. Setiap log harus menjawab pertanyaan diagnostik tertentu dan menyertakan nama variabel beserta nilainya yang relevan.

### A. Pemanggilan dan siklus hidup fungsi

Bedakan setiap kejadian berikut sesuai alur yang benar-benar ada:

- `call_requested`: pemanggil akan memanggil fungsi atau menjadwalkan pekerjaan.
- `scheduled`: pekerjaan sudah masuk timer, antrean, scheduler, isolate, atau mekanisme penjadwalan.
- `started`: eksekusi benar-benar masuk ke badan fungsi.
- `completed`: fungsi selesai secara normal; catat ringkasan hasil dan durasi.
- `failed`: fungsi gagal; catat error dan stack trace.
- `skipped`: fungsi atau langkah dilewati; catat kondisi dan alasan.
- `cancelled`: operasi dibatalkan; catat sumber dan alasan.
- `pending`: pekerjaan sudah dipanggil/dijadwalkan/dimulai tetapi belum memiliki hasil akhir pada batas pengamatan.

Jangan menyamakan fungsi yang diminta untuk dipanggil dengan fungsi yang benar-benar mulai berjalan. Ketiadaan log `started` tidak otomatis membuktikan fungsi tidak dipanggil. Jika instrumentasi tidak lengkap, gunakan status `not_observed` atau `unknown`, bukan kesimpulan palsu.

Untuk setiap fungsi dalam cakupan:

- Catat nama fungsi, class/module, file, caller, trigger, dan ID pemanggilan.
- Catat hanya parameter yang relevan untuk membuktikan masalah; sertakan nama variabel dan nilainya.
- Catat keputusan kondisi dan cabang yang dipilih jika keputusan tersebut berpengaruh terhadap gejala.
- Catat jalur `return` atau hasil pemanggilan jika diperlukan untuk membuktikan titik berhenti atau hasil yang salah.
- Catat exception pada batas penanganan yang tepat; jangan menelan atau mencatat error yang sama berulang-ulang di semua lapisan.

### B. Parameter, variabel, dan perubahan nilai

Gunakan level TRACE/DEBUG hanya ketika nilai diagnostik rinci memang diperlukan untuk menguji dugaan tertentu. Setiap log wajib menyertakan nama variabel dan nilainya, tetapi pilih hanya variabel yang relevan dengan kejadian tersebut:

- Parameter fungsi/callback yang memengaruhi hasil atau jalur eksekusi.
- Variabel lokal atau hasil perhitungan yang dicurigai menjadi sumber masalah.
- Nilai sebelum/sesudah perubahan state jika perubahan tersebut relevan.
- Nilai yang menentukan percabangan, validasi, atau hasil operasi asynchronous.
- Data dari event, API, database, service, atau native module yang diperlukan untuk membuktikan masalah.
- Nilai return atau ringkasan hasil jika dibutuhkan untuk menelusuri hasil akhir.

Jangan mencatat semua parameter, semua variabel lokal, atau setiap nilai antara secara otomatis. Jangan mengevaluasi ekspresi dua kali hanya untuk membuat log; simpan hasil perhitungan ke variabel lalu gunakan nilai yang sama untuk log dan proses.

Untuk objek atau collection, catat hanya properti yang relevan. Jika data terlalu besar, pilih ringkasan yang berguna seperti jumlah item atau status; jangan mencetak seluruh objek/array atau payload.

### C. Alur asynchronous, event, dan lifecycle

Periksa dan instrumentasikan sesuai teknologi yang dipakai:

- `Future`/`Promise`, `async/await`, callback, dan proses fire-and-forget.
- Timer, retry, debounce, throttle, antrean, dan pekerjaan background.
- Stream, subscription, event listener, serta pendaftaran dan pelepasan listener.
- UI event, tombol, gesture, navigation/route, lifecycle aplikasi dan komponen/widget.
- State management, provider, notifier, store, observer, dan perubahan state.
- Isolate, worker, task paralel, serta sinkronisasi antarproses.
- Koneksi jaringan, request/response, database, cache, filesystem, dan permission.

Bedakan callback yang didaftarkan, event yang diterima, callback yang mulai berjalan, callback yang selesai, dan callback yang gagal. Untuk stream, bedakan subscription dibuat, event diterima, handler dijalankan, stream selesai, dan subscription dibatalkan.

Untuk setiap operasi async, catat waktu mulai, hasil setiap tahap penting, waktu selesai, durasi, timeout, cancellation, dan error. Pastikan error pada proses fire-and-forget tetap diamati.

### D. Batas integrasi dan platform

Jika alur melewati batas modul atau platform, catat sisi pengirim dan penerima. Contohnya:

- JavaScript/TypeScript ↔ Native Android/iOS.
- Flutter/Dart ↔ MethodChannel/EventChannel atau plugin native.
- Aplikasi ↔ API/backend.
- UI ↔ service/repository/database.
- Parent ↔ child process, worker, atau isolate.

Catat nama metode/event, platform dan versi yang relevan, parameter aman yang dikirim, apakah pemanggilan sampai ke penerima, awal eksekusi penerima, hasil yang dikirim kembali, durasi, exception, dan status akhir. Jangan menyimpulkan native method berjalan hanya karena pemanggil berhasil membuat Promise/Future atau memanggil bridge.

Untuk fitur yang bergantung pada permission, status jaringan, sensor, perangkat keras, atau API platform, catat status aktual, hasil pemeriksaan kemampuan, alasan pembatasan, fallback, serta metode yang benar-benar dipakai.

## 3. ID korelasi dan format log

Buat satu ID unik untuk setiap invocation. Teruskan ID tersebut ke fungsi anak atau tahap berikutnya jika memungkinkan.

Gunakan field sesuai kemampuan logger proyek, misalnya:

- `event`, `level`, `timestamp`
- `function`, `class`, `file`, `caller`, `trigger`
- `invocationId`, `parentInvocationId`, `traceId`
- `arguments`, `variables`, `stateBefore`, `stateAfter`
- `status`, `reason`, `returnValue`, `resultCount`
- `durationMs`, `attempt`, `iteration`
- `exception`, `stackTrace`

Gunakan format konsisten agar urutan pemanggilan mudah ditelusuri. Awali log dengan identitas modul/fungsi jika logger proyek belum mendukung field terstruktur.

Prioritas level:

- TRACE: nilai variabel dan langkah internal yang rinci, termasuk iterasi.
- DEBUG: parameter, perubahan state, kondisi, hasil antara, dan batas operasi.
- INFO: ringkasan operasi penting yang dimulai dan selesai.
- WARNING: kondisi tidak ideal, fallback, permission ditolak, atau proses dilewati.
- ERROR: operasi gagal beserta exception dan stack trace.

Jangan hanya menambahkan log pada blok `catch`. Log harus menunjukkan di mana proses mulai, langkah terakhir yang berhasil, data yang masuk/keluar, cabang yang dipilih, serta titik kegagalannya.

## 4. Keamanan data dan kualitas log

Mode debugging boleh sangat rinci, tetapi **jangan pernah mencatat nilai mentah untuk data rahasia**. Ini tetap berlaku ketika pengguna meminta log sebanyak mungkin.

- Jangan mencatat password Wi-Fi, password akun, token, API key, secret, kredensial, cookie, private key, isi file `.env`, atau data autentikasi mentah.
- Pertahankan informasi diagnostiknya dengan mencatat status seperti `provided`, `missing`, `redacted`, sumber nilai, tipe data, valid/tidak valid, dan hasil validasi tanpa membocorkan isinya.
- Untuk data pribadi atau identifier perangkat/jaringan, catat hanya nilai yang memang diperlukan untuk menemukan masalah. Hindari mengirim atau menyimpan log tersebut ke layanan eksternal tanpa instruksi dan alasan yang jelas.
- Jika menemukan log lama yang tampak membocorkan secret atau data sensitif, jangan mengubah atau menghapusnya sendiri. Laporkan lokasi dan risikonya tanpa menyalin nilai rahasia, lalu minta izin eksplisit pengguna sebelum mengubah log tersebut. Untuk log baru, jangan pernah mencatat nilai rahasia mentah; tetap sertakan nama variabel dan gunakan nilai aman seperti `[REDACTED]`, `provided`, atau `missing`.
- Jangan memasukkan secret atau data pribadi mentah ke laporan, commit, issue, atau memori.

Jangan menghapus, mengubah, memindahkan, atau merapikan log lama hanya karena jumlahnya banyak, dianggap berlebihan, atau memuat nilai sensitif. Tindakan tersebut hanya boleh dilakukan setelah izin eksplisit pengguna.

## 5. Aturan implementasi

1. Pertahankan seluruh log yang sudah ada tanpa perubahan.
2. Jangan menghapus, mengubah, memindahkan, atau merapikan log lama maupun log baru tanpa izin eksplisit pengguna.
3. Untuk setiap log baru, sertakan nama variabel dan nilainya yang relevan; untuk data rahasia, samarkan nilainya tanpa menghilangkan nama variabel.
3. Jangan mengganti logger/package yang sudah dipakai hanya karena ada alternatif lain.
4. Jangan menambahkan dependency observabilitas baru kecuali benar-benar diperlukan dan sudah mendapat persetujuan pengguna jika mengubah dependency.
5. Jangan mengubah alur, urutan operasi, kondisi, nilai return, penanganan error, atau timing bisnis hanya demi logging.
6. Jangan membuat log duplikat yang tidak menambah bukti. Setiap log harus menjawab pertanyaan diagnostik tertentu.
7. Catat semua jalur yang relevan, termasuk jalur sukses, gagal, return dini, fallback, cache hit/miss, permission ditolak, timeout, cancellation, data kosong, dan platform tidak didukung.
8. Jangan menelan exception. Jangan mengubah kegagalan menjadi sukses hanya agar proses terlihat berjalan.
9. Gunakan mekanisme level/filter logger yang tersedia. Log TRACE/DEBUG yang sangat rinci dapat dibatasi ke mode development/debug, tetapi kode log tetap dipertahankan. Jangan menghilangkan catatan WARNING/ERROR yang diperlukan untuk diagnosis.
10. Jika belum ada logger, gunakan fasilitas logging bawaan teknologi yang sudah tersedia dengan format konsisten. Jangan membuat abstraksi besar untuk pekerjaan sementara tanpa kebutuhan yang terbukti.
11. Tambahkan komentar singkat hanya jika diperlukan untuk menjelaskan ID korelasi atau alasan instrumentasi yang tidak jelas dari kode.
12. Jangan menjalankan build lokal atau memicu GitHub Actions. Ikuti aturan global build hanya melalui GitHub Actions; pengguna sendiri yang menjalankan build secara manual.

## 6. Verifikasi setelah instrumentasi

Lakukan pemeriksaan non-build yang sesuai dengan teknologi dan aturan proyek, misalnya:

- Flutter: `flutter analyze`.
- React Native Expo: `npx eslint` dan `npx tsc --noEmit`.
- Teknologi lain: gunakan formatter, linter, type checker, atau pemeriksaan statis yang tidak menghasilkan artefak build.

Sebelum menjalankan command pemeriksaan, pastikan command tersebut tidak memicu bundling, kompilasi, packaging, atau build. Jangan menjalankan build lokal, emulator, development build, atau workflow GitHub Actions.

Periksa ulang:

- Log berada di jalur eksekusi yang benar dan tidak hanya pada pemanggil.
- Setiap invocation dapat dikorelasikan dari awal sampai hasil akhir.
- Semua cabang dan jalur keluar yang relevan memiliki bukti.
- Setiap log baru menyertakan nama variabel dan nilai relevan; nilai rahasia disamarkan.
- Hanya variabel yang diperlukan yang dicatat, bukan seluruh scope, objek/array, atau payload.
- Error dan stack trace tetap dapat ditelusuri.
- Tidak ada secret mentah pada log baru.
- Logging tidak mengubah perilaku fungsi.
- Semua log lama tetap utuh dan tidak berubah.

Jika pemeriksaan statis tidak dapat dijalankan, laporkan alasannya. Jangan mengklaim kode sudah teruji atau bug sudah ditemukan tanpa bukti runtime.

## 7. Format laporan hasil

Setelah instrumentasi selesai, laporkan:

1. **Ruang lingkup:** fitur, skenario, file, dan fungsi yang diperiksa/diinstrumentasi.
2. **Titik log yang ditambahkan:** fungsi mulai/selesai/gagal, parameter, variabel, state, cabang, async, event, dan batas integrasi.
3. **Log lama:** log yang dipertahankan serta log sensitif yang nilainya disamarkan.
4. **Cakupan yang belum lengkap:** fungsi, jalur, platform, atau native code yang belum dapat diinstrumentasi dan alasannya.
5. **Pemeriksaan:** lint/type check/analisis statis yang dijalankan beserta hasilnya.
6. **Build:** tegaskan bahwa tidak ada build lokal maupun pemicu GitHub Actions yang dilakukan; pengguna menjalankan build sendiri.
7. **Langkah debugging:** sebutkan skenario yang perlu dijalankan pengguna dan bagian log yang perlu dikirim agar akar masalah dapat ditelusuri.

**Jangan menghapus atau mengubah log setelah debugging selesai.** Jika log perlu dibersihkan, dikurangi, dipindahkan, atau disunting, jelaskan alasannya dan tunggu izin eksplisit pengguna.
