---
name: panduan-log
description: Gunakan saat mengerjakan perubahan perilaku kode yang wajib dibuktikan dengan log debug, serta saat menambah, meninjau, atau mengelola log operasional dan diagnostik lintas bahasa.
---

# Panduan Log

## Tujuan

Mencatat kejadian operasional yang bernilai dan menyediakan bukti runtime bahwa setiap perubahan perilaku kode menghasilkan output yang dituju, tanpa membuat kode penuh boilerplate. Setiap perubahan perilaku kode wajib memiliki log debug verifikasi pada titik minimum yang relevan; ini bukan kewajiban log per fungsi. Kotlin/Java pada modul native tetap mengikuti kewajiban titik log khususnya. Error penting yang benar-benar menandakan operasi gagal wajib dicatat secara permanen pada semua bahasa.

## Level log: permanen dan sementara

Bedakan log berdasarkan tujuan dengan level logger yang berbeda. Jangan menambah properti, awalan pesan, atau variabel khusus hanya untuk menandai kategori.

| Level | Kategori | Kegunaan |
|---|---|---|
| `log.info` | Khusus instruksi pengguna | Hanya boleh ditambahkan jika pengguna secara eksplisit memerintahkan penambahan `log.info`. AI dilarang menambahkannya atas inisiatif sendiri, termasuk untuk proses yang dianggap penting. |
| `log.warn` | Permanen | Kondisi tidak normal, fallback, atau kegagalan yang berhasil ditangani tetapi perlu diketahui. |
| `log.error` | Permanen | Operasi benar-benar gagal dan perlu ditelusuri atau ditindaklanjuti. |
| `log.debug` | Sementara | Informasi tambahan untuk menyelidiki bug atau memeriksa perilaku tertentu. |
| `log.trace` | Sementara | Rincian alur, iterasi, dan nilai langkah demi langkah ketika investigasi membutuhkan detail tinggi. |

**Log permanen** tetap dipertahankan di source code setelah investigasi selesai karena berguna untuk pemantauan normal. Error penting yang menandakan operasi benar-benar gagal dan perlu ditelusuri atau ditindaklanjuti wajib dicatat dengan `log.error` atau logger setara, pada semua bahasa. Catat satu kali pada batas penanganan yang tepat; jangan mencatat error yang sama berulang di setiap lapisan. Kondisi normal, validasi yang memang diperkirakan, atau data kosong bukan otomatis error. Gunakan `warn` untuk fallback/kondisi tidak normal yang berhasil ditangani tetapi tetap perlu diketahui. Jangan menambahkan `log.info` atas inisiatif sendiri. Hanya tambahkan jika pengguna secara eksplisit memberi instruksi khusus untuk menambahkan level tersebut. Larangan ini tidak menghapus kewajiban `log.warn` dan `log.error` sesuai kondisi yang dijelaskan di atas.

**Log sementara** ditambahkan untuk menjawab pertanyaan investigasi tertentu. Setelah akar masalah ditemukan dan diperbaiki, tinjau apakah log `debug`/`trace` masih diperlukan. Usulkan penghapusannya bila tidak lagi berguna, tetapi jangan menghapus atau mengubah log yang sudah ada tanpa persetujuan eksplisit pengguna.

Level tidak menjamin log pasti terlihat di produksi atau tersimpan selamanya. Visibilitas, ambang level, tujuan keluaran, dan masa simpan ditentukan konfigurasi logger serta transport. Periksa konfigurasi proyek sebelum menyatakan log permanen akan terlihat di produksi.

## Kapan perlu menambah log TypeScript/JavaScript dan Dart/Flutter

Log operasional TypeScript/JavaScript dan Dart/Flutter tetap selektif. Namun, setiap perubahan yang memengaruhi perilaku kode wajib menambahkan log.debug (atau padanan logger proyek) secukupnya untuk membuktikan hasil yang diharapkan. Letakkan log pada batas alur yang relevan—misalnya input, transformasi penting, cabang keputusan, pemanggilan pemakai, dan hasil akhir—bukan pada setiap fungsi atau baris. Selain log verifikasi wajib tersebut, tambahkan log operasional bila ada kebutuhan pemantauan atau diagnosis yang jelas, misalnya:
- Apakah login, koneksi, penyimpanan, sinkronisasi, atau operasi penting berhasil?
- Mengapa permintaan jaringan atau penyimpanan gagal?
- Fallback apa yang dipakai ketika layanan atau modul tidak tersedia?
- Cabang mana yang dijalankan dan nilai aman apa yang menyebabkan hasil berbeda selama investigasi?
- Berapa jumlah hasil atau durasi operasi penting?

Jangan menambahkan log pada setiap fungsi, komponen, handler, atau aksi store secara mekanis. Perubahan yang hanya berupa format, komentar, atau penataan tanpa mengubah perilaku tidak memerlukan log verifikasi baru. Untuk perubahan perilaku, pilih hanya titik yang diperlukan untuk membuktikan alur dan output target; jangan membuat log berulang yang tidak menambah bukti.

## Pola penulisan TypeScript/JavaScript

Gunakan logger yang sudah tersedia pada proyek. Untuk React Native Expo yang menyediakan `shared_react_native/src/log/logger.ts`, gunakan ekspor `log` dari file tersebut; jangan membuat logger atau wrapper baru per file dan jangan menambahkan `console.*` untuk log diagnostik baru.

Gunakan variabel yang sudah ada. Ekspresi sederhana dan aman boleh langsung digunakan dalam objek log; jangan membuat variabel perantara hanya demi bentuk log. Contoh:

```ts
log.debug({ q, jumlahHasil: hasil.length });
log.warn({ jumlahPercobaan, waktuTunggu });
log.error({ pesanKesalahan: ambilPesanKesalahan(error) });

// Rincian investigasi sementara:
log.debug({ ssid, jumlahKandidat });
log.trace({ indeks, kandidat });
```

Jangan mengevaluasi fungsi, getter, atau operasi yang berpotensi memiliki efek samping hanya untuk logging. Bila hasil perhitungan akan dipakai kembali oleh logika utama, hitung sekali dan gunakan hasil yang sama. Untuk error tangkapan pada proyek yang menyediakan `ambilPesanKesalahan`, gunakan helper tersebut agar pesan error tercatat dan bukan objek `Error` mentah.

## Pola penulisan Dart/Flutter

Gunakan logger yang sudah tersedia pada proyek Dart/Flutter. Jangan membuat logger, wrapper, helper, variabel perantara, atau metadata khusus hanya untuk menambah log. Tambahkan catatan hanya pada kejadian operasional yang bernilai atau ketika bukti runtime diperlukan untuk investigasi. Untuk error penting, catat pesan dan konteks aman melalui logger proyek; jangan mencatat exception yang sama berulang pada setiap lapisan.

## Logging Kotlin/Java pada modul native

**Berbeda dari TypeScript/JavaScript, setiap fungsi Kotlin/Java baru atau yang diubah pada modul native wajib memiliki log pada setiap titik penting berikut:**

1. **Titik masuk fungsi:** catat fungsi yang mulai berjalan dan ringkasan argumen yang aman.
2. **Sebelum operasi native/I/O:** catat konteks tepat sebelum operasi yang dapat gagal, seperti akses sistem, pembacaan/penulisan berkas, panggilan SDK/library, atau permintaan jaringan.
3. **Sesudah operasi:** catat hasil operasi dan status yang diperlukan untuk mengetahui apakah proses berlanjut dengan benar.
4. **Setiap cabang hasil:** catat cabang sukses, gagal, tanpa data/null/kosong, fallback, atau kondisi keluar dini yang relevan.
5. **Setiap `catch`/exception:** catat pesan kesalahan dan konteks aman, termasuk exception yang sebelumnya ditelan diam-diam. Jangan membiarkan blok `catch` kosong tanpa pencatatan.

Pilih nilai yang relevan untuk tiap titik; jangan mencetak objek besar, payload utuh, atau rahasia. Gunakan `log.info` hanya jika pengguna secara eksplisit memerintahkannya. Selain itu, gunakan `warn` untuk fallback/kondisi tidak normal yang ditangani, `error` untuk operasi yang benar-benar gagal, dan `debug`/`trace` untuk rincian verifikasi atau investigasi. Log dasar pada titik-titik wajib Kotlin/Java bukan log sementara yang boleh dihilangkan hanya karena satu bug sudah selesai.

### Meneruskan log native ke TypeScript

Karena sesi pengembangan proyek dapat berjalan melalui tunnel Metro tanpa emulator/adb, log Kotlin yang harus terlihat pada terminal Metro wajib diteruskan ke TypeScript. Ikuti pola pada skill `expo-modules-native-integration`:
1. Kelas pembantu non-`Module` menerima callback pencatatan melalui constructor dan memanggilnya pada titik wajib di atas.
2. `Module()` mendaftarkan `Events("onLog")` dan meneruskan callback melalui `sendEvent`.
3. Wrapper TypeScript memasang satu listener `addListener('onLog', ...)` di level modul, bukan listener baru pada setiap pemanggilan fungsi, lalu meneruskan catatan ke logger bersama.

Kegagalan penerusan log tidak boleh menggagalkan fitur utama. Samarkan password, token, cookie, header otorisasi, URL bertanda tangan, serta isi payload penuh. Perubahan Kotlin dan pendaftaran `Events` memerlukan APK/development build baru; reload JavaScript saja tidak cukup.

## Keamanan dan kualitas

- Jangan mencatat password, token, cookie, API key, header otorisasi, URL bertanda tangan, atau data pribadi mentah.
- Jangan mencetak objek besar, daftar hasil penuh, payload lengkap, atau seluruh isi scope. Catat identitas aman, status, jumlah, ukuran, atau ringkasan yang diperlukan.
- Jangan mencatat error yang sama berulang di setiap lapisan. Pilih batas penanganan yang tepat dan jangan menelan exception hanya demi log.
- Bedakan kegagalan operasi dari keadaan normal seperti data kosong, permission belum diminta, atau modul opsional yang tidak tersedia pada platform yang memang tidak mendukungnya.
- Pertahankan log lama. Penghapusan, pemindahan, atau perubahan log lama memerlukan persetujuan eksplisit pengguna.

## Verifikasi perilaku pada setiap perubahan kode

Bagian ini berlaku setiap kali kode diubah sehingga perilaku runtime, hasil pemrosesan, tampilan, state, penyimpanan, komunikasi, atau efek sampingnya berubah. Ini adalah kewajiban global untuk membuktikan hasil perubahan, bukan permintaan debugging opsional.

1. Sebelum mengedit, tentukan hasil yang diharapkan dan bagaimana hasil itu dapat diamati.
2. Telusuri jalur kode yang benar-benar menentukan hasil, dari sumber input hingga pemakai atau efek samping akhir. Jangan menganggap pembacaan source code sebagai bukti eksekusi.
3. Tambahkan `log.debug` atau padanan logger proyek pada titik minimum yang dapat membuktikan input, transformasi/batas penting, keputusan atau cabang relevan, dan output yang benar-benar dihasilkan/dipakai. Jangan menambahkan log ke setiap fungsi atau setiap baris.
4. Jalankan tes atau alur runtime yang relevan dan aman, lalu periksa log aktual. Cocokkan nilai/status/urutan yang tercatat dengan hasil yang diharapkan; keberadaan log saja bukan bukti bahwa hasilnya benar.
5. Jika hasil tidak sesuai, gunakan log untuk mempersempit penyebab, perbaiki implementasi, dan perbarui titik log yang diperlukan agar perubahan dapat diuji. Ulangi siklus **log → uji → analisis → perbaiki → uji ulang** sampai hasil yang dituju terbukti.
6. Jangan berhenti hanya karena kode berhasil dikompilasi, lint lolos, atau fungsi tidak melempar error jika output yang dituju belum terbukti.
7. Jika lingkungan, izin, perangkat, atau layanan membuat alur runtime tidak dapat dijalankan atau log aktual tidak tersedia, laporkan bukti yang sudah ada dan bagian yang belum terbukti. Jangan mengklaim hasil benar atau pekerjaan tuntas berdasarkan dugaan.
8. Pertahankan log verifikasi sampai pengguna meminta penghapusan/perubahan atau menyetujui pembersihannya. Jangan mengubah atau menghapus log lama tanpa persetujuan eksplisit.

Perubahan yang hanya menyentuh format, komentar, atau penataan tanpa perubahan perilaku tidak memerlukan log verifikasi baru. Tes otomatis dan pemeriksaan statis tetap digunakan sebagai pelengkap; keduanya tidak menggantikan log runtime ketika yang harus dibuktikan adalah perilaku runtime.

## Penelusuran diagnostik menyeluruh dari sumber hingga pemakai

Gunakan bagian ini ketika pengguna meminta instrumentasi debugging menyeluruh, menjalankan command `/tambah_log`, atau secara eksplisit meminta perjalanan data dilacak dari sumber sampai pemakai. Bagian ini merupakan mode investigasi menyeluruh. Untuk perubahan kode biasa, terapkan bagian **Verifikasi perilaku pada setiap perubahan kode**; gunakan penelusuran menyeluruh ketika gejala atau alur data memerlukannya.

1. Mulai dari sumber data yang sebenarnya: parameter masuk, input pengguna, props, event, respons jaringan, database, cache, konfigurasi, state/store, atau hasil native. Catat nilai saat pertama kali diterima/dibuat.
2. Telusuri seluruh jalur data yang relevan, bukan hanya fungsi tempat gejala terlihat. Baca pemanggil dan penerima lintas file/lapisan sampai jalur pemrosesan dan pemakai akhir diketahui.
3. Instrumentasikan setiap batas perpindahan: nilai yang dikirim oleh pemanggil dan nilai yang benar-benar diterima penerima, termasuk parameter, argumen, return value, callback, event, state/store, antrean, operasi asinkron, dan batas TypeScript–native.
4. Instrumentasikan setiap transformasi atau mutasi: nilai sebelum dan sesudah pemetaan, filter, validasi, normalisasi, konversi, perhitungan, penggabungan, pemotongan, atau perubahan state. Catat hasil yang benar-benar dipakai tahap berikutnya.
5. Lanjutkan hingga semua pemakai yang relevan: kondisi/guard, perhitungan, rendering, penyimpanan, permintaan jaringan, navigasi, pemanggilan native, dan efek samping lain. Catat nilai tepat sebelum dipakai serta hasil operasi setelahnya jika tersedia.
6. Jika data bercabang ke beberapa jalur atau pemakai yang dapat memengaruhi gejala, instrumentasikan setiap jalur tersebut. Jangan berhenti pada pemakai pertama. Pengecualian harus berdasarkan bukti bahwa jalur tidak berkaitan dengan target, bukan asumsi.
7. Telusuri alur balik dari hasil operasi: hasil yang dikembalikan/dipancarkan, penerima hasil, transformasi berikutnya, hingga pemakai akhir yang menentukan hasil terlihat.
8. Buat peta ringkas `sumber → batas/perantara → transformasi → cabang → pemakai → hasil`. Cocokkan setiap simpul dan perpindahan yang relevan dengan titik log. Pembacaan source code menentukan lokasi instrumentasi, bukan bukti bahwa jalur benar-benar dijalankan saat runtime.
9. Inventarisasikan seluruh variabel yang berada dalam alur target sesuai kebutuhan command atau instruksi investigasi. Pastikan setiap variabel relevan dapat ditelusuri saat pertama tersedia, ketika berubah, saat memengaruhi keputusan/pemakaian, dan pada batas keluar yang diperlukan. Jangan mencatat variabel di luar alur hanya demi memenuhi checklist.
10. Gunakan penanda korelasi yang sudah tersedia untuk menghubungkan catatan dari satu eksekusi atau item data. Buat penanda diagnostik baru hanya jika benar-benar diperlukan dan tidak mengubah perilaku bisnis.
11. Untuk koleksi atau payload besar, catat representasi aman yang cukup untuk membuktikan aliran data—misalnya jumlah, ukuran, status kosong/null, identitas aman, serta elemen/properti yang benar-benar dipakai. Jangan mencetak seluruh payload atau data sensitif.
12. Setelah perbaikan mengubah jalur data, perbarui peta alur dan pindahkan/tambahkan log verifikasi agar jalur baru juga dapat ditelusuri dari sumber sampai pemakai akhir.

### Prioritas aturan ketika command debugging dipakai

Jika instrumentasi dilakukan melalui command `/tambah_log`, ikuti seluruh ketentuan command tersebut yang lebih ketat, termasuk:
- Semua log diagnostik baru hanya menggunakan `log.debug(...)`; jangan menggantinya dengan level atau API logger lain.
- Semua variabel dalam inventaris command wajib tercatat dengan representasi aman.
- Tahap pertama hanya menambahkan log, tanpa mengubah logika bisnis.
- Setelah bukti runtime diterima, perbaikan yang terbukti harus disertai log verifikasi dan siklus diulang sampai target tercapai.
- Jangan menghapus atau mengubah log lama tanpa persetujuan eksplisit.

Skill ini menjelaskan prinsip logging umum. Ketika command menetapkan prosedur investigasi yang lebih spesifik dan ketat, prosedur command tersebut menjadi acuan operasional untuk tugas itu.

## Langkah

1. Tentukan apakah pekerjaan membutuhkan log operasional permanen, log investigasi sementara, atau keduanya.
2. Untuk TypeScript/JavaScript dan Dart/Flutter, tambahkan log hanya pada kejadian yang memang perlu dipantau atau diselidiki.
3. Untuk setiap fungsi Kotlin/Java baru atau yang diubah pada modul native, pasang log pada seluruh titik wajib di bagian Logging Kotlin/Java.
4. Periksa logger, konfigurasi level, transport, dan pola pencatatan proyek yang sudah ada.
5. Gunakan level yang sesuai tujuan log; hindari log berulang yang tidak memberi informasi baru di luar titik wajib native.
6. Pilih data minimal, izinkan ekspresi sederhana yang aman di log TypeScript/JavaScript, dan samarkan informasi sensitif.
7. Pastikan error ditangani sesuai kontrak. Jangan menelan error atau mencatat error yang sama berulang kali pada setiap lapisan.
8. Setelah investigasi, tinjau log sementara yang ditambahkan dan laporkan mana yang sudah tidak diperlukan. Minta persetujuan sebelum menghapus atau mengubah log.

## Pemicu penggunaan

- Pengguna meminta menambah, meninjau, mengubah, atau membersihkan log.
- Investigasi bug memerlukan bukti runtime seperti nilai, urutan alur, cabang, atau durasi.
- Perlu menentukan level log untuk kejadian operasional yang harus dipantau.
- Kode Dart/Flutter atau TypeScript/JavaScript membutuhkan log operasional atau bukti runtime untuk investigasi.
- Kode Kotlin/Java pada modul native dibuat atau diubah sehingga wajib menerapkan pencatatan pada setiap titik penting.

Pekerjaan yang hanya mengubah format, komentar, atau penataan tanpa mengubah perilaku tidak otomatis memicu log verifikasi baru. Setiap perubahan perilaku kode tetap wajib memiliki log debug verifikasi.

## Yang tidak dilakukan

- Jangan menambah log pada setiap fungsi TypeScript/JavaScript atau Dart/Flutter secara mekanis; untuk perubahan perilaku, pilih titik minimum yang membuktikan hasil.
- Jangan membuat variabel, helper, wrapper, metadata, atau namespace khusus hanya untuk memenuhi bentuk log.
- Jangan menambahkan `log.info` tanpa instruksi khusus dari pengguna. Untuk rincian verifikasi atau investigasi, gunakan `debug` atau `trace`.
- Jangan menggunakan `error` untuk kondisi yang sebenarnya normal atau fallback yang berhasil ditangani; gunakan `warn` bila perlu diketahui.
- Jangan mencetak rahasia, payload lengkap, objek besar, atau seluruh isi scope.
- Jangan menghapus atau mengubah log lama tanpa persetujuan eksplisit pengguna.
- Jangan melewatkan titik logging wajib pada fungsi Kotlin/Java baru atau yang diubah pada modul native.

## Aturan wajib

1. Setiap perubahan perilaku kode wajib memiliki log.debug (atau padanan logger proyek) secukupnya untuk membuktikan alur dan output yang diharapkan; logging operasional tambahan pada TypeScript/JavaScript dan Dart/Flutter tetap selektif.
2. Gunakan `log.debug` untuk bukti verifikasi sementara; `log.info` hanya boleh ditambahkan atas instruksi khusus pengguna; gunakan `warn`/`error` untuk log operasional sesuai kondisi dan `trace` untuk rincian investigasi yang lebih dalam.
3. Visibilitas produksi dan retensi log ditentukan konfigurasi logger serta transport, bukan nama level saja.
4. Gunakan logger proyek yang sudah tersedia dan lindungi data sensitif.
5. Jangan membuat variabel perantara untuk ekspresi sederhana yang aman hanya demi logging.
6. Setiap fungsi Kotlin/Java baru atau yang diubah pada modul native wajib mencatat titik masuk, sebelum/sesudah operasi native atau I/O, setiap cabang hasil penting, serta setiap `catch`/exception; teruskan ke TypeScript bila perlu terlihat di terminal Metro.
7. Audit hanya titik log yang benar-benar ditambah, diubah, atau dihapus. Pekerjaan tanpa perubahan logging tidak memerlukan audit bentuk log.
8. Jangan mengubah atau menghapus log lama tanpa persetujuan eksplisit pengguna.
9. Error penting yang menandakan operasi benar-benar gagal dan perlu ditindaklanjuti wajib dicatat secara permanen pada semua bahasa; catat sekali pada batas penanganan yang tepat.
