---
description: Tambahkan log debugging terarah hanya dengan log.debug pada file yang diizinkan pengguna
agent: code
---

# Tambah Log Debug

## 1. Batas perubahan

**Hanya file yang secara eksplisit diizinkan pengguna yang boleh diubah.**

1. Jika pengguna menyebut file, tambahkan log hanya pada file tersebut.
2. File lain boleh dibaca untuk memahami pemanggil, dependency, state, callback, dan alur eksekusi; membaca bukan izin untuk mengedit.
3. Jangan memperluas cakupan ke file lain. Jika titik diagnostik berada di luar cakupan, jelaskan keterbatasannya dan minta izin.
4. Jika file target belum jelas, tentukan kandidat paling relevan dari gejala dan konfirmasi sebelum mengedit.
5. Jangan menghapus, mengubah, memindahkan, atau merapikan log lama.

## 2. Pemeriksaan sebelum mengedit

1. Identifikasi repository, branch, framework, bahasa, versi SDK, dan logger yang benar-benar digunakan.
2. Baca instruksi repository, README, aturan, dan skill relevan. Ikuti `.agents/skills/global/panduan-log/SKILL.md`.
3. Periksa referensi proyek sesuai aturan repository tanpa mengubah isinya.
4. Baca seluruh file yang diizinkan dan telusuri alur terkait sampai pertanyaan diagnostik jelas.
5. Periksa kondisi awal perubahan Git agar perubahan pengguna tidak tertimpa.
6. Tentukan variabel dan titik log minimum yang dapat membuktikan atau membantah dugaan. Jangan menambah log hanya karena menemukan fungsi.

## 3. Satu-satunya metode logging

- **Semua log baru dari command ini wajib menggunakan `log.debug(...)`. Tidak boleh menggunakan metode logging lain.**
- Larangan ini termasuk `log.track`, `log.trace`, `log.info`, `log.warn`, `log.error`, `console.*`, `print`, `debugPrint`, `Log.d`, dan metode setara.
- Catat informasi error yang sedang diinvestigasi melalui `log.debug`; jangan mengganti level berdasarkan jenis peristiwa.
- Gunakan logger proyek yang sudah tersedia. Jika logger tidak menyediakan `log.debug`, hentikan penambahan log dan laporkan kendalanya. Jangan membuat logger, wrapper, dependency, atau pengganti sendiri.
- Command ini hanya untuk log debugging sementara. Kebutuhan log operasional permanen harus dilaporkan terpisah dan mengikuti panduan-log serta aturan repository; jangan menambahkan level lain melalui command ini.
- Gunakan variabel yang benar-benar ada. Satu variabel boleh dicatat langsung; beberapa variabel utamakan object shorthand, misalnya `log.debug({ ssid, daftarKandidat })`.
- Jangan membuat label, metadata, nama properti, atau nilai turunan hanya untuk mempercantik log. Jangan membuat variabel perantara jika tidak diperlukan.
- Jangan mencatat semua parameter atau variabel secara otomatis. Pilih hanya nilai yang menjawab pertanyaan diagnostik.
- Jangan mengevaluasi fungsi atau ekspresi berefek samping lebih dari sekali demi logging.

## 4. Penempatan log

Tambahkan log hanya pada titik yang diperlukan untuk membedakan alur, misalnya:

- fungsi benar-benar mulai dijalankan;
- kondisi atau cabang keputusan yang menentukan hasil;
- sebelum dan sesudah operasi asynchronous atau I/O yang sedang diselidiki;
- hasil operasi, kondisi berhenti, atau alasan langkah dilewati;
- exception yang tertangkap pada batas penanganan yang tepat.

Jangan menambahkan log pada setiap fungsi, render, perubahan state, iterasi, atau baris kode. Hindari log berulang yang tidak memberi bukti baru.

Untuk operasi asynchronous, bedakan pemanggilan, callback diterima, eksekusi dimulai, hasil `await`, penyelesaian, timeout, dan pembatalan bila relevan. Jangan menyimpulkan fungsi tidak dipanggil hanya karena log awal tidak muncul; telusuri pemanggil dan antrean eksekusinya.

## 5. Penyesuaian teknologi

- Identifikasi API logger dari kode, deklarasi tipe, dan dokumentasi versi proyek.
- Gunakan `log.debug` hanya jika API tersebut benar-benar tersedia pada bahasa dan lingkungan target.
- Jangan mengganti `log.debug` dengan API khusus framework atau bahasa lain ketika tidak tersedia; berhenti dan laporkan.
- Untuk Promise, Future, callback, event, Stream, timer, lifecycle, atau state management, pilih titik log sesuai alur aktual dan file yang diizinkan.
- Jangan mengubah kode bisnis, kondisi, urutan operasi, nilai return, penanganan exception, timing, atau perilaku asynchronous hanya demi menambah log.

## 6. Keamanan data

- Jangan mencatat password, token, API key, secret, cookie, private key, isi `.env`, kredensial, atau data pribadi mentah.
- Samarkan nilai sensitif; pertahankan nama variabel hanya bila aman dan diperlukan.
- Hindari mencetak seluruh objek, array, payload besar, atau isi scope. Catat nilai minimum yang relevan.
- Pastikan pesan exception atau stack trace tidak membocorkan rahasia sebelum dicatat.

## 7. Verifikasi

1. Periksa setiap pemanggilan baru dan pastikan semuanya hanya `log.debug`.
2. Pastikan API dan argumen valid, variabel berada dalam scope, tipe/nullability benar, dan import yang diperlukan tersedia pada file yang diizinkan.
3. Pastikan log tidak mengubah alur, hasil, efek samping, atau perilaku asynchronous.
4. Jalankan pemeriksaan non-build yang relevan dan tersedia pada target sekecil mungkin. Jangan memasang dependency atau mengubah konfigurasi hanya demi pemeriksaan.
5. Jangan menjalankan build lokal atau memicu GitHub Actions.
6. Jika pemeriksaan tidak tersedia atau gagal, laporkan hasil sebenarnya. Jangan mengklaim validasi berhasil.
7. Audit diff dan pastikan tidak ada file di luar cakupan yang diubah. Jangan memulihkan perubahan pengguna yang sudah ada tanpa izin.

## 8. Laporan

Laporkan secara ringkas:

1. File yang diizinkan dan file yang benar-benar diubah.
2. Lokasi log serta variabel yang dicatat.
3. Pertanyaan diagnostik yang dijawab.
4. Pemeriksaan yang dijalankan dan hasilnya.
5. Keterbatasan, termasuk titik diagnostik di luar cakupan.
6. Tegaskan bahwa tidak ada build lokal atau pemicuan workflow.

**Prinsip akhir: tambahkan hanya log.debug yang diperlukan, pada file yang diizinkan, tanpa mengubah perilaku aplikasi.**
