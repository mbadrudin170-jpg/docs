---
description: Tambahkan log debugging menyeluruh dengan log.debug pada setiap titik alur yang relevan
agent: code
---

# Tambah Log Debug Menyeluruh

## 1. Batas perubahan

**Hanya file yang secara eksplisit diizinkan pengguna yang boleh diubah.**

1. Jika pengguna menyebut satu file, hanya file itu yang boleh diubah. Jika beberapa file disebut, hanya file tersebut yang boleh diubah.
2. File lain boleh dibaca untuk menelusuri pemanggil, fungsi yang dipanggil, dependency, state, callback, dan alur eksekusi; membaca bukan izin untuk mengedit.
3. Jangan memperluas perubahan ke file lain. Jika titik alur penting berada di luar daftar file yang diizinkan, jelaskan keterbatasannya dan minta izin sebelum memperluas cakupan.
4. Jika file target belum jelas, tentukan kandidat paling relevan dari gejala dan konfirmasi sebelum mengedit.
5. Jangan menghapus, mengubah, memindahkan, atau merapikan log lama.

## 2. Pemeriksaan sebelum mengedit

1. Identifikasi repository, branch, framework, bahasa, versi SDK, dan logger yang benar-benar digunakan.
2. Baca instruksi repository, README, aturan, command terkait, dan skill relevan. Ikuti `.agents/skills/global/panduan-log/SKILL.md`.
3. Periksa referensi proyek sesuai aturan repository tanpa mengubah isinya.
4. Baca seluruh file yang diizinkan untuk diedit. Telusuri alur dari pemicu awal sampai hasil akhir, termasuk pemanggil dan fungsi yang dipanggil, tanpa mengubah file di luar cakupan.
5. Periksa kondisi awal Git agar perubahan pengguna tidak tertimpa atau dianggap sebagai hasil pekerjaan ini.
6. Buat peta alur eksekusi sebelum memasang log: titik masuk, keputusan, perubahan data/state, pemanggilan operasi, hasil, jalur keluar, dan penanganan error.
7. Tentukan variabel yang memengaruhi keputusan atau hasil. Jangan mulai mengedit sebelum titik-titik penting pada alur target teridentifikasi.

## 3. Satu-satunya metode logging

- **Semua log baru dari command ini wajib menggunakan `log.debug(...)`.**
- Jangan menggunakan `log.track`, `log.trace`, `log.info`, `log.warn`, `log.error`, `console.*`, `print`, `debugPrint`, `Log.d`, atau metode logging lain sebagai pengganti.
- Catat cabang gagal dan exception yang sedang diinvestigasi dengan `log.debug`; jangan mengganti level berdasarkan jenis peristiwa.
- Gunakan logger proyek yang sudah tersedia. Jika logger tidak menyediakan `log.debug`, hentikan penambahan log dan laporkan. Jangan membuat logger, wrapper, dependency, atau pengganti sendiri.
- Command ini hanya membuat log debugging sementara. Kebutuhan log operasional permanen harus dilaporkan terpisah dan mengikuti panduan-log serta aturan repository.
- Gunakan variabel yang benar-benar ada. Satu variabel boleh dicatat langsung; beberapa variabel utamakan object shorthand, misalnya `log.debug({ ssid, daftarKandidat })`.
- Jangan membuat label, metadata, nama properti, atau variabel perantara hanya untuk mempercantik log. Jangan mengganti variabel asli dengan nilai turunan kecuali nilai turunan tersebut memang sudah tersedia dan diperlukan untuk menjelaskan hasil.
- Jangan mencatat rahasia atau seluruh isi objek/payload besar. Pilih nilai yang relevan dan aman.

## 4. Kewajiban logging pada setiap titik alur

**Pasang `log.debug` pada setiap titik eksekusi yang dapat memengaruhi hasil, mengubah state/data, memilih cabang, menghentikan proses, atau membantu menemukan lokasi penyebab masalah. Jangan hanya memasang log di awal dan akhir fungsi. Jangan melewatkan titik penting karena dianggap sudah jelas.**

Cakupan wajib dalam alur yang sedang diinvestigasi:

1. **Masuk fungsi:** setiap fungsi dalam alur yang dapat ditelusuri pada file yang diizinkan harus mencatat bahwa eksekusi benar-benar masuk, beserta parameter/variabel input yang relevan dan aman.
2. **Keputusan dan percabangan:** setiap kondisi `if/else if/else`, `switch/case/default`, operator kondisional, guard, validasi, dan pemilihan fallback harus mencatat nilai yang menentukan keputusan serta cabang yang benar-benar dipilih. Setiap cabang harus memiliki bukti log tersendiri; jangan hanya mencatat kondisi sebelum percabangan jika itu tidak membuktikan cabang mana yang dijalankan.
3. **Jalur keluar:** setiap `return` (termasuk return dini), `throw`, `break`, `continue`, pembatalan, dan kondisi berhenti harus mencatat alasan serta nilai hasil yang relevan sebelum alur keluar.
4. **Perubahan data dan state:** setiap penetapan atau mutasi yang memengaruhi hasil—termasuk setter, store, state, cache, daftar, antrean, nilai aktif, dan data hasil transformasi—harus mencatat nilai relevan sebelum dan sesudah perubahan. Jangan mencatat seluruh data jika ringkasan aman sudah cukup.
5. **Pemanggilan fungsi dan operasi:** catat sebelum dan sesudah pemanggilan fungsi penting, database, storage, jaringan, native module, SDK, atau operasi lain yang dapat gagal atau mengubah hasil. Sertakan argumen aman dan hasil yang relevan.
6. **Asynchronous:** untuk `Future`, `Promise`, `async/await`, dan operasi sejenis, catat penjadwalan/pemanggilan, saat pekerjaan benar-benar dimulai, sebelum menunggu hasil, sesudah berhasil, saat gagal, serta kondisi timeout atau cancellation jika tersedia.
7. **Callback dan event:** catat pendaftaran callback/listener bila relevan, event yang diterima, callback yang benar-benar dijalankan, nilai input event yang aman, hasil pemrosesan, dan cleanup/unsubscribe yang memengaruhi alur.
8. **Loop dan iterasi:** pada setiap iterasi yang dapat memengaruhi hasil, catat indeks/elemen aman, kondisi iterasi, keputusan, dan hasil langkahnya. Catat juga alasan loop selesai atau berhenti melalui `break`, `return`, atau kondisi batas.
9. **Error handling:** setiap jalur `catch` harus mencatat exception dan variabel konteks yang relevan serta cabang penanganan yang dipilih. Catat juga apakah error diteruskan, dipulihkan, diubah menjadi fallback, atau ditelan oleh kode yang sudah ada.
10. **Hasil akhir:** catat hasil yang benar-benar dikembalikan atau keadaan akhir yang membuktikan apakah rangkaian operasi berhasil, gagal, dilewati, atau belum selesai.

Titik-titik di atas berlaku pada setiap fungsi/cabang yang termasuk dalam alur diagnosis dan berada dalam file yang diizinkan. Variabel yang menentukan kondisi, hasil, atau perubahan state wajib dicatat dengan nama dan nilainya. Jangan menambahkan log pada deklarasi atau baris pasif yang tidak memiliki efek, keputusan, perubahan data, atau nilai diagnostik; tetapi jangan melewatkan satu pun titik alur yang memenuhi kriteria tersebut.

Jika ada banyak cabang, buat checklist dari kode dan cocokkan satu per satu dengan log yang ditambahkan. Jangan menganggap satu log di luar percabangan sudah mewakili seluruh cabang.

## 5. Penelusuran alur lintas file

1. Telusuri call chain lintas file seluas yang diperlukan untuk mengetahui siapa memanggil fungsi, data yang diteruskan, dan apa yang memengaruhi hasil.
2. Pasang log hanya pada file yang secara eksplisit diizinkan pengguna.
3. Jika pemanggil, callback, implementasi native, atau operasi penting berada di luar cakupan file yang diizinkan, jangan mengeditnya. Laporkan titik yang belum dapat diberi log dan minta izin jika instrumentasi tambahan diperlukan.
4. Jangan menyimpulkan fungsi tidak dipanggil hanya karena log masuknya tidak muncul. Periksa apakah pemanggil berjalan, callback terdaftar/terpanggil, pekerjaan masuk antrean, atau operasi masih menunggu.
5. Untuk alur asynchronous, bedakan pemanggilan, penjadwalan, mulai, hasil, selesai, timeout, cancellation, dan error. Jangan menggabungkan semuanya menjadi satu penanda umum.

## 6. Penyesuaian teknologi

- Verifikasi API logger dari source code, deklarasi tipe, dan dokumentasi versi proyek.
- Gunakan hanya `log.debug` jika API tersebut benar-benar tersedia pada bahasa dan lingkungan target.
- Jangan mengganti `log.debug` dengan API khusus framework/bahasa ketika tidak tersedia. Hentikan penambahan dan laporkan kendalanya.
- Untuk Flutter/Dart, TypeScript/JavaScript, Kotlin/Java, atau teknologi lain, jangan mencampur API logger antarbahasa. Nama `log.debug` harus merupakan API yang benar-benar disediakan logger proyek.
- Jangan mengubah kode bisnis, kondisi, urutan operasi, nilai return, penanganan exception, timing, atau perilaku asynchronous demi memasang log.

## 7. Keamanan data

- Jangan mencatat password, token, API key, secret, cookie, private key, isi `.env`, kredensial, data autentikasi, atau data pribadi mentah.
- Samarkan nilai sensitif. Jangan menganggap stack trace atau pesan exception otomatis aman; periksa kemungkinan rahasia di dalamnya.
- Hindari mencetak seluruh objek, array, antrean, daftar hasil, atau payload besar. Catat variabel dan bagian minimum yang dapat menjelaskan alur.
- Jika nilai yang dibutuhkan bersifat sensitif dan tidak dapat disamarkan tanpa menghilangkan makna diagnosis, jangan catat nilainya; jelaskan keterbatasannya.

## 8. Verifikasi kelengkapan

Sebelum menyatakan selesai:

1. Baca ulang seluruh diff dan setiap pemanggilan logger baru.
2. Pastikan semua log baru hanya menggunakan `log.debug`; tidak boleh ada level atau metode logging lain.
3. Cocokkan kode dengan peta alur: setiap fungsi penting, percabangan, cabang hasil, mutasi state/data, operasi, async, callback/event, iterasi yang relevan, jalur keluar, dan penanganan error harus memiliki log pada titiknya.
4. Pastikan nilai yang dicatat benar-benar tersedia dalam scope, nama variabel benar, tipe/nullability sesuai, dan tidak ada evaluasi ganda atau efek samping tambahan.
5. Pastikan log tidak mengubah urutan operasi, hasil, timing, alur, maupun perilaku aplikasi.
6. Jalankan pemeriksaan non-build yang relevan dan tersedia pada target sesempit mungkin. Jangan memasang dependency atau mengubah konfigurasi hanya demi pemeriksaan.
7. Jangan menjalankan build lokal atau memicu GitHub Actions.
8. Jika tool atau pemeriksaan tidak tersedia/gagal, laporkan hasil sebenarnya. Jangan mengklaim validasi berhasil.
9. Pastikan hanya file yang diizinkan pengguna yang berubah. Jangan memulihkan perubahan pengguna yang sudah ada tanpa izin.
10. Jika masih ada titik alur yang belum diberi log karena berada di luar cakupan, tidak aman dicatat, atau tidak dapat diakses, sebutkan secara spesifik. Jangan mengklaim seluruh alur sudah terinstrumentasi.

## 9. Laporan

Laporkan secara ringkas tetapi jelas:

1. File yang diizinkan dan file yang benar-benar diubah.
2. Fungsi/alur yang ditelusuri dan titik-titik yang diberi log.
3. Variabel atau state penting yang dicatat.
4. Titik yang belum dapat diberi log dan alasannya.
5. Pemeriksaan yang dijalankan beserta hasilnya.
6. Tegaskan bahwa semua log baru menggunakan `log.debug` dan tidak ada build lokal atau pemicuan workflow.

**Prinsip akhir: instrumentasikan setiap titik alur yang memengaruhi hasil agar penyebab masalah dapat ditelusuri, tetapi ubah hanya file yang diizinkan dan jangan mengubah perilaku aplikasi.**
