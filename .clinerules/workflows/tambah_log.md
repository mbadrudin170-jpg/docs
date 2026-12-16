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
5. Untuk setiap titik yang dipilih, tentukan pertanyaan yang harus dijawab oleh log dan variabel aman yang diperlukan untuk menjawabnya.
6. Pilih titik yang dapat membuktikan atau membantah kemungkinan penyebab. Jangan menyimpulkan kemungkinan mana yang benar sebelum hasil runtime tersedia.
7. Jika informasi untuk memilih alur belum memadai, tanyakan satu hal yang paling menentukan. Jangan mengarang alur atau memasang log secara acak.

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
- **Loop/iterasi:** catat indeks, kandidat, keputusan, atau hasil iterasi yang menentukan hasil. Hindari mencatat seluruh iterasi jika ringkasan yang aman sudah cukup.
- **Jalur keluar/error:** catat return dini, throw, catch, atau penghentian jika alasan dan nilai keluarnya diperlukan untuk membedakan penyebab.
- **Hasil alur:** catat hasil akhir yang menunjukkan apakah operasi selesai, berhasil, gagal, dilewati, atau dibatalkan.

Jangan menambahkan log pada fungsi, cabang, atau proses yang tidak berkaitan dengan gejala. Jangan melewatkan titik keputusan atau batas operasi dalam alur terpilih jika titik itu diperlukan untuk membedakan penyebab. Hindari log duplikat yang tidak memberi bukti baru.

## 6. Aturan bentuk dan keamanan log

1. Gunakan variabel yang benar-benar tersedia. Untuk beberapa variabel, utamakan object shorthand, misalnya `log.debug({ ssid, jumlahKandidat })`.
2. Jangan membuat label, metadata, nama properti, helper, atau variabel perantara yang tidak diperlukan. Variabel khusus debugging hanya boleh dibuat bila dibutuhkan untuk menangkap nilai yang akan dicatat.
3. Jangan mengevaluasi ulang fungsi, getter, atau operasi yang berpotensi memiliki efek samping hanya untuk logging.
4. Jangan mencatat password, token, API key, secret, cookie, private key, isi `.env`, kredensial, data autentikasi, atau data pribadi mentah.
5. Jangan mencetak seluruh objek, antrean, daftar hasil, array, atau payload besar. Catat status, identitas aman, jumlah, ukuran, atau ringkasan minimum.
6. Periksa pesan exception dan stack trace sebelum mencatatnya. Jika nilai yang diperlukan bersifat sensitif dan tidak dapat disamarkan tanpa menghilangkan makna diagnosis, jangan catat nilainya dan laporkan keterbatasannya.
7. Jangan mengubah urutan operasi, timing, hasil, state, atau penanganan error demi memasang log.

## 7. Verifikasi setelah memasang log

Sebelum meminta pengguna menjalankan ulang aplikasi:

1. Baca ulang semua perubahan dan setiap pemanggilan logger baru.
2. Pastikan semua log baru hanya menggunakan `log.debug`.
3. Cocokkan setiap log dengan peta alur instrumentasi. Pastikan titik penting yang diperlukan untuk membedakan kemungkinan hasil sudah tercakup.
4. Pastikan variabel tersedia dalam scope, tipe/nullability benar, tidak ada evaluasi ganda, dan tidak ada efek samping akibat logging.
5. Pastikan tidak ada perubahan perilaku kode bisnis atau penghapusan/perubahan log lama.
6. Jalankan pemeriksaan non-build yang relevan dan aman pada file yang diubah. Jangan memasang dependency atau mengubah konfigurasi hanya demi pemeriksaan.
7. Jangan menjalankan build aplikasi secara lokal dan jangan memicu, mengulang, atau membatalkan GitHub Actions.
8. Audit diff dan pastikan hanya file dalam cakupan yang berubah. Jika ada titik penting yang belum terinstrumentasi karena berada di luar cakupan, tidak aman dicatat, atau tidak dapat diakses, jelaskan secara spesifik.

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
4. Titik yang belum terinstrumentasi beserta alasannya.
5. Pemeriksaan non-build dan hasilnya.
6. Langkah reproduksi yang perlu dijalankan pengguna dan permintaan untuk mengirim hasil log runtime.

Setelah log runtime dianalisis, laporkan:

1. Kesimpulan hanya sejauh didukung hasil log.
2. Urutan entri log yang menjadi bukti.
3. Hal yang masih belum terbukti dan log tambahan yang diperlukan.
4. Nyatakan bahwa perbaikan belum dilakukan kecuali pengguna telah memintanya.

**Prinsip akhir: kode digunakan untuk menentukan di mana harus memasang log; hasil log runtime digunakan untuk menentukan apa yang benar-benar terjadi dan apa penyebab masalahnya. Tanpa bukti log runtime, jangan menetapkan akar masalah.**
