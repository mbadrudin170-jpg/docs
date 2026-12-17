---
description: Tambahkan log.debug dan perbaiki masalah berulang kali berdasarkan bukti runtime sampai hasil sesuai
agent: code
---

# Debugging Berulang Sampai Hasil Sesuai

## 1. Tujuan dan prinsip utama

Command ini menjalankan investigasi dan perbaikan secara bertahap sampai hasil yang diminta pengguna benar-benar tercapai. **Jangan berhenti setelah satu kali memasang log, satu kali menemukan dugaan, atau satu kali mengubah kode.**

1. Akar masalah hanya boleh ditetapkan berdasarkan hasil log runtime yang benar-benar dikirim pengguna. Pembacaan source code hanya untuk memahami alur, menentukan titik instrumentasi, dan menerapkan perbaikan yang sudah didukung bukti runtime.
2. Tahap pertama wajib memasang log diagnostik terlebih dahulu tanpa mengubah logika kode bisnis. Setelah hasil log pertama diterima, lanjutkan ke investigasi dan perbaikan berdasarkan bukti.
3. Ketika hasil log menunjukkan bagian yang mencurigakan, telusuri bukti tersebut. Jika penyebab sudah cukup terbukti, langsung perbaiki kode pada bagian terkait dan tambahkan log.debug untuk memverifikasi perbaikan. Jangan meminta persetujuan ulang untuk perbaikan yang masih berada dalam ruang lingkup masalah dan hasil yang diminta pengguna pada command ini.
4. Jika log baru menunjukkan kejanggalan tetapi belum cukup membuktikan penyebab, jangan menebak atau mengubah kode secara spekulatif. Tambahkan log yang lebih terarah untuk memastikan titik tersebut, lalu minta pengguna menjalankan skenario lagi.
5. Setiap perbaikan harus disertai log verifikasi pada jalur yang diperbaiki. Log tersebut harus membantu membuktikan nilai sebelum/sesudah perubahan, cabang yang dipilih, hasil operasi, dan apakah hasil yang diharapkan tercapai.
6. **Ulangi siklus baca log → telusuri bukti → perbaiki bila terbukti → tambah log verifikasi → minta pengujian runtime sampai hasil yang diinginkan tercapai.** Tidak ada batas percobaan buatan.
7. Jangan menyatakan masalah selesai hanya karena kode terlihat benar, tidak ada exception, satu pengujian statis lulus, atau satu log sukses muncul. Hasil runtime dan konfirmasi pengguna tetap menjadi dasar penyelesaian.
8. Command ini tidak boleh memperbaiki masalah lain yang tidak berkaitan dengan target. Jika ditemukan masalah terpisah, laporkan sebagai temuan terpisah dan jangan memperluas perubahan tanpa arahan pengguna.

## 2. Tetapkan target hasil

1. Periksa argumen $ARGUMENTS dan konteks percakapan untuk mendapatkan gejala, langkah reproduksi, kondisi awal, dan hasil yang diinginkan pengguna.
2. Gunakan informasi yang sudah diberikan; jangan meminta pengguna mengulanginya.
3. Jika hasil akhir atau kondisi keberhasilan belum cukup jelas untuk diuji, tanyakan satu pertanyaan paling penting, lalu tunggu jawaban.
4. Catat kriteria keberhasilan yang dapat diamati, misalnya nilai hasil, perubahan tampilan, status koneksi, penyimpanan data, navigasi, atau operasi yang harus berhasil.
5. Jangan mengubah arti target di tengah investigasi. Bila pengguna mengubah hasil yang diinginkan, gunakan target terbaru dan sesuaikan pengujian berikutnya.

## 3. Batas perubahan dan izin perbaikan

1. Jika pengguna membatasi file yang boleh diubah, patuhi batas tersebut pada tahap instrumentasi maupun perbaikan.
2. Jika tidak ada batas file, pilih file berdasarkan alur yang benar-benar berkaitan dengan gejala. File lain boleh dibaca untuk menelusuri alur, tetapi hanya file yang diperlukan yang boleh diubah.
3. Tahap pertama hanya menambahkan log diagnostik. Jangan memperbaiki kode bisnis sebelum hasil log runtime pertama diterima.
4. Setelah hasil log menunjukkan penyebab yang cukup terbukti, pengguna telah memberi mandat melalui penggunaan command ini untuk memperbaiki kode yang terkait dengan target. Jangan meminta persetujuan ulang untuk setiap perbaikan dalam ruang lingkup tersebut.
5. Perbaiki penyebab yang didukung bukti dengan perubahan sekecil mungkin. Jangan melakukan refactor, perombakan arsitektur, perubahan fitur, atau perbaikan masalah lain yang tidak diperlukan untuk mencapai target.
6. Jangan mengubah kode hanya berdasarkan dugaan statis. Jika bukti runtime belum cukup, tambahkan log untuk mempersempit penyelidikan.
7. Pertahankan perilaku yang tidak berkaitan dengan bug. Jangan mengubah kontrak API, urutan operasi, state, nilai return, penanganan error, konfigurasi, atau alur lain kecuali perubahan tersebut terbukti diperlukan oleh perbaikan.
8. Jangan menghapus, mengubah, memindahkan, atau merapikan log lama tanpa izin eksplisit pengguna. Jangan menghapus log diagnostik dari iterasi sebelumnya selama siklus masih berjalan.

## 4. Penelusuran alur dan inventaris variabel

1. Ikuti instruksi repository, README, seluruh aturan yang berlaku, serta skill yang relevan. Terapkan skill global panduan-log.
2. Periksa framework, bahasa, logger, konfigurasi, transport, dan API logger yang benar-benar digunakan.
3. Baca file kandidat secara utuh dan telusuri alur dari pemicu hingga hasil yang dikeluhkan. Periksa pemanggil, fungsi yang dipanggil, perpindahan data, state, callback/event, operasi asinkron, native module, dan jalur keluar sejauh relevan.
4. Susun peta alur instrumentasi. Peta ini hanya menunjukkan lokasi yang harus diamati, bukan bukti bahwa alur tersebut benar-benar dijalankan saat runtime.
5. **Buat inventaris lengkap semua variabel dalam alur yang dipantau.** Cakup seluruh parameter dan argumen, variabel lokal dan konstanta, nilai perantara dan hasil perhitungan, hasil destructuring, properti state/store/ref yang dibaca atau diubah, nilai return dan hasil operasi, argumen callback/event, variabel exception, kondisi boolean/guard, serta indeks, kandidat, akumulator, dan variabel sementara dalam iterasi.
6. Telusuri setiap variabel sejak pertama diterima/dibuat, diteruskan, dihitung, diuji, diubah, dipakai sebagai argumen, hingga dikembalikan. Catat nama variabel dan titik kemunculannya dalam inventaris.
7. Jangan menghilangkan variabel dari inventaris hanya karena AI menilai nilainya tidak penting, mudah ditebak, atau tidak akan memengaruhi hasil. Variabel hanya boleh dikeluarkan jika terbukti berada di luar alur masalah, dan alasan pengecualiannya harus dicatat.
8. Saat perbaikan menambahkan, menghapus, atau mengubah alur variabel, perbarui inventaris untuk bagian yang berubah sebelum memasang log verifikasi.

## 4A. Wajib menelusuri dan mencatat data dari sumber sampai seluruh pemakai yang relevan

1. **Instrumentasi wajib mengikuti perjalanan data secara utuh, bukan hanya fungsi yang menampilkan gejala.** Mulai dari sumber asli data hingga setiap pemakai yang relevan dengan masalah.
2. Identifikasi sumber data sebenarnya, misalnya parameter API, hasil database, props, input pengguna, event native, respons jaringan, state/store, cache, atau nilai konfigurasi. Tambahkan `log.debug` saat nilai pertama kali diterima atau dibuat.
3. Telusuri setiap jalur perantara yang meneruskan atau mengubah data: pemanggil dan penerima fungsi, argumen dan parameter, return value, destructuring, pemetaan/filtering, normalisasi, validasi, konversi tipe, state/store/ref, cache, callback, event, antrean, operasi asinkron, serta batas TypeScript–native bila terlibat.
4. Pada setiap batas perpindahan, catat nilai yang dikirim oleh sisi sumber dan nilai yang benar-benar diterima sisi tujuan. Pada setiap transformasi atau mutasi, catat nilai sebelum dan sesudahnya. Dengan demikian, perubahan atau kehilangan nilai dapat dilokalisasi pada satu batas atau tahap tertentu.
5. Lanjutkan penelusuran sampai ke pemakai akhir yang relevan: kondisi/guard, perhitungan, rendering komponen, operasi penyimpanan, permintaan jaringan, navigasi, pemanggilan native, atau efek samping lain. Tambahkan log tepat sebelum data digunakan dan catat hasil operasi setelahnya bila tersedia.
6. Jika satu sumber mengalir ke beberapa cabang atau pemakai yang mungkin memengaruhi gejala, telusuri dan instrumentasikan setiap cabang/pemakai tersebut. Jangan berhenti pada pemakai pertama. Jangan memperluas ke cabang yang terbukti tidak berkaitan dengan target; catat alasan pengecualiannya pada peta alur.
7. Untuk alur balik, catat hasil yang dikembalikan atau dipancarkan oleh operasi, penerima hasil tersebut, setiap transformasi berikutnya, dan pemakai akhirnya sampai hasil yang diminta dapat diamati.
8. Pertahankan identitas penelusuran yang konsisten antar-log bila diperlukan untuk membedakan beberapa eksekusi atau item data. Gunakan ID yang sudah tersedia jika ada; buat penanda diagnostik baru hanya bila benar-benar diperlukan dan tidak mengubah perilaku bisnis.
9. Buat peta alur eksplisit dengan urutan `sumber → perantara/batas → transformasi → cabang → pemakai akhir → hasil`. Cocokkan setiap simpul dan panah yang relevan dengan titik `log.debug`; jangan menganggap pencatatan di sumber dan pemakai akhir saja cukup jika ada tahap perantara yang belum teramati.
10. Jika sumber atau pemakai berada di file lain, baca dan telusuri file tersebut juga. Jangan membatasi instrumentasi pada file yang pertama kali disebut pengguna apabila aliran data melintasi beberapa file atau lapisan.
11. Setelah setiap perubahan kode pada iterasi berikutnya, perbarui peta alur karena perbaikan dapat mengubah jalur data, lalu pastikan log verifikasi tetap mengikuti data dari sumber sampai pemakai akhir.
12. Terapkan seluruh aturan inventaris variabel dan penyamaran data sensitif pada setiap titik alur. Nilai rahasia tidak boleh dicatat mentah meskipun berpindah melalui banyak lapisan.

## 5. Tahap pertama — pasang log sebelum perbaikan

**Pada pemanggilan awal, tambahkan log diagnostik terlebih dahulu dan jangan mengubah logika kode bisnis.**

Semua log diagnostik baru dari command ini wajib menggunakan **log.debug(...)**.

- Jangan menggunakan log.track, log.trace, log.info, log.warn, log.error, console.*, print, debugPrint, Log.d, atau metode logging lain sebagai pengganti log diagnostik.
- Gunakan logger proyek yang sudah tersedia. Jika logger tidak menyediakan log.debug, hentikan pemasangan log dan laporkan kendalanya. Jangan membuat logger, wrapper, dependency, atau pengganti sendiri.
- Pasang log pada titik masuk, perpindahan data, keputusan, perubahan state, batas operasi, callback/event, loop, jalur error/return, dan hasil akhir yang berkaitan dengan gejala.
- Catat input aman saat fungsi menerima nilai, nilai kondisi sebelum cabang, cabang yang dipilih, konteks sebelum dan hasil sesudah operasi, serta hasil akhir proses.
- Untuk operasi asinkron, bedakan pemanggilan, mulai, berhasil, gagal, timeout, dan pembatalan jika status tersebut tersedia.
- Untuk loop, catat indeks, kandidat, akumulator, kondisi, variabel sementara, dan hasil setiap iterasi yang relevan. Jangan melewatkan variabel iterasi hanya karena jumlah iterasinya banyak.
- Jangan memasang log pada seluruh aplikasi atau fungsi yang tidak berhubungan dengan gejala. Namun, jangan mengurangi variabel yang wajib dicatat di dalam alur yang sudah dipilih.
- Setelah log awal selesai, audit inventaris variabel, lalu minta pengguna menjalankan skenario dan mengirim hasil log secara utuh serta berurutan.

## 6. Aturan pencatatan variabel dan keamanan

1. **Setiap variabel dalam inventaris wajib tercatat melalui satu atau lebih pemanggilan log.debug(...).** Setiap nama variabel harus muncul bersama nilainya atau representasi aman.
2. Catat parameter dan argumen saat diterima; variabel lokal, konstanta, serta nilai turunan saat pertama tersedia; nilai sebelum dan sesudah perubahan; nilai saat dipakai dalam kondisi atau operasi; serta nilai pada batas fungsi/callback dan jalur keluar yang relevan.
3. Variabel yang tidak berubah tidak perlu dicetak berulang tanpa alasan, tetapi tetap wajib memiliki catatan. Catat kembali setiap kali nilainya berubah atau memengaruhi keputusan maupun hasil.
4. Pada fungsi penerima, catat nilai yang benar-benar diterima agar perubahan antar-batas fungsi terlihat.
5. Gunakan object shorthand untuk mengelompokkan variabel yang tersedia, misalnya `log.debug({ apk, daftarApk })`. Jika variabel banyak, buat beberapa pemanggilan log agar semua variabel dan nilainya tercatat.
6. **Untuk objek, array, dan koleksi, catat variabel aslinya secara utuh.** Contoh yang benar: `log.debug({ apk })` dan `log.debug({ daftarApk })`. Jangan menggantinya dengan satu properti seperti `log.debug({ namaApk: apk.nama })`, hanya panjang seperti `log.debug({ jumlahApk: apk.length })`, atau beberapa properti pilihan. `apk.nama`, `apk.id`, `apk.length`, jumlah, tipe, dan status kosong hanya boleh menjadi informasi tambahan; semuanya tidak boleh menggantikan `apk` atau `daftarApk` secara utuh.
7. Jika objek/array terlalu besar hingga output logger terpotong, bagi pencatatan menjadi beberapa bagian yang saling melengkapi. Pastikan seluruh item dan seluruh field nonrahasia tercatat; jangan melewatkan bagian data dan jangan hanya mencatat panjang/jumlahnya. Jika logger meringkas objek bersarang secara otomatis, gunakan representasi aman yang mempertahankan seluruh struktur data.
8. Password, token, API key, secret, cookie, private key, isi .env, kredensial, data autentikasi, dan data pribadi sensitif tidak boleh dicatat mentah. Pada objek yang berisi campuran data biasa dan rahasia, samarkan hanya nilai rahasia dan pertahankan seluruh field nonrahasia. Jangan mengganti seluruh objek dengan ringkasan jika hanya sebagian field yang sensitif.
8. Jangan membuat label, metadata, helper, atau variabel perantara yang tidak diperlukan. Variabel debugging hanya boleh dibuat bila diperlukan untuk menangkap nilai dan tidak mengubah perilaku bisnis.
9. Jangan mengevaluasi ulang fungsi, getter, atau operasi yang memiliki efek samping hanya untuk logging. Gunakan nilai yang sudah diterima atau dihitung.
10. Jangan mengubah urutan operasi, timing, hasil, state, atau penanganan error demi memasang log.

## 7. Audit setelah setiap perubahan

Setelah penambahan log maupun perbaikan kode, lakukan audit berikut sebelum meminta pengujian runtime:

1. Pastikan semua log diagnostik baru hanya menggunakan log.debug.
2. Cocokkan inventaris variabel satu per satu dengan pemanggilan log.debug; jangan ada variabel relevan yang terlewat.
3. Untuk variabel yang berubah, pastikan nilai sebelum dan sesudah perubahan tercatat.
4. Untuk data sensitif, pastikan hanya representasi tersamarkan yang dicatat.
5. Pastikan titik masuk, perpindahan data, kondisi, cabang, state, operasi, callback, loop, jalur keluar, dan hasil yang diperlukan tercakup.
6. Pastikan semua variabel berada dalam scope yang benar, tipe/nullability sesuai, tidak ada evaluasi ganda, dan logging tidak menambah efek samping.
7. Periksa diff untuk memastikan perubahan kode hanya memperbaiki masalah yang terbukti dan tidak mengubah bagian yang tidak berkaitan.
8. Pastikan log lama tidak diubah atau dihapus.
9. Jalankan pemeriksaan non-build yang relevan dan aman pada file yang diubah. Jangan memasang dependency atau mengubah konfigurasi hanya demi pemeriksaan.
10. Jangan menjalankan build aplikasi secara lokal dan jangan memicu, mengulang, atau membatalkan GitHub Actions.

## 8. Siklus pengujian runtime

1. Setelah satu tahap instrumentasi atau perbaikan selesai, laporkan file dan titik alur yang diubah, pemeriksaan non-build yang dilakukan, serta langkah reproduksi yang harus dijalankan pengguna.
2. Minta pengguna menjalankan skenario dengan versi aplikasi yang memuat perubahan terbaru, lalu kirim hasil log.debug lengkap dan berurutan, termasuk bagian sebelum dan sesudah gejala.
3. Jangan meminta hanya potongan log yang mendukung dugaan tertentu. Minta rentang yang cukup untuk menilai input, keputusan, operasi, dan hasil.
4. Setelah meminta log runtime, berhenti dan tunggu hasil pengguna. Lanjutkan siklus pada giliran berikutnya setelah hasil tersebut diterima; jangan mengklaim sudah menguji aplikasi sendiri.
5. Jika perubahan menyentuh kode native atau memerlukan artefak aplikasi baru, jelaskan bahwa pengguna perlu menjalankan workflow GitHub Actions secara manual dan memasang artefak terbaru. Jangan menjalankan atau memicu workflow itu.
6. Gunakan hanya log dari percobaan terbaru untuk membuktikan perilaku versi kode terbaru. Jangan mencampur log lama dengan log setelah perbaikan tanpa membedakan versinya.

## 9. Analisis bukti dan keputusan per iterasi

Setiap kali pengguna mengirim hasil log:

1. Periksa urutan waktu, nilai variabel, kondisi, cabang, perubahan state, hasil operasi, callback, exception, dan jalur keluar yang benar-benar tercatat.
2. Gunakan hasil log runtime yang dikirim pengguna sebagai dasar untuk menetapkan apa yang benar-benar terjadi. Source code boleh digunakan untuk memahami dan memperbaiki bagian yang dibuktikan log, bukan untuk menggantikan bukti runtime.
3. Hubungkan setiap kesimpulan dengan entri log konkret. Bedakan fakta yang terlihat dari hal yang belum terbukti.
4. Jika log kosong, terpotong, tidak berurutan, atau tidak mencakup titik yang diperlukan, jangan menyimpulkan bahwa fungsi tidak berjalan. Periksa konfigurasi logger dan kelengkapan instrumentasi; tambahkan log lanjutan yang tepat dan minta percobaan ulang.
5. **Jika log membuktikan nilai, cabang, perpindahan data, operasi, atau hasil yang menyimpang dari target dan cukup menunjukkan penyebabnya, langsung perbaiki kode terkait pada giliran yang sama.** Jangan berhenti hanya dengan laporan diagnosis.
6. Jika ditemukan bagian mencurigakan tetapi penyebab spesifik belum terbukti, tambahkan log yang lebih terfokus pada bagian tersebut. Jangan melakukan perubahan spekulatif hanya berdasarkan dugaan.
7. Setelah setiap perbaikan, tambahkan log.debug untuk mengamati bagian yang diperbaiki dan hasilnya. Perbarui inventaris variabel, audit log, jalankan pemeriksaan non-build, lalu minta pengguna menguji versi terbaru.
8. Jika hasil terbaru masih tidak sesuai target, lanjutkan ke iterasi berikutnya. Pertahankan bukti dan perubahan sebelumnya yang masih relevan; jangan mengulang pekerjaan dari awal tanpa alasan.
9. Jika log menunjukkan perbaikan berhasil tetapi pengguna melaporkan hasil yang terlihat masih salah, anggap masalah belum selesai. Cari bagian alur yang belum teramati, tambahkan log, dan lanjutkan.
10. Jika log membuktikan jalur yang diharapkan berjalan tetapi target belum tercapai, petakan tahap sesudah titik tersebut dan lanjutkan instrumentasi ke tahap itu.

## 10. Kriteria berhenti dan menyatakan selesai

Command hanya boleh menyatakan masalah selesai jika seluruh kondisi berikut terpenuhi:

1. Hasil log runtime terbaru menunjukkan alur yang diperbaiki mencapai hasil yang diharapkan tanpa penyimpangan yang masih berkaitan dengan masalah.
2. Pengguna telah menjalankan versi perubahan terbaru pada skenario nyata yang memunculkan masalah.
3. Pengguna mengonfirmasi bahwa hasil yang terlihat atau perilaku aplikasi sudah sesuai target.
4. Tidak ada bagian alur penting yang masih belum terbukti. Jika masih ada ketidakpastian yang berpengaruh terhadap hasil, lanjutkan instrumentasi dan pengujian.

Jangan menghentikan siklus hanya karena satu perbaikan selesai, log error tidak muncul, pemeriksaan statis lulus, atau command sudah mencapai satu iterasi. Jika target belum tercapai, teruskan siklus. Jika pekerjaan terhalang oleh akses, batas file, kebutuhan tindakan pengguna, atau bukti yang belum tersedia, jelaskan hambatan spesifik dan tindakan yang diperlukan; jangan menyebut masalah selesai.

## 12. Wajib menuntaskan tindakan tool, bukan hanya mengumumkannya

1. **Narasi rencana bukan pelaksanaan.** Kalimat seperti “saya akan membaca file”, “saya periksa secara paralel”, atau “saya akan membandingkan” tidak dihitung sebagai tindakan. Setelah menyatakan tindakan tersebut, langsung panggil tool yang sesuai pada giliran yang sama.
2. Jika perlu membaca beberapa file, panggil tool pembacaan untuk seluruh file yang diperlukan. Jika dilakukan paralel, tunggu seluruh pemanggilan selesai, lalu periksa hasil masing-masing sebelum melanjutkan.
3. Jangan berhenti atau mengakhiri giliran tepat setelah menyampaikan narasi proses, menyiapkan daftar file, atau mengumumkan bahwa tool sedang/akan dipanggil. Lanjutkan pekerjaan setelah hasil tool diterima.
4. Setelah tool mengembalikan hasil, baca dan evaluasi hasilnya. Jika hasil terpotong, lanjutkan pembacaan dari bagian yang belum diterima. Jika sebagian pemanggilan gagal, tampilkan error sebenarnya dan gunakan metode alternatif yang tersedia; jangan menganggap file telah terbaca.
5. Jangan menyebut file telah dibaca, dibandingkan, diedit, atau diverifikasi sebelum hasil tool yang membuktikannya benar-benar diterima dan diperiksa.
6. Lanjutkan rangkaian tindakan yang sudah disetujui sampai mencapai titik yang memang membutuhkan tindakan pengguna, misalnya menjalankan aplikasi dan mengirim log runtime, atau sampai hambatan tool/akses yang nyata ditemukan. Pada titik itu, jelaskan secara spesifik tindakan pengguna atau akses yang diperlukan.
7. Jika tool yang diperlukan tidak tersedia, gagal, atau membutuhkan izin yang belum diberikan, jangan berpura-pura melanjutkan. Laporkan nama tindakan yang terhambat, error atau keterbatasan yang terlihat, serta langkah minimum untuk membuka hambatan.
8. Setiap jawaban progres harus memuat hasil nyata yang sudah diperoleh atau hambatan spesifik. Jangan mengirim jawaban yang hanya mengulang rencana tanpa hasil atau tindakan berikutnya.

## 11. Format laporan setiap iterasi

Setelah instrumentasi atau perbaikan, laporkan secara ringkas:

1. Target hasil yang sedang diuji.
2. Bukti log runtime terbaru yang menjadi dasar tindakan, atau nyatakan bahwa hasil runtime belum diterima.
3. File/fungsi/titik alur yang diberi log atau diperbaiki.
4. Variabel dalam inventaris yang telah tercatat dan representasi aman untuk data sensitif; sebutkan pengecualian beserta alasan.
5. Pemeriksaan non-build dan hasilnya.
6. Langkah pengujian berikutnya dan jenis keluaran log yang perlu dikirim pengguna.

Setelah target terbukti tercapai dan dikonfirmasi pengguna, rangkum penyebab berdasarkan log, perubahan perbaikan, hasil pengujian, serta log diagnostik yang masih perlu dipertahankan. Jangan menghapus log tanpa izin.

**Prinsip akhir: tahap pertama memasang log tanpa mengubah logika; bukti runtime menentukan bagian yang perlu diperbaiki; setiap perbaikan disertai log verifikasi; siklus diulang sampai hasil yang diminta pengguna benar-benar tercapai.**
