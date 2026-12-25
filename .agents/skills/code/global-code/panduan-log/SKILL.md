---
name: panduan-log
description: >-
  Gunakan skill ini setiap kali perubahan kode memengaruhi perilaku runtime, aliran data, state, tampilan, penyimpanan, komunikasi, atau efek samping, dan saat pengguna meminta menambah, meninjau, mengubah, atau membersihkan log.
  Skill ini mewajibkan pemetaan alur dari sumber sampai seluruh pemakai relevan, termasuk batas helper/service, parameter, props/callback/event, transformasi, cabang, operasi asinkron, state/store, I/O, rendering, serta integrasi native.
  Skill ini menetapkan pencatatan log debug pada setiap perpindahan data dan perubahan nilai penting, dengan mengutamakan variabel atau objek/array secara utuh alih-alih hanya properti, jumlah, atau panjangnya.
  Berlaku lintas TypeScript/JavaScript, Dart/Flutter, Kotlin/Java, dan bahasa lain dengan logger proyek; rahasia wajib disamarkan dan data sangat besar dapat dicatat bertahap tanpa menghilangkan isinya.
  Perubahan format, komentar, atau penataan tanpa perubahan perilaku dikecualikan.
---

# Panduan Log

## Tujuan

Mencatat kejadian operasional dan membuktikan bahwa setiap perubahan perilaku menghasilkan output yang dituju. Untuk setiap perubahan perilaku, telusuri jalur terdampak dari sumber data sampai seluruh pemakai relevan dan pasang log debug pada setiap perpindahan data, transformasi, keputusan, operasi asinkron, serta hasil yang menentukan keluaran. Jangan menganggap satu log awal dan satu log sukses cukup untuk alur bertahap: setiap titik bermakna harus dapat ditelusuri agar perubahan nilai, data yang hilang, cabang yang dipilih, dan hasil akhir dapat diketahui. Kewajiban ini bukan log per fungsi/baris yang tidak berkaitan; cakupannya adalah seluruh simpul dan perpindahan penting pada jalur yang sedang diubah. Kotlin/Java pada modul native tetap mengikuti titik log khususnya. Error penting yang benar-benar menandakan operasi gagal wajib dicatat permanen pada semua bahasa.

## Level log: permanen dan sementara

Bedakan log berdasarkan tujuan dengan level logger yang berbeda. Jangan menambah properti, awalan pesan, atau variabel khusus hanya untuk menandai kategori.

| Level       | Kategori                  | Kegunaan                                                                                                                                                                                    |
| ----------- | ------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `log.info`  | Khusus instruksi pengguna | Hanya boleh ditambahkan jika pengguna secara eksplisit memerintahkan penambahan `log.info`. AI dilarang menambahkannya atas inisiatif sendiri, termasuk untuk proses yang dianggap penting. |
| `log.warn`  | Permanen                  | Kondisi tidak normal, fallback, atau kegagalan yang berhasil ditangani tetapi perlu diketahui.                                                                                              |
| `log.error` | Permanen                  | Operasi benar-benar gagal dan perlu ditelusuri atau ditindaklanjuti.                                                                                                                        |
| `log.debug` | Sementara                 | Informasi tambahan untuk menyelidiki bug atau memeriksa perilaku tertentu.                                                                                                                  |
| `log.trace` | Sementara                 | Rincian alur, iterasi, dan nilai langkah demi langkah ketika investigasi membutuhkan detail tinggi.                                                                                         |

**Log permanen** tetap dipertahankan di source code setelah investigasi selesai karena berguna untuk pemantauan normal. Error penting yang menandakan operasi benar-benar gagal dan perlu ditelusuri atau ditindaklanjuti wajib dicatat dengan `log.error` atau logger setara, pada semua bahasa. Catat satu kali pada batas penanganan yang tepat; jangan mencatat error yang sama berulang di setiap lapisan. Kondisi normal, validasi yang memang diperkirakan, atau data kosong bukan otomatis error. Gunakan `warn` untuk fallback/kondisi tidak normal yang berhasil ditangani tetapi tetap perlu diketahui. Jangan menambahkan `log.info` atas inisiatif sendiri. Hanya tambahkan jika pengguna secara eksplisit memberi instruksi khusus untuk menambahkan level tersebut. Larangan ini tidak menghapus kewajiban `log.warn` dan `log.error` sesuai kondisi yang dijelaskan di atas.

**Log sementara** ditambahkan untuk menjawab pertanyaan investigasi tertentu. Setelah akar masalah ditemukan dan diperbaiki, tinjau apakah log `debug`/`trace` masih diperlukan. Usulkan penghapusannya bila tidak lagi berguna, tetapi jangan menghapus atau mengubah log yang sudah ada tanpa persetujuan eksplisit pengguna.

Level tidak menjamin log pasti terlihat di produksi atau tersimpan selamanya. Visibilitas, ambang level, tujuan keluaran, dan masa simpan ditentukan konfigurasi logger serta transport. Periksa konfigurasi proyek sebelum menyatakan log permanen akan terlihat di produksi.

## Kapan perlu menambah log TypeScript/JavaScript dan Dart/Flutter

Log operasional TypeScript/JavaScript dan Dart/Flutter tetap selektif, tetapi **log verifikasi perubahan perilaku wajib lengkap pada seluruh jalur yang terdampak**. Jangan menafsirkan "tidak setiap fungsi/baris" sebagai izin untuk menyisakan satu log awal dan satu log sukses. Jumlah log mengikuti jumlah batas data dan keputusan bermakna yang harus dibuktikan, bukan target jumlah log yang sedikit.

Untuk setiap jalur yang dapat memengaruhi hasil, pasang `log.debug` (atau padanan logger proyek) pada titik berikut sesuai struktur aktual:

- **Sumber:** nilai atau ringkasan aman saat pertama kali diterima/dibuat, seperti input pengguna, parameter, props, event, respons, data database, konfigurasi, atau state awal.
- **Sebelum perpindahan:** nilai yang benar-benar dikirim pemanggil saat data melewati helper, service, repository, callback, event, antrean, store, operasi asinkron, atau batas bahasa/framework.
- **Sesudah diterima:** nilai yang benar-benar diterima di sisi penerima ketika ada batas antarlapisan atau risiko nilai berubah, hilang, tertukar, atau tidak diteruskan.
- **Transformasi/mutasi:** nilai sebelum dan sesudah pemetaan, filter, validasi, normalisasi, konversi, perhitungan, penggabungan, pemotongan, atau perubahan state yang memengaruhi hasil.
- **Keputusan:** nilai kondisi yang aman, cabang yang dipilih, alasan fallback, serta jalur keluar dini yang dapat mengubah hasil.
- **Operasi asinkron/I/O:** konteks sebelum operasi dan status/hasil sesudah operasi selesai, gagal, dibatalkan, atau menghasilkan data kosong.
- **Pemakai:** nilai yang benar-benar diterima komponen, fungsi, penyimpanan, permintaan jaringan, navigasi, atau efek samping akhir, beserta hasil yang dapat diamati.

Untuk pemanggilan lintas lapisan yang memengaruhi hasil, catat kedua sisi batasnya agar dapat diketahui apakah nilai berubah atau tidak sampai. Fungsi sederhana yang tidak membentuk tahap data tersendiri tidak memerlukan log tambahan yang mengulang informasi identik. Selain log verifikasi tersebut, tambahkan log operasional bila ada kebutuhan pemantauan atau diagnosis yang jelas, misalnya keberhasilan login/koneksi/penyimpanan/sinkronisasi, penyebab permintaan gagal, fallback layanan, cabang yang dipilih, jumlah hasil, atau durasi operasi penting.

Perubahan yang hanya berupa format, komentar, atau penataan tanpa mengubah perilaku tidak memerlukan log verifikasi baru. Jangan mencatat fungsi, komponen, handler, atau aksi store yang tidak berada pada jalur terdampak hanya demi memenuhi hitungan; sebaliknya, jangan melewatkan batas atau transformasi penting pada jalur terdampak untuk menghemat jumlah log.

## Pola penulisan TypeScript/JavaScript

Gunakan logger yang sudah tersedia pada proyek. Untuk React Native Expo yang menyediakan `shared_react_native/src/log/logger.ts`, gunakan ekspor `log` dari file tersebut; jangan membuat logger atau wrapper baru per file dan jangan menambahkan `console.*` untuk log diagnostik baru.

Gunakan variabel yang sudah ada. Ekspresi sederhana dan aman boleh langsung digunakan dalam objek log; jangan membuat variabel perantara hanya demi bentuk log. Contoh:

```ts
// Catat variabel objek/array secara utuh agar semua field dan item terlihat.
log.debug({ apk });
log.debug({ daftarApk });
log.debug({ hasilPencarian });

// Variabel scalar dan hasil turunan tetap dicatat dengan nama variabel aslinya.
log.debug({ q, hasil });
log.warn({ jumlahPercobaan, waktuTunggu });
log.error({ pesanKesalahan: ambilPesanKesalahan(error) });

// Rincian investigasi sementara:
log.debug({ ssid, kandidat });
log.trace({ indeks, kandidat });
```

Jangan mengevaluasi fungsi, getter, atau operasi yang berpotensi memiliki efek samping hanya untuk logging. Bila hasil perhitungan akan dipakai kembali oleh logika utama, hitung sekali dan gunakan hasil yang sama. Untuk error tangkapan pada proyek yang menyediakan `ambilPesanKesalahan`, gunakan helper tersebut agar pesan error tercatat dan bukan objek `Error` mentah.
Untuk variabel bertipe objek, array, atau koleksi, utamakan object shorthand yang mencatat variabel utuh, misalnya `log.debug({ apk })` atau `log.debug({ daftarApk })`. Jangan menggantinya dengan pemilihan properti seperti `log.debug({ namaApk: apk.nama })`, hanya panjang seperti `log.debug({ jumlahApk: apk.length })`, atau beberapa field pilihan saja. `nama`, `id`, `length`, jumlah, tipe, dan status kosong boleh dicatat sebagai informasi tambahan, tetapi tidak boleh menjadi pengganti isi variabel utuh.

Jika objek atau array terlalu besar sehingga logger/runtime berisiko memotong output, catat seluruh data secara bertahap dalam beberapa bagian yang saling melengkapi. Setiap bagian harus mempertahankan semua item dan field nonrahasia; jangan membuang bagian data dan jangan mengandalkan jumlah/panjang saja. Jika logger tidak menampilkan objek bersarang secara utuh, periksa kemampuan serialisasinya dan gunakan representasi aman yang mempertahankan seluruh struktur, bukan memilih properti secara sembarang.

## Pola penulisan Dart/Flutter

Gunakan logger yang sudah tersedia pada proyek Dart/Flutter. Jangan membuat logger, wrapper, helper, variabel perantara, atau metadata khusus hanya untuk menambah log. Log operasional tambahan tetap selektif, tetapi setiap perubahan perilaku wajib mengikuti peta alur pada bagian verifikasi: catat sumber, batas perpindahan, penerimaan, transformasi, keputusan, operasi asinkron, pemakai, dan hasil akhir yang relevan. Untuk error penting, catat pesan dan konteks aman melalui logger proyek; jangan mencatat exception yang sama berulang pada setiap lapisan.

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

- Jangan mencatat password, token, cookie, API key, header otorisasi, URL bertanda tangan, atau data pribadi sensitif secara mentah. Pada objek campuran, samarkan hanya field rahasia dan pertahankan semua field nonrahasia agar struktur serta konteks tetap terlihat.
- Untuk objek, array, dan koleksi yang aman, catat variabel secara utuh; jangan menggantinya dengan properti pilihan, jumlah, atau `.length` saja. Jika output terlalu besar, pecah menjadi beberapa bagian tanpa menghilangkan item atau field nonrahasia. Jangan mencetak seluruh isi scope yang tidak berkaitan dengan alur target.
- Jangan mencatat error yang sama berulang di setiap lapisan. Pilih batas penanganan yang tepat dan jangan menelan exception hanya demi log.
- Bedakan kegagalan operasi dari keadaan normal seperti data kosong, permission belum diminta, atau modul opsional yang tidak tersedia pada platform yang memang tidak mendukungnya.
- Pertahankan log lama. Penghapusan, pemindahan, atau perubahan log lama memerlukan persetujuan eksplisit pengguna.

## Verifikasi perilaku pada setiap perubahan kode

Bagian ini berlaku pada **setiap perubahan yang memengaruhi perilaku runtime**, termasuk hasil pemrosesan, tampilan, state, penyimpanan, komunikasi, navigasi, lifecycle, maupun efek samping. Penelusuran log adalah kewajiban saat mengedit kode, bukan mode opsional yang hanya dijalankan ketika pengguna meminta debugging atau memakai command khusus.

1. Sebelum mengedit, tetapkan hasil yang diharapkan, skenario yang harus menghasilkannya, dan bukti runtime yang dapat diamati.
2. Petakan seluruh alur terdampak dari sumber hingga semua pemakai yang dapat memengaruhi hasil. Baca pemanggil dan penerima lintas file/lapisan; jangan berhenti pada fungsi yang kebetulan sedang diedit.
3. Buat cakupan log untuk **setiap simpul dan perpindahan data yang bermakna** pada peta tersebut. Catat sumber awal; nilai yang dikirim sebelum batas pemanggilan; nilai yang diterima pada sisi penerima; nilai sebelum dan sesudah transformasi/mutasi; kondisi serta cabang yang dipilih; hasil operasi asinkron/I/O; nilai yang disimpan atau dipancarkan; nilai yang diterima pemakai; dan hasil akhir yang benar-benar digunakan. Gunakan `log.debug` atau padanan logger proyek sebagai level default bukti verifikasi.
4. Untuk data yang melewati beberapa helper, service, repository, callback, event, state/store, antrean, atau batas native, catat setiap tahap yang mengubah, memvalidasi, memilih, meneruskan, atau memakai data. Pada batas lintas lapisan yang penting, catat sisi pengirim dan penerima; jangan menganggap log pemanggil membuktikan data sudah diterima atau log penerima membuktikan nilai yang dikirim.
5. Telusuri setiap cabang yang dapat mengubah hasil, termasuk guard, validasi gagal, data kosong/null, fallback, retry, cancellation, early return, dan exception. Catat kondisi aman serta cabang yang benar-benar terjadi. Tambahkan atau jalankan skenario uji untuk cabang penting; cabang yang belum dijalankan tetap dinyatakan belum terbukti.
6. Setelah perubahan, jalankan tes atau alur runtime yang relevan dan aman, lalu baca log aktual. Cocokkan nilai, urutan, jumlah, status, dan jalur yang tercatat dengan hasil yang diharapkan. Keberadaan log saja bukan bukti bahwa hasil benar.
7. Bila log tidak menunjukkan sebuah tahap, nilai berbeda dari yang diharapkan, atau jalur berhenti sebelum pemakai akhir, tambahkan log pada batas yang belum teramati, perbaiki kode bila penyebab sudah terbukti, lalu jalankan ulang. Ulangi siklus **log → uji → baca log → analisis → perbaiki → uji ulang** sampai setiap tahap relevan dapat ditelusuri dan hasil yang dituju terbukti.
8. Jangan berhenti hanya karena kode berhasil dikompilasi, lint lolos, fungsi tidak melempar error, atau satu log sukses muncul jika perpindahan data, cabang, atau pemakai penting masih belum dapat dibuktikan.
9. Jika lingkungan, izin, perangkat, atau layanan membuat alur runtime tidak dapat dijalankan atau log aktual tidak tersedia, laporkan bukti yang sudah ada, tahap/cabang yang belum teramati, serta status hasil yang belum terbukti. Jangan mengklaim hasil benar atau pekerjaan tuntas berdasarkan dugaan.
10. Pertahankan log verifikasi yang diperlukan sampai pengguna meminta penghapusan/perubahan atau menyetujui pembersihannya. Jangan mengubah atau menghapus log lama tanpa persetujuan eksplisit.

Perubahan yang hanya menyentuh format, komentar, atau penataan tanpa perubahan perilaku tidak memerlukan log verifikasi baru. Tes otomatis dan pemeriksaan statis tetap menjadi pelengkap; keduanya tidak menggantikan bukti runtime ketika yang harus dibuktikan adalah perilaku runtime.

## Penelusuran diagnostik menyeluruh dari sumber hingga pemakai

Bagian ini **wajib diterapkan pada setiap perubahan perilaku kode**, bukan hanya ketika pengguna meminta debugging menyeluruh atau menjalankan command `/tambah_log`. Telusuri seluruh jalur terdampak dari sumber sampai semua pemakai yang dapat memengaruhi hasil. "Tidak setiap fungsi/baris" berarti jangan mencatat kode yang tidak berhubungan atau pengulangan yang tidak menambah bukti; itu bukan izin untuk melewatkan tahap data yang relevan. Jika pengguna meminta investigasi menyeluruh atau menjalankan command `/tambah_log`, terapkan juga ketentuan tambahan command tersebut yang lebih ketat.

1. Mulai dari sumber data yang sebenarnya: parameter masuk, input pengguna, props, event, respons jaringan, database, cache, konfigurasi, state/store, atau hasil native. Catat nilai saat pertama kali diterima/dibuat.
2. Telusuri seluruh jalur data yang relevan, bukan hanya fungsi tempat gejala terlihat. Baca pemanggil dan penerima lintas file/lapisan sampai jalur pemrosesan dan pemakai akhir diketahui.
3. Instrumentasikan setiap batas perpindahan bermakna dengan `log.debug`: catat nilai yang dikirim pemanggil tepat sebelum panggilan dan nilai yang benar-benar diterima penerima sesudah masuk, termasuk parameter, argumen, return value, callback, event, state/store, antrean, operasi asinkron, serta batas TypeScript–native. Jika pembungkus atau adapter menjadi perantara, catat nilai sebelum dan sesudah perantara itu ketika dapat mengubah atau menggugurkan data.
4. Instrumentasikan setiap transformasi atau mutasi: catat nilai masukan sebelum pemetaan, filter, validasi, normalisasi, konversi, perhitungan, penggabungan, pemotongan, atau perubahan state, lalu catat hasil sesudahnya dan nilai yang benar-benar diteruskan ke tahap berikutnya. Jangan hanya mencatat jumlah hasil akhir bila nilai/properti yang menentukan perilaku ikut berubah.
5. Lanjutkan hingga setiap pemakai relevan: kondisi/guard, perhitungan, selector, rendering, penyimpanan, permintaan jaringan, navigasi, pemanggilan native, notifikasi, dan efek samping lain. Catat nilai yang benar-benar diterima tepat sebelum dipakai serta hasil setelah operasi/pemakaian jika dapat diamati; jangan berhenti pada pemanggil pertama atau keberhasilan helper di tengah alur.
6. Jika data bercabang ke beberapa jalur atau pemakai yang dapat memengaruhi hasil, instrumentasikan setiap cabang dan pemakai tersebut, termasuk jalur gagal, kosong, fallback, retry, dan keluar dini. Jangan hanya menambahkan log pada cabang sukses. Pengecualian harus berdasarkan bukti bahwa jalur tidak berkaitan dengan target, bukan asumsi.
7. Telusuri alur balik dari hasil operasi: hasil yang dikembalikan/dipancarkan, penerima hasil, transformasi berikutnya, hingga pemakai akhir yang menentukan hasil terlihat.
8. Buat peta ringkas `sumber → pengirim → penerima → transformasi → cabang → pemakai → hasil`. Cocokkan setiap simpul dan setiap perpindahan penting dengan titik log yang benar-benar ditambahkan. Periksa peta untuk menemukan tahap tanpa bukti; pembacaan source code menentukan lokasi instrumentasi, bukan bukti bahwa jalur benar-benar dijalankan saat runtime.
9. Inventarisasikan variabel yang benar-benar memengaruhi alur target. Catat nilai aman saat pertama tersedia, setiap kali nilainya berubah/ditransformasi, saat dipakai memilih cabang, saat diteruskan ke tahap lain, dan ketika menentukan hasil akhir. Jangan mencatat variabel di luar alur, tetapi jangan melewatkan variabel penentu yang membuat penyebab perubahan tidak dapat ditelusuri.
10. Gunakan penanda korelasi yang sudah tersedia untuk menghubungkan catatan dari satu eksekusi atau item data. Buat penanda diagnostik baru hanya jika benar-benar diperlukan dan tidak mengubah perilaku bisnis.
11. Untuk objek, array, koleksi, dan payload yang menjadi bagian alur target, catat variabel aslinya secara utuh dengan object shorthand atau mekanisme logger yang setara. Jangan hanya mencatat jumlah/panjang, status kosong, tipe, atau beberapa properti pilihan. Jika data terlalu besar untuk satu keluaran log, bagi menjadi beberapa bagian yang mencakup seluruh item dan seluruh field nonrahasia; pastikan tidak ada bagian yang terpotong atau terlewat. Samarkan hanya nilai rahasia atau data pribadi sensitif, bukan seluruh objeknya.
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

1. Tentukan perilaku yang berubah, hasil yang diharapkan, dan skenario yang harus membuktikannya.
2. Petakan alur terdampak dari sumber sampai seluruh pemakai; inventarisasikan batas antarlapisan, transformasi, cabang, operasi asinkron, dan efek samping sebelum mengedit.
3. Periksa logger, konfigurasi level, transport, dan pola pencatatan proyek yang sudah ada.
4. Tambahkan `log.debug` pada setiap perpindahan data, transformasi, keputusan, operasi, dan pemakaian penting dalam peta alur; pastikan sisi pengirim dan penerima dapat dibandingkan pada batas yang berisiko.
5. Untuk setiap fungsi Kotlin/Java baru atau yang diubah pada modul native, pasang log pada seluruh titik wajib di bagian Logging Kotlin/Java dan teruskan ke TypeScript bila diperlukan.
6. Pilih ringkasan data yang cukup untuk melacak nilai dan alasan cabang, tetapi tetap aman; gunakan ekspresi sederhana yang sudah ada dan samarkan informasi sensitif.
7. Jalankan tes atau alur runtime yang relevan, baca log aktual, dan cocokkan dengan peta alur serta hasil yang diharapkan. Tambahkan log pada tahap yang belum teramati dan ulangi siklus sampai hasil terbukti atau keterbatasannya tercatat.
8. Pastikan error ditangani sesuai kontrak. Jangan menelan error atau mencatat error yang sama berulang kali pada setiap lapisan.
9. Pertahankan log verifikasi selama masih diperlukan. Tinjau log sementara dan ajukan penghapusan hanya setelah pengguna menyetujui; jangan mengubah atau menghapus log lama tanpa persetujuan.

## Pemicu penggunaan

- Pengguna meminta menambah, meninjau, mengubah, atau membersihkan log.
- Investigasi bug memerlukan bukti runtime seperti nilai, urutan alur, cabang, atau durasi.
- Perlu menentukan level log untuk kejadian operasional yang harus dipantau.
- Kode Dart/Flutter atau TypeScript/JavaScript membutuhkan log operasional atau bukti runtime untuk investigasi.
- Kode Kotlin/Java pada modul native dibuat atau diubah sehingga wajib menerapkan pencatatan pada setiap titik penting.

Pekerjaan yang hanya mengubah format, komentar, atau penataan tanpa mengubah perilaku tidak otomatis memicu log verifikasi baru. Setiap perubahan perilaku kode tetap wajib memiliki log debug verifikasi.

## Yang tidak dilakukan

- Jangan menambah log pada fungsi/baris yang tidak termasuk alur terdampak secara mekanis. Namun, jangan menjadikan larangan tersebut alasan untuk hanya memasang satu atau dua log: setiap perpindahan data, transformasi, keputusan, operasi, dan pemakai penting pada jalur terdampak wajib dapat ditelusuri.
- Jangan membuat variabel, helper, wrapper, metadata, atau namespace khusus hanya untuk memenuhi bentuk log.
- Jangan menambahkan `log.info` tanpa instruksi khusus dari pengguna. Untuk rincian verifikasi atau investigasi, gunakan `debug` atau `trace`.
- Jangan menggunakan `error` untuk kondisi yang sebenarnya normal atau fallback yang berhasil ditangani; gunakan `warn` bila perlu diketahui.
- Jangan mencetak rahasia, payload lengkap, objek besar, atau seluruh isi scope.
- Jangan menghapus atau mengubah log lama tanpa persetujuan eksplisit pengguna.
- Jangan melewatkan titik logging wajib pada fungsi Kotlin/Java baru atau yang diubah pada modul native.

## Aturan wajib

1. Setiap perubahan perilaku kode wajib dipetakan dan diberi log.debug (atau padanan logger proyek) pada seluruh perpindahan data, transformasi, keputusan/cabang, operasi asinkron, pemakai penting, dan hasil akhir yang relevan dari sumber sampai seluruh pemakai. Untuk variabel objek, array, atau koleksi, catat variabel utuh; jangan menggantinya dengan `objek.properti`, `.length`, jumlah, atau ringkasan properti pilihan. Jika data terlalu besar, pecah menjadi bagian yang tetap mencakup seluruh item dan field nonrahasia. Jangan mengurangi cakupan alur atau isi variabel hanya untuk menghemat jumlah/panjang log. Logging operasional tambahan tetap selektif.
2. Gunakan `log.debug` untuk bukti verifikasi sementara; `log.info` hanya boleh ditambahkan atas instruksi khusus pengguna; gunakan `warn`/`error` untuk log operasional sesuai kondisi dan `trace` untuk rincian investigasi yang lebih dalam.
3. Visibilitas produksi dan retensi log ditentukan konfigurasi logger serta transport, bukan nama level saja.
4. Gunakan logger proyek yang sudah tersedia dan lindungi data sensitif.
5. Jangan membuat variabel perantara untuk ekspresi sederhana yang aman hanya demi logging.
6. Setiap fungsi Kotlin/Java baru atau yang diubah pada modul native wajib mencatat titik masuk, sebelum/sesudah operasi native atau I/O, setiap cabang hasil penting, serta setiap `catch`/exception; teruskan ke TypeScript bila perlu terlihat di terminal Metro.
7. Audit hanya titik log yang benar-benar ditambah, diubah, atau dihapus. Pekerjaan tanpa perubahan logging tidak memerlukan audit bentuk log.
8. Jangan mengubah atau menghapus log lama tanpa persetujuan eksplisit pengguna.
9. Error penting yang menandakan operasi benar-benar gagal dan perlu ditindaklanjuti wajib dicatat secara permanen pada semua bahasa; catat sekali pada batas penanganan yang tepat.
