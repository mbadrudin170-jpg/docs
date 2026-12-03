---
description: Tambah instrumentasi log secara menyeluruh untuk debugging
agent: code
---

# Tambah Log untuk Debugging Intensif

## Tujuan

Saat pengguna memanggil command ini, lakukan instrumentasi log secara menyeluruh pada alur yang berpotensi menyebabkan bug atau perilaku aplikasi yang tidak diinginkan. Tujuannya adalah menemukan titik masalah berdasarkan bukti runtime, bukan menebak penyebab dari source code saja.

**Utamakan kelengkapan bukti debugging.** Tidak masalah jika log menjadi banyak selama masih relevan dengan alur yang sedang diselidiki. Jangan menghapus log yang sudah ada atau log yang baru ditambahkan sampai pengguna secara eksplisit memerintahkan penghapusan.

Command ini bersifat global untuk semua repository, framework, bahasa, platform, dan kategori aplikasi. Identifikasi teknologi serta arsitektur proyek terlebih dahulu; jangan mengasumsikan proyek selalu menggunakan Flutter atau React Native Expo.

## 1. Pemeriksaan wajib sebelum mengubah kode

1. Pastikan root workspace dan repository aktif. Jika repository tidak memiliki branch `master`, gunakan branch `main`.
2. Ikuti instruksi awal repository: baca `.agents.md` jika tersedia, `README.md`, `AGENTS.md`, `MEMORI.md`, dan seluruh aturan yang berlaku.
3. Periksa folder `referensi_github/` sesuai aturan repository. Inventarisasi dan telusuri referensi yang relevan dengan fitur atau teknologi yang sedang di-debug. Jangan mengubah repository referensi.
4. Baca command ini, skill yang relevan, serta seluruh file skill yang dirujuk oleh indeks.
5. Pilih dan baca skill observabilitas/logging yang tersedia, terutama `observabilitas-aplikasi`. Jika skill tersebut tidak tersedia di repository, cari skill setara melalui indeks dan daftar skill. Ikuti fallback pembacaan langsung `SKILL.md` jika loader skill gagal.
6. Identifikasi logger, package, konfigurasi level, format log, dan pola logging yang sudah dipakai. Gunakan sistem yang ada; jangan membuat logger, wrapper, package, atau backend duplikat tanpa alasan yang terbukti.
7. Baca implementasi dari pemicu awal sampai hasil akhir: pemanggil, fungsi yang dipanggil, state, service, repository, API, database, callback, native module, dan konfigurasi terkait sesuai alur.
8. Sebelum mengedit, baca seluruh file yang akan diubah. Jangan mengubah perilaku bisnis hanya untuk mempermudah logging.

Jika konteks bug sudah dijelaskan pengguna, langsung gunakan konteks itu. Jangan meminta pengguna mengulang informasi yang sudah tersedia. Jika penyebab belum diketahui, telusuri jalur paling mungkin dari gejala dan instrumentasikan semua titik relevan yang dapat membuktikan atau menggugurkan dugaan.

## 2. Cakupan instrumentasi

Tambahkan log pada semua titik yang secara masuk akal dapat menyebabkan gejala dalam ruang lingkup debugging. Telusuri alur dari UI/pemicu hingga sumber hasilnya, bukan hanya pada baris yang menampilkan error.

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
- Catat parameter saat fungsi masuk.
- Catat keputusan kondisi dan cabang yang dipilih.
- Catat semua jalur `return`, termasuk return dini, beserta alasan dan ringkasan nilainya.
- Catat hasil setiap pemanggilan, bukan hanya satu status umum untuk fungsi yang dipanggil berulang.
- Catat exception pada batas penanganan yang tepat; jangan menelan atau mencatat error yang sama berulang-ulang di semua lapisan.

### B. Parameter, variabel, dan perubahan nilai

Gunakan level TRACE/DEBUG untuk merekam nilai diagnostik pada setiap langkah yang relevan:

- Semua parameter fungsi dan callback.
- Variabel lokal, hasil perhitungan, parsing, transformasi, pemetaan, query, dan validasi.
- Nilai sebelum dan sesudah perubahan state atau variabel mutable.
- Nilai yang menentukan percabangan dan hasil kondisi.
- Nilai sebelum dan sesudah operasi asynchronous/`await`.
- Data yang diterima dari event, stream, API, database, service, atau native module.
- Nilai yang dikirim ke fungsi berikutnya dan hasil yang diterima kembali.
- Nilai return serta ringkasan hasil akhir.

Jangan hanya mencatat hasil akhir apabila nilai antara dapat membantu menemukan titik perubahan yang salah. Jangan mengevaluasi ekspresi dua kali hanya untuk membuat log; simpan hasil perhitungan ke variabel lalu gunakan nilai yang sama untuk log dan proses.

Untuk objek atau collection, catat isi yang relevan secara terstruktur. Jika data terlalu besar, catat jumlah item, ukuran, contoh/bagian yang dicatat, dan tandai `truncated: true`. Jangan mengklaim data lengkap jika hanya sebagian yang dicatat.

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
- Periksa log yang sudah ada. Jika ada log yang membocorkan secret, pertahankan peristiwa log-nya tetapi ubah nilainya menjadi aman/redacted. Jangan membiarkan kebocoran hanya karena log tersebut sudah ada.
- Jangan memasukkan secret atau data pribadi mentah ke laporan, commit, issue, atau memori.

Jangan menghapus log lama hanya karena jumlahnya banyak. Pengurangan, pemindahan, atau penghapusan log hanya dilakukan jika pengguna secara eksplisit memintanya.

## 5. Aturan implementasi

1. Pertahankan log yang sudah ada dan tambahkan log pada titik yang belum terpantau.
2. Jangan menghapus log yang sudah ada atau log baru sampai pengguna secara eksplisit memerintahkan penghapusan.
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
- Variabel penting tercatat atau memiliki status eksplisit seperti `null`, `unavailable`, `redacted`, atau `truncated`.
- Error dan stack trace tetap dapat ditelusuri.
- Tidak ada secret mentah di log.
- Logging tidak mengubah perilaku fungsi.
- Log yang sudah ada tidak terhapus.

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

**Jangan menghapus log setelah debugging selesai.** Tunggu instruksi eksplisit pengguna untuk membersihkan atau mengurangi log.
