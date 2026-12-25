---
description: Tambahkan log.debug secara aman tanpa menimbulkan error atau mengubah perilaku, lalu lanjutkan debugging berdasarkan bukti runtime
agent: code
---

# Tambah Log dengan Aman dan Debugging Berbasis Bukti

## 1. Tujuan dan prinsip

Tambahkan log diagnostik yang membantu menemukan masalah tanpa membuat error, diagnostic, bug, efek samping, atau perubahan perilaku baru.

Prinsip wajib:

1. Kestabilan kode lebih penting daripada jumlah atau kelengkapan log.
2. Tambahkan hanya log yang diperlukan untuk menguji hipotesis atau menelusuri jalur masalah.
3. Penambahan log tidak boleh mengubah logika bisnis, urutan operasi, nilai return, state, lifecycle, timing yang bermakna, maupun efek samping.
4. Jangan menganggap semua variabel harus dicatat. Pilih nilai yang dapat membuktikan sumber masalah, perpindahan data, transformasi, keputusan, operasi, dan hasil.
5. Jika suatu titik tidak dapat diberi log dengan aman, jangan memaksakannya. Jelaskan titik dan alasannya.
6. Akar masalah hanya boleh dinyatakan terbukti berdasarkan bukti runtime yang diberikan pengguna. Source code digunakan untuk memahami alur dan menentukan instrumentasi.
7. Jangan memperbaiki masalah lain yang tidak berkaitan dengan target.

## 2. Tetapkan target

1. Periksa $ARGUMENTS dan konteks percakapan untuk memahami gejala, langkah reproduksi, kondisi awal, dan hasil yang diharapkan.
2. Gunakan informasi yang sudah tersedia; jangan meminta pengguna mengulanginya.
3. Jika target atau kriteria keberhasilan belum jelas dan memengaruhi tindakan, tanyakan satu pertanyaan terpenting lalu tunggu jawaban.
4. Tetapkan hasil yang dapat diamati, misalnya nilai, tampilan, status, penyimpanan, navigasi, atau operasi.
5. Jangan mengubah target tanpa arahan pengguna.

## 3. Batas perubahan dan izin

1. Tahap pertama hanya menambahkan log diagnostik. Jangan memperbaiki logika bisnis sebelum hasil runtime pertama diterima.
2. Batasi perubahan pada file dan alur yang relevan dengan gejala.
3. Setelah bukti runtime cukup menunjukkan penyebab, perbaiki hanya bagian terkait dengan perubahan minimal sesuai mandat command ini.
4. Jangan melakukan refactor, perubahan arsitektur, atau perbaikan masalah terpisah.
5. Jangan menghapus, mengubah, memindahkan, atau merapikan log lama tanpa izin eksplisit.
6. Jangan menghapus log diagnostik dari iterasi sebelumnya selama masih diperlukan dalam investigasi.

## 4. Pahami alur dan logger sebelum mengedit

1. Ikuti instruksi repository, seluruh aturan yang berlaku, dan skill relevan; khusus logging, terapkan \`.agents/skills/global/panduan-log/SKILL.md\`.
2. Periksa implementasi logger, deklarasi tipe, konfigurasi, transport, dan contoh pemakaian aktual. Pastikan \`log.debug\` tersedia dan tipe argumennya sesuai.
3. Telusuri alur dari pemicu hingga hasil yang dikeluhkan. Baca pemanggil, penerima, helper/service, state/store, callback/event, operasi asinkron, pemakai akhir, serta file lain yang memang dilalui.
4. Buat peta alur ringkas: \`sumber → batas perpindahan → transformasi/keputusan → operasi → pemakai → hasil\`.
5. Pilih hanya titik yang diperlukan untuk membedakan hipotesis atau menemukan tahap ketika nilai berubah, hilang, salah cabang, gagal, atau tidak sampai ke pemakai.
6. Jangan memperluas instrumentasi ke fungsi, komponen, cabang, atau variabel yang tidak berkaitan dengan target.

## 5. Pemeriksaan awal sebelum mengedit

1. Periksa status/diff agar perubahan pengguna yang sudah ada tidak tertimpa.
2. Jalankan pemeriksaan statis non-build yang relevan sebelum mengedit jika alat dan lingkungan tersedia. Catat diagnostic yang sudah ada pada file atau cakupan yang akan diperiksa.
3. Gunakan pemeriksaan yang sama setelah penambahan log agar hasilnya dapat dibandingkan.
4. Jika pemeriksaan awal tidak dapat dijalankan, catat keterbatasannya. Jangan mengklaim diagnostic baru atau lama dapat dibedakan secara pasti tanpa baseline.
5. Jangan menjalankan build lokal atau memicu, mengulang, maupun membatalkan GitHub Actions.

## 6. Aturan penambahan log

Semua log diagnostik baru dari command ini wajib menggunakan \`log.debug(...)\` atau padanan debug logger proyek yang telah diverifikasi.

- Jangan menggunakan \`log.track\`, \`log.trace\`, \`log.info\`, \`log.warn\`, \`log.error\`, \`console.*\`, \`print\`, \`debugPrint\`, \`Log.d\`, atau metode lain sebagai pengganti log diagnostik.
- Jangan membuat logger, wrapper, helper, dependency, konfigurasi, atau variabel perantara hanya untuk logging.
- Jika logger tidak menyediakan metode debug yang sesuai, hentikan instrumentasi dan laporkan kendalanya.
- Catat nilai sumber saat diterima bila diperlukan, nilai yang melintasi batas fungsi/lapisan, nilai sebelum dan sesudah transformasi, kondisi yang menentukan cabang, konteks operasi asinkron, hasil operasi, serta nilai yang benar-benar digunakan pemakai akhir.
- Pada batas antarlapisan, catat sisi pengirim dan penerima hanya jika diperlukan untuk memastikan data diteruskan dengan benar.
- Catat variabel yang relevan saja; jangan membuat daftar wajib seluruh variabel lokal, parameter, indeks, atau nilai sementara.
- Untuk objek/array, gunakan variabel utuh (misalnya \`log.debug({ data })\`) bila aman dan didukung logger. Jangan hanya mencatat properti, jumlah, atau panjang sebagai pengganti isi objek.
- Jangan mencatat objek secara utuh jika mengandung rahasia, data pribadi sensitif, referensi melingkar, getter ber-efek-samping, atau nilai yang tidak aman/terlalu besar. Samarkan hanya field sensitif dan pertahankan konteks nonrahasia yang diperlukan. Jika struktur tidak dapat dicatat dengan aman, pilih representasi aman dan jelaskan batasannya.
- Jangan mengevaluasi ulang fungsi, getter, promise, operasi I/O, atau ekspresi yang memiliki efek samping demi logging.
- Jangan membuat variabel perantara hanya untuk log. Jika nilai belum tersedia tanpa mengubah alur, jangan memaksakan pencatatannya.
- Jangan menempatkan log pada ekspresi return, kondisi, JSX/render, dependency hook, getter, atau lokasi lain jika penempatannya dapat mengubah jumlah evaluasi, urutan, lifecycle, atau perilaku.
- Jangan menambahkan log berulang pada render atau loop berfrekuensi tinggi kecuali memang diperlukan untuk menguji masalah dan dampaknya aman.
- Jangan mencatat password, token, API key, secret, cookie, private key, kredensial, header otorisasi, URL bertanda tangan, atau data pribadi sensitif secara mentah.
- Jangan menambahkan \`log.info\`. Log permanen yang sudah ada tetap dipertahankan dan tidak diubah oleh tahap instrumentasi.

Jika tidak ada cara aman untuk mencatat titik tertentu, lewati titik itu dan tuliskan alasannya pada laporan; jangan mengubah kode hanya agar log dapat dipasang.

## 7. Audit wajib setelah menambahkan log

Sebelum meminta pengguna menguji runtime:

1. Periksa diff seluruh file yang diubah.
2. Pastikan perubahan tahap instrumentasi hanya menambahkan log diagnostik dan tidak mengubah logika bisnis.
3. Pastikan setiap log menggunakan logger dan tipe yang benar serta semua variabel berada dalam scope.
4. Pastikan tidak ada variabel baru yang tidak diperlukan, import yang tidak terpakai, cast paksa, \`any\`, suppression, atau perubahan konfigurasi linter.
5. Pastikan tidak ada evaluasi ganda, efek samping, perubahan urutan operasi, perubahan state, atau perubahan lifecycle akibat log.
6. Pastikan data sensitif disamarkan dan log tidak mencetak data yang tidak diperlukan.
7. Pastikan log lama tidak berubah atau terhapus.
8. Jalankan kembali pemeriksaan statis yang sama dengan baseline, pada cakupan yang sama.
9. Bandingkan hasil sebelum dan sesudah. Diagnostic yang sudah ada dan tidak berubah bukan error baru.
10. Jika muncul diagnostic baru yang disebabkan penambahan log, perbaiki bentuk atau lokasi log tersebut atau batalkan log yang tidak aman. Jangan menyembunyikannya dengan suppression, \`any\`, cast paksa, atau perubahan konfigurasi.
11. Ulangi audit dan pemeriksaan sampai tidak ada diagnostic baru yang disebabkan oleh penambahan log.
12. Jika pemeriksaan tidak tersedia/gagal atau baseline tidak ada, laporkan keterbatasan secara eksplisit dan jangan mengklaim tidak ada error baru.

Jangan meminta pengguna menjalankan aplikasi sebelum audit ini selesai atau keterbatasannya dijelaskan.

## 8. Tahap pertama: instrumentasi

1. Tambahkan log minimum yang cukup untuk menguji hipotesis dan membedakan tahap alur yang bermasalah.
2. Jangan mengejar jumlah log atau mencatat semua variabel.
3. Untuk operasi asinkron, catat awal dan hasil operasi jika informasi itu diperlukan untuk mengetahui apakah operasi selesai, gagal, dibatalkan, atau menghasilkan data kosong.
4. Untuk cabang, catat kondisi dan cabang terpilih jika keputusan itu memengaruhi gejala.
5. Untuk transformasi/mutasi, catat nilai sebelum dan sesudah hanya jika diperlukan untuk mengetahui perubahan.
6. Untuk loop, catat iterasi atau kandidat yang relevan saja; hindari log masif yang dapat mengganggu performa atau menenggelamkan informasi penting.
7. Setelah audit statis dan diff lolos, minta pengguna menjalankan skenario dan mengirim log yang relevan secara berurutan.

## 9. Siklus debugging berbasis bukti

Setelah pengguna mengirim log runtime:

1. Periksa urutan, nilai, kondisi, cabang, perubahan state, hasil operasi, callback, exception, dan jalur keluar yang benar-benar tercatat.
2. Hubungkan kesimpulan dengan entri log konkret. Bedakan fakta, dugaan, dan hal yang belum terbukti.
3. Jika log tidak lengkap, terpotong, atau tidak mengamati titik yang diperlukan, jangan menyimpulkan alur tidak berjalan. Tambahkan instrumentasi terarah yang aman dan minta pengujian ulang.
4. Jika log cukup membuktikan penyebab, perbaiki kode terkait dengan perubahan minimal dan tambahkan log verifikasi yang aman.
5. Jika penyebab belum terbukti, jangan mengubah kode secara spekulatif. Persempit hipotesis dengan log tambahan.
6. Setelah setiap perbaikan, perbarui peta alur seperlunya, audit diff, jalankan pemeriksaan non-build, lalu minta pengguna menguji versi terbaru.
7. Gunakan log dari percobaan terbaru untuk menilai kode terbaru. Jangan mencampur log dari versi berbeda tanpa penanda yang jelas.
8. Jika perubahan native memerlukan APK/development build baru, minta pengguna menjalankan workflow GitHub Actions secara manual. Jangan memicu workflow.

## 10. Kriteria selesai

Masalah hanya boleh dinyatakan selesai jika:

1. Log runtime terbaru menunjukkan hasil yang diharapkan.
2. Pengguna menjalankan versi perubahan terbaru pada skenario yang relevan.
3. Pengguna mengonfirmasi perilaku atau hasil yang terlihat sudah sesuai.
4. Tidak ada ketidakpastian penting pada alur yang masih memengaruhi target.

Pemeriksaan statis yang lulus, tidak munculnya exception, atau satu log sukses saja tidak membuktikan masalah selesai.

## 11. Laporan setiap iterasi

Laporkan secara ringkas:

1. Target yang sedang diuji.
2. File dan titik alur yang diberi log atau diperbaiki.
3. Alasan pemilihan log dan titik yang sengaja tidak diinstrumentasikan beserta alasannya.
4. Pemeriksaan awal dan akhir, diagnostic lama/baru, serta keterbatasan yang ada.
5. Apakah log runtime terbaru sudah diterima.
6. Langkah pengujian berikutnya dan keluaran log yang perlu dikirim pengguna.

## 12. Menuntaskan tindakan tool

1. Narasi rencana bukan pelaksanaan. Setelah menyatakan akan membaca, membandingkan, mengedit, atau memeriksa file, panggil tool yang sesuai dan evaluasi hasilnya.
2. Jika hasil pembacaan terpotong, lanjutkan sampai bagian yang diperlukan terbaca lengkap.
3. Jangan mengklaim file telah diedit, disinkronkan, diuji, atau diverifikasi tanpa hasil tool yang membuktikannya.
4. Jangan mengklaim pengujian runtime dilakukan sendiri jika pengguna yang harus menjalankan aplikasi.
5. Jika tool atau akses yang diperlukan tidak tersedia, jelaskan hambatan dan langkah minimum yang diperlukan.

**Prinsip akhir: log harus membantu diagnosis, bukan menjadi sumber masalah baru. Tambahkan sesedikit mungkin log yang aman dan cukup untuk membuktikan alur yang sedang diselidiki.**
