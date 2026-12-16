---
description: Tambahkan log.debug untuk investigasi dan tentukan penyebab hanya dari hasil log runtime
agent: code
---

# Tambah Log Berdasarkan Bukti Runtime

## 1. Prinsip utama diagnosis

**Akar masalah hanya boleh ditentukan dan dinyatakan berdasarkan hasil log runtime yang benar-benar dikirim pengguna. Pembacaan kode tidak pernah cukup untuk menetapkan akar masalah.**

1. Tujuan utama command ini adalah memasang `log.debug` agar perilaku aplikasi dapat diamati ketika dijalankan.
2. Pembacaan source code hanya digunakan untuk memahami alur yang perlu dipantau, memilih titik instrumentasi, dan memastikan nilai yang dicatat aman. Pembacaan kode bukan bukti bahwa suatu fungsi benar-benar dijalankan, cabang benar-benar dipilih, operasi berhasil/gagal, atau dugaan penyebab benar.
3. Sebelum hasil log runtime diterima, jangan menyimpulkan, memastikan, atau melaporkan akar masalah. Jangan mengganti diagnosis berbasis log dengan perkiraan dari struktur kode, nama fungsi, alur yang tampak, pesan pengguna, atau dugaan AI.
4. Temuan dari pembacaan kode hanya boleh dipakai sebagai dasar memilih titik log yang akan membuktikan atau membantah suatu kemungkinan. Jangan menyajikan kemungkinan tersebut sebagai penyebab.
5. Gejala, langkah reproduksi, dan hasil yang diharapkan dari pengguna adalah konteks untuk menentukan bagian yang harus dipantau, bukan bukti akar masalah.
6. Jika log belum tersedia, belum lengkap, atau belum cukup membedakan penyebab, nyatakan bahwa penyebab belum dapat ditentukan. Tambahkan log lanjutan bila diperlukan dan minta pengguna mengirim hasilnya.
7. Perbaikan kode hanya boleh dilakukan setelah hasil log membuktikan penyebab dan pengguna secara terpisah meminta perbaikan. Command ini sendiri hanya menginstrumentasikan kode.

## 2. Pastikan masalah yang akan dipantau

1. Periksa argumen `$ARGUMENTS` dan konteks percakapan untuk mengetahui gejala yang sedang dialami pengguna.
2. Jika gejala, hasil yang diharapkan, atau kondisi pemicu belum cukup jelas untuk memilih alur instrumentasi, tanyakan satu pertanyaan yang paling diperlukan. Setelah bertanya, berhenti dan tunggu jawaban.
3. Jangan menanyakan ulang informasi yang sudah dijelaskan pengguna. Jika ada beberapa masalah yang tidak berkaitan, pastikan masalah mana yang sedang dipantau terlebih dahulu.
4. Jika pengguna sudah memberikan keluaran log runtime, periksa keluaran tersebut sebagai bukti. Namun, jangan berhenti pada analisis bila masih dibutuhkan titik log tambahan untuk membuktikan alur secara lengkap.
5. Jangan meminta konfirmasi tambahan hanya untuk menunda pekerjaan ketika gejala dan alur yang perlu dipantau sudah cukup jelas. Lanjutkan ke penelusuran titik instrumentasi dan penambahan log.

## 3. Batas perubahan

1. Jika pengguna menyebut file yang boleh diubah, batasi seluruh penambahan log pada file tersebut.
2. Jika pengguna tidak menentukan file, pilih file berdasarkan penelusuran alur yang berkaitan dengan gejala. Ubah hanya file yang memiliki titik diagnostik relevan.
3. File lain boleh dibaca untuk menelusuri pemanggil, fungsi yang dipanggil, dependency, state, callback, dan alur eksekusi. Membaca file lain bukan izin untuk mengubahnya.
4. Jika titik diagnostik penting berada di luar file yang secara eksplisit dibatasi pengguna, jangan mengubah file tersebut. Jelaskan titik yang belum terjangkau dan minta izin sebelum memperluas cakupan.
5. Jangan mengubah kode bisnis, kondisi, urutan operasi, nilai return, penanganan exception, konfigurasi, atau perilaku aplikasi.
6. Variabel lokal boleh dibuat atau disesuaikan hanya jika benar-benar diperlukan untuk menangkap nilai yang akan dicatat oleh log. Perubahan variabel tersebut tidak boleh mengubah perhitungan, alur, efek samping, atau hasil kode bisnis.
7. Jangan menghapus, mengubah, memindahkan, atau merapikan log lama.

## 4. Penelusuran untuk menentukan titik instrumentasi

1. Ikuti instruksi repository, README, aturan, dan skill yang relevan. Terapkan `.agents/skills/global/panduan-log/SKILL.md`.
2. Periksa framework, bahasa, logger, konfigurasi logging, serta API logger yang benar-benar digunakan.
3. Baca file kandidat secara utuh dan telusuri hubungan pemanggilan dari pemicu sampai hasil yang dikeluhkan. Telusuri lintas file sejauh diperlukan untuk menentukan titik masuk, perpindahan data, keputusan, perubahan state, operasi, callback, dan hasil.
4. Susun peta alur instrumentasi. Peta ini hanya menunjukkan lokasi yang perlu diamati; peta tersebut bukan kesimpulan tentang alur yang benar-benar terjadi saat runtime.
5. **Buat inventaris lengkap seluruh variabel dalam alur yang dipantau.** Jangan hanya memilih variabel yang menurut AI tampak penting. Inventaris mencakup seluruh parameter dan argumen, variabel lokal dan konstanta, hasil perhitungan/nilai turunan, variabel hasil destructuring, properti state/store/ref yang dibaca atau diubah, nilai return dan hasil operasi, argumen callback/event, variabel exception, kondisi boolean/guard, serta indeks, kandidat, akumulator, dan variabel sementara di dalam iterasi.
6. Telusuri variabel dari fungsi pemicu hingga fungsi penerima yang berkaitan dengan gejala. Catat lokasi nilai pertama kali diterima/dibuat, diteruskan, dihitung, diubah, diuji, dipakai sebagai argumen, dan dikembalikan. Masukkan setiap variabel pada peta inventaris agar dapat dicocokkan dengan log.
7. Untuk setiap titik instrumentasi, tentukan pertanyaan runtime yang harus dijawab dan bentuk nilai aman yang akan dicatat. **Jangan menghilangkan variabel dari inventaris hanya karena AI menilai nilainya tidak penting atau sudah dapat ditebak dari kode.**
8. Pilih titik yang dapat membuktikan atau membantah kemungkinan penyebab. Jangan menyimpulkan kemungkinan mana yang benar sebelum hasil runtime tersedia.
9. Jika informasi untuk memilih alur belum memadai, tanyakan satu hal yang paling menentukan. Jangan mengarang alur atau memasang log secara acak.

## 5. Wajib menambahkan log pada giliran yang sama

**Setelah gejala dan alur yang perlu dipantau cukup jelas, langsung tambahkan log pada giliran kerja yang sama. Jangan berhenti pada diagnosis statis, daftar kemungkinan penyebab, peta alur, atau rencana lokasi log.**

Semua log baru dari command ini wajib menggunakan `log.debug(...)`.

- Jangan menggunakan `log.track`, `log.trace`, `log.info`, `log.warn`, `log.error`, `console.*`, `print`, `debugPrint`, `Log.d`, atau metode logging lain sebagai pengganti.
- Gunakan logger proyek yang sudah tersedia. Jika logger tidak menyediakan `log.debug`, hentikan penambahan log dan laporkan kendalanya; jangan membuat logger, wrapper, dependency, atau pengganti sendiri.
- Pasang log pada setiap titik penting di dalam alur terpilih yang diperlukan untuk mengetahui urutan dan hasil eksekusi, bukan pada seluruh aplikasi.
- **Masuk alur:** catat titik masuk pemicu dan fungsi perantara yang benar-benar dilewati, beserta input aman yang memengaruhi hasil.
- **Keputusan:** catat nilai kondisi/guard/validasi dan cabang yang benar-benar dipilih agar hasil setiap cabang dapat dibedakan.
- **Perubahan data atau state:** catat nilai relevan sebelum dan sesudah perubahan yang dapat memengaruhi gejala, termasuk setter, store, cache, daftar, antrean, indeks, atau nilai aktif.
- **Operasi penting:** catat konteks sebelum dan hasil sesudah pemanggilan fungsi, database, storage, jaringan, native module, atau SDK jika operasi tersebut dapat memengaruhi gejala.
- **Asynchronous:** bedakan pemanggilan, mulai, hasil berhasil, kegagalan, timeout, dan pembatalan sejauh status tersebut tersedia dan relevan.
- **Callback/event:** catat penerimaan event atau callback jika masalah mungkin berkaitan dengan event yang tidak datang, terlambat, berulang, atau membawa nilai yang tidak sesuai.
- **Loop/iterasi:** catat indeks, kandidat, akumulator, variabel sementara, kondisi, dan hasil pada setiap iterasi yang terlibat dalam alur bermasalah. Jangan melewatkan variabel iterasi hanya karena jumlah iterasi banyak. Hindari dump seluruh koleksi sekaligus; catat variabel setiap iterasi dalam bentuk aman.
- **Jalur keluar/error:** catat return dini, throw, catch, atau penghentian jika alasan dan nilai keluarnya diperlukan untuk membedakan penyebab.
- **Hasil alur:** catat hasil akhir yang menunjukkan apakah operasi selesai, berhasil, gagal, dilewati, atau dibatalkan.

**Kewajiban pencatatan semua variabel:** setiap variabel yang masuk inventaris pada bagian 4 wajib muncul sebagai nilai atau representasi aman di satu atau lebih pemanggilan `log.debug(...)`. Catat parameter saat fungsi menerima input; variabel lokal/nilai turunan saat pertama kali tersedia; nilai sebelum dan sesudah perubahan; nilai saat dipakai dalam kondisi atau operasi; serta nilai pada batas fungsi/callback dan jalur keluar yang relevan. Variabel yang tidak berubah tidak perlu dicetak berulang tanpa alasan, tetapi setiap variabel tetap harus tercatat dan harus dicatat lagi ketika nilainya berubah atau memengaruhi keputusan/hasil. Jika banyak variabel aktif, pecah menjadi beberapa pemanggilan `log.debug` agar tidak ada yang terlewat.

Jangan menambahkan log pada fungsi, cabang, atau proses yang tidak berkaitan dengan gejala. Namun, di dalam alur yang dipantau, jangan mengurangi cakupan variabel berdasarkan penilaian subjektif AI. Jangan melewatkan titik keputusan atau batas operasi yang diperlukan untuk membedakan penyebab. Hindari hanya pengulangan log untuk nilai yang sama dan belum berubah.

## 6. Aturan bentuk dan keamanan log

1. **Semua variabel dalam inventaris wajib dicatat.** Setiap nama variabel harus muncul pada satu atau lebih `log.debug` dengan nilainya atau representasi aman. AI tidak boleh memilih hanya sebagian variabel karena menganggap variabel lain tidak penting.
2. Cakupan wajib meliputi parameter fungsi, argumen masuk, variabel lokal/konstanta, nilai sementara dan hasil perhitungan, variabel destructuring, nilai state/store/ref yang dibaca atau diubah, hasil pemanggilan fungsi/operasi, argumen callback/event, variabel exception, kondisi boolean/guard, serta indeks, kandidat, akumulator, dan variabel di dalam loop.
3. Catat setiap variabel saat pertama kali tersedia. Untuk variabel yang berubah, catat nilai sebelum dan sesudah perubahan. Catat juga nilainya ketika digunakan untuk menentukan cabang, membentuk argumen operasi, diteruskan ke fungsi lain, atau menentukan hasil/return. Pada fungsi penerima, catat nilai yang benar-benar diterima agar perubahan antar batas fungsi dapat diketahui.
4. Gunakan object shorthand untuk mengelompokkan variabel yang tersedia, misalnya `log.debug({ ssid, jumlahKandidat, indeksTerpilih })`. Jika jumlah variabel banyak, gunakan beberapa pemanggilan `log.debug`; jangan menghapus sebagian variabel hanya agar satu log lebih pendek.
5. Untuk objek, array, koleksi, dan payload besar, tetap catat variabelnya tetapi gunakan representasi aman dan terarah: tipe, status null/kosong, jumlah/panjang, serta properti/elemen yang dipakai dalam alur bermasalah. Jangan mencetak seluruh objek atau payload besar secara mentah. Setiap properti/nilai turunan yang dipakai sebagai variabel tersendiri tetap harus masuk inventaris dan dicatat.
6. Untuk password, token, API key, secret, cookie, private key, isi `.env`, kredensial, data autentikasi, dan data pribadi sensitif, jangan mencatat nilai mentah. Variabel tersebut tetap harus terwakili dalam log melalui penanda tersamarkan atau metadata aman yang cukup untuk diagnosis, misalnya apakah nilainya tersedia, null, kosong, atau panjang/jumlahnya bila aman.
7. Jangan membuat label, metadata, nama properti, helper, atau variabel perantara yang tidak diperlukan. Variabel khusus debugging hanya boleh dibuat bila benar-benar dibutuhkan untuk menangkap nilai yang akan dicatat dan tidak mengubah perilaku kode bisnis.
8. Jangan mengevaluasi ulang fungsi, getter, atau operasi yang berpotensi memiliki efek samping hanya untuk logging. Gunakan nilai yang sudah dihitung atau diterima.
9. Periksa pesan exception dan stack trace sebelum mencatatnya. Samarkan atau ringkas bagian yang mengandung informasi rahasia atau data pribadi.
10. Jangan mengubah urutan operasi, timing, hasil, state, atau penanganan error demi memasang log.

## 7. Verifikasi setelah memasang log

Sebelum meminta pengguna menjalankan ulang aplikasi:

1. Baca ulang semua perubahan dan setiap pemanggilan logger baru.
2. Pastikan semua log baru hanya menggunakan `log.debug`.
3. Cocokkan setiap log dengan peta alur instrumentasi. Pastikan titik masuk, perpindahan data, keputusan, perubahan state, operasi, callback, loop, dan jalur keluar yang diperlukan sudah tercakup.
4. **Lakukan audit variabel satu per satu:** cocokkan setiap nama dalam inventaris dengan pemanggilan `log.debug` yang mencatat nilainya. Pastikan tidak ada variabel yang terlewat. Untuk variabel yang berubah, pastikan nilai sebelum dan sesudah perubahan tercatat; untuk variabel sensitif, pastikan ada representasi tersamarkan; untuk objek/koleksi besar, pastikan ringkasan aman mencakup bagian yang digunakan dalam alur.
5. Pastikan variabel tersedia dalam scope, tipe/nullability benar, tidak ada evaluasi ganda, dan tidak ada efek samping akibat logging.
6. Pastikan tidak ada perubahan perilaku kode bisnis atau penghapusan/perubahan log lama.
7. Jalankan pemeriksaan non-build yang relevan dan aman pada file yang diubah. Jangan memasang dependency atau mengubah konfigurasi hanya demi pemeriksaan.
8. Jangan menjalankan build aplikasi secara lokal dan jangan memicu, mengulang, atau membatalkan GitHub Actions.
9. Audit diff dan pastikan hanya file dalam cakupan yang berubah. Jika ada variabel/titik penting yang belum terinstrumentasi karena berada di luar cakupan, tidak aman dicatat, atau tidak dapat diakses, jelaskan secara spesifik beserta alasannya.

## 8. Setelah log dipasang: tunggu bukti runtime

1. Laporkan file dan titik alur yang sudah diberi log, lalu minta pengguna menjalankan ulang skenario yang memunculkan masalah.
2. Minta pengguna mengirim keluaran `log.debug` secara utuh dan berurutan, termasuk bagian sebelum dan sesudah gejala muncul. Jangan meminta pengguna hanya mengirim potongan yang mendukung satu dugaan.
3. Setelah meminta hasil log, berhenti. Jangan memberikan diagnosis akar masalah atau memperbaiki kode sebelum hasil log runtime diterima.
4. Jangan mengklaim log yang tidak terlihat berarti fungsi tidak dijalankan. Log mungkin belum tercakup, tidak tertangkap, tersaring oleh konfigurasi logger, atau keluarannya tidak lengkap.
5. Jika pengguna mengirim keluaran yang kosong, terpotong, atau tidak mencakup titik yang dibutuhkan, jangan menebak. Periksa kekurangan instrumentasi, tambahkan log lanjutan yang relevan, lalu minta pengguna mengulang skenario.

## 9. Menentukan penyebab setelah hasil log diterima

1. **Gunakan hasil log runtime yang dikirim pengguna sebagai satu-satunya dasar untuk menetapkan akar masalah.** Jangan menetapkan akar masalah hanya dari source code, asumsi, dugaan, atau gejala yang dilaporkan.
2. Telusuri urutan log, nilai variabel, keputusan/cabang, perubahan state, hasil operasi, callback, dan jalur keluar yang benar-benar tercatat.
3. Hubungkan kesimpulan dengan entri log konkret. Jelaskan urutan bukti yang menunjukkan penyebab dan dampaknya.
4. Bedakan fakta yang langsung terlihat dalam log dari bagian yang belum terbukti. Jangan mengisi celah urutan atau nilai yang tidak tercatat dengan asumsi.
5. Jika log hanya membuktikan sebagian alur, nyatakan bahwa akar masalah belum terbukti. Tentukan titik yang masih perlu diamati, tambahkan log lanjutan, dan minta hasil runtime berikutnya.
6. Log yang hilang bukan bukti tunggal bahwa fungsi tidak dipanggil. Pastikan keluaran log lengkap dan titik masuk yang relevan sudah dipasang sebelum membuat kesimpulan tersebut.
7. Setelah penyebab terbukti melalui log, laporkan akar masalah beserta bukti log dan lokasi kode yang terkait. Jangan melakukan perbaikan sampai pengguna meminta perbaikan secara terpisah.

## 10. Laporan

Setelah instrumentasi awal, laporkan:

1. Gejala yang dipantau.
2. File dan fungsi/cabang yang diberi `log.debug`.
3. Pertanyaan yang ingin dijawab oleh masing-masing kelompok log.
4. Hasil audit inventaris variabel: pastikan seluruh variabel yang terlibat sudah tercatat atau diberi representasi aman; sebutkan pengecualian dan alasannya.
5. Titik yang belum terinstrumentasi beserta alasannya.
6. Pemeriksaan non-build dan hasilnya.
7. Langkah reproduksi yang perlu dijalankan pengguna dan permintaan untuk mengirim hasil log runtime.

Setelah log runtime dianalisis, laporkan:

1. Kesimpulan hanya sejauh didukung hasil log.
2. Urutan entri log yang menjadi bukti.
3. Hal yang masih belum terbukti dan log tambahan yang diperlukan.
4. Nyatakan bahwa perbaikan belum dilakukan kecuali pengguna telah memintanya.

**Prinsip akhir: kode digunakan untuk menentukan di mana harus memasang log; hasil log runtime digunakan untuk menentukan apa yang benar-benar terjadi dan apa penyebab masalahnya. Tanpa bukti log runtime, jangan menetapkan akar masalah.**
