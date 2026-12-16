---
description: Tanyakan masalah terlebih dahulu lalu tambahkan log.debug hanya pada alur yang relevan
agent: code
---

# Tambah Log Debug Terarah

## 1. Pastikan masalah sebelum bekerja

1. Periksa argumen $ARGUMENTS dan konteks percakapan untuk mengetahui masalah yang sedang diinvestigasi.
2. Jika masalah belum dijelaskan atau masih terlalu umum untuk menentukan alur yang relevan, tanyakan terlebih dahulu: **"Masalah apa yang sedang terjadi? Jelaskan gejalanya, hasil yang diharapkan, dan kapan masalah muncul jika diketahui."**
3. Setelah bertanya, berhenti. Jangan mulai menelusuri kode untuk menambahkan log, memilih dugaan sendiri, atau mengedit file sebelum pengguna menjawab.
4. Jangan menanyakan ulang informasi yang sudah jelas dari argumen atau percakapan. Jika ada beberapa masalah yang tidak berkaitan, pastikan masalah mana yang ingin diinvestigasi terlebih dahulu.
5. Jangan menganggap nama file atau fitur yang disebut pengguna sudah cukup menjelaskan masalah. Tetap pastikan gejala atau perilaku yang perlu dibuktikan.

## 2. Batas perubahan

1. Jika pengguna menyebut file yang boleh diubah, batasi seluruh penambahan log pada file tersebut.
2. Jika pengguna tidak menentukan file, pilih file berdasarkan hasil penelusuran alur masalah. Ubah hanya file yang memiliki titik diagnostik relevan.
3. File lain boleh dibaca untuk menelusuri pemanggil, fungsi yang dipanggil, dependency, state, callback, dan alur eksekusi; membaca bukan izin untuk menambahkan log di sana.
4. Jika titik diagnostik penting berada di luar daftar file yang secara eksplisit dibatasi pengguna, jangan mengubah file tersebut. Jelaskan titik yang belum terjangkau dan minta izin sebelum memperluas cakupan.
5. Jangan mengubah kode bisnis, konfigurasi, kondisi, urutan operasi, nilai return, penanganan exception, atau perilaku aplikasi.
6. Jangan menghapus, mengubah, memindahkan, atau merapikan log lama.

## 3. Pemeriksaan dan penentuan alur

1. Ikuti instruksi repository, README, aturan, serta skill relevan. Terapkan panduan-log dari .agents/skills/global/panduan-log/SKILL.md.
2. Periksa framework, bahasa, logger, konfigurasi logging, dan API logger yang benar-benar digunakan.
3. Baca file kandidat secara utuh dan telusuri hubungan pemanggilan dari pemicu sampai hasil yang bermasalah. Jangan memilih titik log hanya berdasarkan nama fungsi atau hasil pencarian teks.
4. Catat secara terpisah: gejala yang dilaporkan, hasil yang diharapkan, kondisi pemicu, hasil aktual, dan bukti yang sudah tersedia. Jangan menyajikan dugaan sebagai fakta.
5. Susun peta alur yang berpotensi menyebabkan gejala. Prioritaskan titik ketika data masuk, keputusan dibuat, state berubah, operasi dijalankan, atau hasil dikembalikan.
6. Pilih hanya alur yang dapat membuktikan atau menyanggah dugaan penyebab. Jangan menambahkan log ke fungsi, cabang, fitur, atau proses lain yang tidak memengaruhi masalah.
7. Tentukan untuk setiap titik log pertanyaan diagnosis yang hendak dijawab dan variabel aman yang diperlukan. Jangan mengedit sebelum tujuan tiap log jelas.
8. Jika beberapa alur masih sama-sama mungkin dan pemilihan salah satunya akan membuat instrumentasi tidak memadai, telusuri bukti tambahan atau tanyakan satu hal yang paling menentukan kepada pengguna.

## 4. Satu-satunya metode logging

- **Semua log baru dari command ini wajib menggunakan log.debug(...).**
- Jangan menggunakan log.track, log.trace, log.info, log.warn, log.error, console.*, print, debugPrint, Log.d, atau metode logging lain sebagai pengganti.
- Gunakan logger proyek yang sudah tersedia. Jika logger tidak menyediakan log.debug, hentikan penambahan log dan laporkan; jangan membuat logger, wrapper, dependency, atau pengganti sendiri.
- Command ini hanya menambahkan log investigasi sementara. Kebutuhan log operasional permanen harus dilaporkan terpisah dan mengikuti panduan-log serta aturan repository.
- Gunakan variabel yang benar-benar ada. Untuk beberapa variabel, utamakan object shorthand, misalnya log.debug({ ssid, daftarKandidat }).
- Jangan membuat label, metadata, nama properti, atau variabel perantara hanya untuk mempercantik log. Jangan menghitung ulang ekspresi yang berpotensi memiliki efek samping hanya untuk dicatat.
- Jangan mencatat rahasia atau seluruh isi objek/payload besar. Pilih nilai minimum yang dapat menjawab pertanyaan diagnosis.

## 5. Titik logging pada alur yang relevan

**Setiap titik diagnostik penting dalam alur yang dipilih wajib memiliki bukti log. Kewajiban menyeluruh ini hanya berlaku pada alur yang relevan dengan masalah, bukan seluruh fungsi atau seluruh aplikasi.**

Periksa dan tambahkan log.debug pada titik berikut bila titik tersebut dapat memengaruhi atau menjelaskan gejala:

1. **Masuk alur:** titik masuk pemicu dan fungsi perantara yang benar-benar dilewati oleh alur masalah, beserta input aman yang memengaruhi hasil.
2. **Keputusan:** kondisi, validasi, guard, pemilihan kandidat, fallback, atau percabangan yang menentukan jalur eksekusi. Catat nilai penentu dan cabang yang benar-benar dipilih agar setiap kemungkinan hasil dapat dibedakan.
3. **Perubahan data/state:** nilai sebelum dan sesudah mutasi yang dapat menyebabkan hasil bermasalah, termasuk setter, store, cache, daftar, antrean, indeks, atau nilai aktif. Abaikan perubahan yang tidak berkaitan dengan gejala.
4. **Pemanggilan operasi:** sebelum dan sesudah operasi penting seperti fungsi lain, database, storage, jaringan, native module, atau SDK ketika kegagalan, nilai masukan, atau hasilnya dapat menjelaskan masalah.
5. **Proses asynchronous:** bedakan pemanggilan/penjadwalan, pekerjaan mulai, hasil berhasil, kegagalan, timeout, dan pembatalan hanya sejauh status tersebut tersedia dan relevan. Jangan mencatat seluruh tahapan jika tidak membantu membedakan penyebab.
6. **Callback/event:** catat penerimaan event atau pelaksanaan callback bila masalah mungkin berasal dari event yang tidak datang, terlambat, berulang, atau membawa nilai yang tidak sesuai.
7. **Loop/iterasi:** catat indeks, kandidat, keputusan, atau hasil iterasi yang menentukan hasil. Jangan mencatat semua iterasi tanpa kebutuhan; gunakan ringkasan atau iterasi yang menjadi sumber masalah.
8. **Jalur keluar dan error:** catat return dini, throw, catch, atau penghentian ketika alasan dan nilai keluarnya diperlukan untuk menemukan titik masalah. Catat apakah error diteruskan, dipulihkan, atau dialihkan ke fallback.
9. **Hasil alur:** catat hasil akhir yang membuktikan apakah operasi berhasil, gagal, dilewati, dibatalkan, atau belum selesai.

Jangan memasang log secara otomatis pada setiap fungsi, setiap baris, setiap kondisi yang tidak berpengaruh, atau seluruh cabang aplikasi. Namun, jangan melewatkan titik keputusan, perubahan nilai, atau batas operasi di dalam alur terpilih yang diperlukan untuk membedakan penyebab masalah.

Jika satu log sudah membuktikan beberapa hal tanpa mengaburkan urutan atau cabang, hindari log duplikat. Jika satu titik memiliki beberapa cabang dengan hasil berbeda, pastikan log dapat menunjukkan cabang yang benar-benar dijalankan.

## 6. Penelusuran alur lintas file

1. Telusuri call chain lintas file seluas yang diperlukan untuk memahami asal gejala dan aliran data.
2. Tambahkan log hanya pada file yang diizinkan pengguna atau file relevan yang boleh dipilih karena pengguna tidak membatasi file.
3. Jika pemanggil, callback, implementasi native, atau operasi penting berada di luar cakupan edit, jangan mengubahnya. Sebutkan keterbatasan dan minta izin bila log di lokasi itu diperlukan.
4. Jangan menyimpulkan fungsi tidak dipanggil hanya karena log masuknya tidak muncul. Periksa pemanggil, pendaftaran callback, antrean pekerjaan, serta status menunggu atau pembatalan.
5. Untuk alur lintas bahasa, verifikasi logger dan mekanisme penerusan log pada setiap lapisan. Jangan mengarang API atau mengganti log.debug dengan metode lain.

## 7. Keamanan data

- Jangan mencatat password, token, API key, secret, cookie, private key, isi .env, kredensial, data autentikasi, atau data pribadi mentah.
- Samarkan nilai sensitif. Periksa pesan exception dan stack trace sebelum mencatatnya.
- Hindari mencetak seluruh objek, array, antrean, daftar hasil, atau payload besar. Catat identitas aman, status, jumlah, ukuran, atau ringkasan minimum.
- Jika nilai yang dibutuhkan sensitif dan tidak dapat disamarkan tanpa menghilangkan makna diagnosis, jangan catat nilainya dan jelaskan keterbatasannya.

## 8. Verifikasi kelengkapan

Sebelum menyatakan selesai:

1. Baca ulang seluruh perubahan dan setiap pemanggilan logger baru.
2. Pastikan semua log baru hanya menggunakan log.debug.
3. Cocokkan log dengan peta alur masalah. Pastikan setiap titik yang diperlukan untuk membedakan penyebab memiliki bukti dan tidak ada log tambahan pada alur yang tidak relevan.
4. Pastikan variabel tersedia dalam scope, nama dan tipenya benar, tidak ada evaluasi ganda, serta tidak ada efek samping akibat logging.
5. Pastikan log tidak mengubah urutan operasi, timing, hasil, atau perilaku aplikasi.
6. Jalankan pemeriksaan non-build yang relevan dan aman pada file yang diubah. Jangan memasang dependency atau mengubah konfigurasi hanya demi pemeriksaan.
7. Jangan menjalankan build lokal atau memicu GitHub Actions.
8. Pastikan hanya file dalam cakupan yang berubah dan seluruh log lama dipertahankan.
9. Jika ada titik alur yang belum diberi log karena berada di luar cakupan, tidak aman dicatat, atau tidak dapat diakses, sebutkan secara spesifik. Jangan mengklaim seluruh alur sudah terinstrumentasi.

## 9. Laporan

Laporkan secara ringkas:

1. Gejala dan alur yang diinvestigasi.
2. File yang diubah serta fungsi/cabang yang diberi log.
3. Pertanyaan diagnosis yang dijawab oleh log dan variabel penting yang dicatat.
4. Titik yang belum dapat diberi log beserta alasannya.
5. Pemeriksaan yang dijalankan dan hasilnya.
6. Tegaskan bahwa semua log baru menggunakan log.debug, log lama tidak diubah, serta tidak ada build lokal atau pemicuan workflow.

**Prinsip akhir: tanyakan masalah terlebih dahulu, lalu instrumentasikan secara menyeluruh hanya pada alur yang relevan agar penyebabnya dapat ditelusuri tanpa membanjiri bagian aplikasi yang tidak berkaitan dengan log.**
