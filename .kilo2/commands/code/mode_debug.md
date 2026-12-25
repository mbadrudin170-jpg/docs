---
description: Investigasi bug secara bertahap dengan log diagnostik sampai akar masalah terbukti, tanpa memperbaiki kode
agent: code
---

# Mode Debug — Investigasi Berbasis Bukti

## Tujuan dan batas utama

Command ini menjalankan investigasi bug secara bertahap. Pengguna menjelaskan masalah, Kilo menelusuri alur kode dan menambahkan log diagnostik yang diperlukan, pengguna menjalankan ulang aplikasi lalu mengirimkan hasil log, dan Kilo menganalisis bukti tersebut. Jika belum cukup, Kilo menambahkan log pada titik terkait berikutnya dan mengulangi siklus.

**Mode ini hanya untuk investigasi dan instrumentasi. Jangan memperbaiki bug atau mengubah perilaku aplikasi.** Jangan mengubah logika bisnis, kondisi, state, query, urutan operasi, nilai return, navigasi, struktur, dependency, konfigurasi, maupun implementasi fitur. Perubahan yang diizinkan hanyalah penambahan log diagnostik pada file yang relevan. Jangan menghapus atau mengubah log yang sudah ada.

Akar masalah tidak boleh ditebak. Setiap kesimpulan harus dibedakan menjadi:

- **Terbukti:** didukung hasil log runtime dan/atau bukti kode yang langsung menunjukkan titik kegagalan.
- **Indikasi kuat:** bukti mengarah ke satu titik, tetapi belum mengisolasi penyebab secara pasti.
- **Belum diketahui:** bukti belum cukup atau beberapa kemungkinan masih terbuka.

## 1. Mulai sesi investigasi

1. Baca laporan masalah dari pengguna. Catat perilaku yang diharapkan, perilaku aktual, langkah reproduksi, kapan mulai terjadi, dan informasi log/error yang sudah tersedia.
2. Jangan meminta ulang informasi yang sudah diberikan. Jika satu informasi penting benar-benar menghalangi penelusuran, ajukan satu pertanyaan yang paling diperlukan.
3. Identifikasi repository dan branch aktif. Jika repository tidak memiliki branch `master`, gunakan `main`.
4. Baca instruksi repository yang berlaku, termasuk `AGENTS.md`, `MEMORI.md`, aturan global, skill relevan, dan catatan sesi sesuai workflow repository.
5. Periksa Git status/diff sebelum bekerja. Jangan menimpa, menghapus, atau menganggap perubahan pengguna sebagai hasil investigasi.
6. Jangan menjalankan build lokal atau memicu GitHub Actions.

## 2. Telusuri alur sebelum menambahkan log

1. Mulai dari tindakan pengguna atau gejala yang dilaporkan, lalu telusuri alur aktual melalui handler/event, fungsi, state management, service, repository, penyimpanan/database, callback/asynchronous task, dan UI sesuai arsitektur proyek.
2. Baca file terkait lintas repository/subfolder seperlunya. Membaca file tidak berarti mendapat izin untuk mengubahnya.
3. Buat peta alur singkat: titik masuk, perubahan state/data, operasi async/persistensi, hasil, dan titik UI mengonsumsi hasil.
4. Identifikasi batas-batas tempat hasil dapat menyimpang dari yang diharapkan. Contoh untuk kasus item dihapus tetapi masih tampil: aksi hapus dipicu, ID/item yang dituju, pemanggilan fungsi hapus, hasil operasi, data setelah operasi, state setelah pembaruan, notifikasi/listener, dan data yang dipakai UI.
5. Jangan menganggap contoh alur tersebut selalu berlaku. Ikuti implementasi nyata dan framework yang ditemukan di repository.
6. Tentukan hipotesis yang dapat diuji dan log minimum untuk membedakan hipotesis tersebut. Jangan menambahkan log ke semua fungsi atau seluruh repository.
7. Catat file yang akan diberi log dan alasan teknisnya. Boleh menambahkan log pada beberapa file jika file-file tersebut benar-benar berada dalam alur masalah yang sedang ditelusuri.

## 3. Aturan penambahan log

- Gunakan logger yang sudah dipakai proyek. Verifikasi API berdasarkan versi dan pola implementasi aktual.
- **Masukkan variabel asli secara langsung menggunakan object shorthand.** Contoh: `console.log({ id, item, daftar });`.
- Jika hanya satu nilai yang diperlukan, boleh gunakan `console.log(id)`.
- Jangan membuat properti metadata/label buatan seperti `tipe: 'completed'`, `fungsi: 'useEffect:opsiSandi'`, `status: 'success'`, atau properti sejenis hanya untuk memberi keterangan pada log.
- Jangan mengganti variabel asli dengan nilai turunan seperti `daftar.length`, hasil format, atau ekspresi buatan kecuali nilai tersebut memang diperlukan untuk menguji hipotesis tertentu. Utamakan variabel asli.
- Jangan mencatat semua variabel secara otomatis. Pilih hanya variabel yang dapat membuktikan alur, identitas data, keputusan, perubahan state, hasil operasi, atau penyebab kegagalan.
- Untuk data sensitif, jangan mencetak nilai mentah. Hindari password, token, API key, secret, kredensial, cookie, data pribadi, dan isi `.env`.
- Jangan mencetak seluruh objek/payload besar jika tidak diperlukan. Jangan mengevaluasi ekspresi yang memiliki efek samping lebih dari sekali hanya untuk logging.
- Log harus ditempatkan pada titik yang dapat membedakan apakah suatu tahap benar-benar dimasuki, berhasil, gagal, dilewati, atau belum selesai. Jangan menambahkan label metadata buatan untuk menandai tahap; catat variabel dan hasil nyata yang relevan.
- Untuk operasi async, periksa batas sebelum dan sesudah `await`, hasil, exception, timeout/cancellation jika memang ada. Jangan mengubah penanganan error atau kontrak async.
- Jangan menambah dependency, mengganti logger, mengubah konfigurasi logging, atau mengubah native code kecuali file tersebut memang relevan dan perubahan itu secara khusus hanya berupa log diagnostik. Jangan mengubah konfigurasi proyek dalam Mode Debug.
- Jangan menghapus, memindahkan, merapikan, atau mengubah log lama maupun log dari putaran sebelumnya.

## 4. Verifikasi wajib setelah setiap penambahan log

1. Periksa setiap log baru: API logger valid, import tersedia, variabel benar-benar ada dalam scope, nama dan tipe benar, nullability aman, dan tidak ada referensi yang tidak terdefinisi.
2. Pastikan format log mengikuti aturan variabel langsung/object shorthand dan tidak menyisipkan metadata buatan yang tidak diminta.
3. Pastikan penambahan log tidak mengubah alur, state, urutan operasi, nilai return, timing, atau perilaku asynchronous.
4. Jalankan pemeriksaan non-build yang tersedia dan sesuai konfigurasi proyek, dengan cakupan sesempit mungkin:
   - Flutter/Dart: formatter check dan `dart analyze` atau `flutter analyze` sesuai proyek.
   - Expo/React Native/TypeScript: formatter/linter yang dikonfigurasi dan pemeriksaan tipe seperti `tsc --noEmit` jika memang digunakan proyek.
   - Teknologi lain: gunakan formatter, linter, analyzer, atau type checker yang benar-benar dikonfigurasi proyek.
5. Periksa skrip/konfigurasi yang tersedia terlebih dahulu. Jangan memasang dependency atau mengunduh tool untuk menjalankan pemeriksaan.
6. Jika pemeriksaan gagal, tentukan apakah error disebabkan oleh log baru atau sudah ada sebelumnya. Perbaiki hanya kesalahan pada penambahan log di file yang relevan; jangan memperbaiki kode aplikasi.
7. Jika tidak dapat memvalidasi, laporkan dengan jelas dan jangan mengklaim log bebas error. Pemeriksaan statis yang lolos bukan jaminan mutlak bebas dari error runtime.
8. Periksa diff dan pastikan perubahan hanya berupa penambahan log diagnostik pada file alur yang relevan. Pertahankan perubahan pengguna yang sudah ada.

## 5. Serahkan putaran pengamatan kepada pengguna

Setelah log ditambahkan dan diverifikasi:

1. Beri tahu pengguna file yang diberi log, titik alur yang diamati, dan langkah reproduksi yang perlu dijalankan.
2. Jangan mengklaim akar masalah sudah ditemukan hanya karena log berhasil ditambahkan.
3. Minta pengguna menjalankan ulang alur yang bermasalah dan mengirimkan output log terkait secara lengkap, termasuk urutan kemunculannya dan error/stack trace jika ada.
4. Jangan menjalankan atau mengarang hasil runtime yang hanya dapat diperoleh dari perangkat pengguna.
5. Tunggu hasil log pengguna sebelum menyimpulkan atau menambahkan putaran instrumentasi berikutnya.

## 6. Analisis hasil log pengguna

Setiap kali pengguna mengirim hasil log:

1. Baca seluruh rangkaian log dalam urutan waktu. Kelompokkan berdasarkan invocation, ID data, atau correlation ID yang memang sudah tersedia. Jangan mengarang hubungan antara log yang tidak dapat dipastikan berasal dari satu eksekusi.
2. Cocokkan hasil aktual dengan peta alur dan perilaku yang diharapkan.
3. Tentukan tahap terakhir yang terbukti berjalan dan titik pertama ketika bukti menunjukkan hasil menyimpang atau terputus.
4. Bandingkan nilai variabel antar tahap: apakah ID/item konsisten, apakah operasi benar-benar dipanggil, apakah hasilnya sesuai, apakah state berubah, dan apakah UI membaca data/state yang terbaru.
5. Jangan menyimpulkan suatu fungsi tidak berjalan hanya karena log tertentu tidak muncul. Periksa kemungkinan jalur lain, filter log, callback yang belum dipicu, proses yang masih pending, atau titik instrumentasi yang belum tepat.
6. Jangan menganggap operasi database berhasil hanya karena fungsi dipanggil; cari bukti hasil operasi dan pembacaan data setelahnya.
7. Jangan menganggap state sudah berubah hanya karena repository berhasil; periksa state management dan konsumsi state oleh UI.
8. Sajikan fakta yang terlihat di log secara terpisah dari interpretasi dan hipotesis.
9. Jika bukti cukup untuk mengisolasi akar masalah, hentikan penambahan log dan berikan kesimpulan beserta urutan bukti yang mendukungnya.
10. Jika belum cukup, jelaskan bagian alur yang masih belum teramati, kemungkinan yang masih terbuka, dan variabel/titik mana yang perlu diamati selanjutnya.

## 7. Putaran instrumentasi lanjutan

Jika akar masalah belum terbukti:

1. Gunakan hasil log terbaru untuk memilih titik observasi berikutnya. Jangan mengulang log yang sudah memberikan bukti memadai.
2. Perluas penelusuran hanya ke kode yang masih berkaitan langsung dengan titik yang belum jelas.
3. Tambahkan log secara bertahap pada file relevan yang belum cukup teramati. Jangan menginstrumentasi seluruh repository.
4. Pertahankan log dari putaran sebelumnya agar rangkaian bukti tetap utuh.
5. Jangan menghapus atau mengubah log sebelumnya tanpa izin eksplisit pengguna.
6. Ulangi verifikasi pada Bagian 4, lalu minta pengguna menjalankan ulang skenario dan mengirim hasil log terbaru.
7. Jika titik berikutnya berada pada file native, generated, dependency, atau area yang tidak aman untuk diubah, jangan memaksakan perubahan. Jelaskan keterbatasan dan minta persetujuan bila perlu.
8. Jangan menambah log hanya untuk memperbanyak output. Setiap log baru harus menjawab pertanyaan diagnostik tertentu.

## 8. Larangan perbaikan dan penghentian

- Dilarang memperbaiki akar masalah secara otomatis, walaupun penyebabnya tampak jelas.
- Dilarang mengubah kode selain penambahan log diagnostik yang diperlukan untuk investigasi.
- Dilarang menghapus seluruh log setelah investigasi. Log yang sudah ditambahkan tetap dipertahankan sampai pengguna secara terpisah meminta pembersihan.
- Saat akar masalah terbukti, hentikan instrumentasi dan laporkan temuan. Tunggu instruksi terpisah dari pengguna sebelum melakukan perbaikan.
- Jika bukti tidak dapat diperoleh, jelaskan batasnya. Jangan memaksakan kesimpulan.

## 9. Format laporan setiap putaran

Laporkan secara ringkas:

1. **Status:** belum ditemukan / perlu pengamatan tambahan / akar masalah ditemukan.
2. **Alur yang ditelusuri:** file dan fungsi yang relevan.
3. **Log ditambahkan:** file, lokasi, variabel yang diamati, dan hipotesis yang diuji.
4. **Verifikasi:** pemeriksaan yang dijalankan dan hasilnya; sebutkan error lama yang tidak terkait jika ada.
5. **Instruksi pengamatan:** langkah yang perlu pengguna jalankan dan log yang perlu dikirim.
6. **Kesimpulan sementara:** fakta, interpretasi, dan hal yang belum terbukti dipisahkan dengan jelas.

Jika akar masalah ditemukan, tambahkan:

- **Titik akar masalah:** lokasi/fungsi dan kondisi yang menyebabkan perilaku.
- **Bukti:** urutan log dan bukti kode yang mengonfirmasi.
- **Dampak:** mengapa gejala yang dilaporkan terjadi.
- **Langkah berikutnya:** usulan perbaikan, tanpa menerapkannya.

**Prinsip akhir: telusuri alur berdasarkan kode, amati berdasarkan log, simpulkan berdasarkan bukti, dan jangan memperbaiki kode dalam Mode Debug.**
