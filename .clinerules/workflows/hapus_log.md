---
description: Hapus seluruh log.debug sementara dari alur investigasi yang ditentukan pengguna
agent: code
---

# Hapus Log Debug

## Tujuan dan cakupan

Hapus semua pemanggilan `log.debug(...)` sementara yang ditambahkan oleh command `/tambah_log` pada investigasi yang dimaksud pengguna, lalu pulihkan kode agar tidak lagi memuat instrumentasi tersebut.

`/hapus_log` adalah persetujuan eksplisit untuk membersihkan log debug sementara pada target yang dapat diidentifikasi. Persetujuan ini **bukan** izin untuk menghapus log permanen, log lama yang tidak terkait, atau mengubah perilaku aplikasi.

## 1. Tentukan target

1. Jika `$ARGUMENTS` berisi path file, direktori, fitur, atau nama alur, gunakan itu sebagai batas target. Baca dan pastikan setiap path benar-benar ada.
2. Jika argumen kosong, gunakan konteks percakapan untuk menemukan file dan alur yang sebelumnya diinstrumentasi oleh `/tambah_log`. Cocokkan dengan status Git, diff, serta riwayat perubahan jika tersedia.
3. Jangan memindai atau mengubah seluruh repository secara otomatis. Batasi pencarian pada target investigasi yang sudah diketahui.
4. Jika target atau cakupan pembersihan tidak dapat ditentukan dengan yakin, ajukan satu pertanyaan spesifik sebelum mengedit.
5. Baca instruksi repository, `AGENTS.md`, aturan yang berlaku, dan `.agents/skills/global/panduan-log/SKILL.md`. Baca juga command `/tambah_log` agar jenis instrumentasi yang dibersihkan sesuai sumbernya.

## 2. Identifikasi log yang boleh dihapus

1. Temukan pemanggilan `log.debug(...)` pada file target, termasuk pemanggilan multiline dan beberapa pemanggilan dalam satu blok.
2. Pastikan setiap pemanggilan yang akan dihapus memang merupakan log diagnostik sementara dari investigasi yang dimaksud. Gunakan konteks percakapan, diff sebelum/sesudah instrumentasi, dan riwayat Git bila tersedia.
3. Hapus seluruh log sementara yang teridentifikasi dalam cakupan target, bukan hanya sebagian titik atau cabang.
4. Pertahankan `log.debug` yang sudah ada sebelum investigasi atau yang asal-usulnya tidak dapat dibuktikan sebagai bagian dari instrumentasi tersebut. Catat lokasinya pada laporan.
5. Pertahankan semua metode log lain, termasuk `log.info`, `log.warn`, `log.error`, `log.trace`, `log.track`, dan logger lain. Jangan mengubah level atau isi log yang bukan target.
6. Jangan menghapus teks `log.debug` yang hanya muncul dalam komentar, dokumentasi, string, atau contoh kode dan bukan pemanggilan runtime.

## 3. Hapus log tanpa mengubah kode lain

**Larangan utama: selain menghapus pemanggilan `log.debug(...)` sementara yang terbukti berasal dari investigasi target, jangan mengubah kode aplikasi apa pun.** Pengecualian satu-satunya adalah variabel yang terbukti dibuat khusus untuk menampung nilai demi log debug tersebut.

1. Hapus hanya pernyataan pemanggilan `log.debug(...)` sementara yang sudah teridentifikasi dan terbukti berasal dari investigasi yang sedang dibersihkan. Tangani batas pernyataan berdasarkan sintaks bahasa; jangan memakai penggantian teks atau regex global yang berisiko merusak kode.
2. **Jangan mengubah bagian kode lain**, termasuk import, deklarasi fungsi/class, parameter, kondisi, percabangan, loop, callback, assignment, state, query, pemanggilan fungsi, urutan operasi, nilai return, exception handling, komentar, format, maupun struktur kode.
3. **Pengecualian terbatas:** variabel lokal yang sengaja dibuat hanya untuk menyimpan nilai bagi `log.debug` boleh dihapus jika seluruh bukti menunjukkan variabel itu tidak digunakan oleh logika aplikasi, tidak memiliki penggunaan lain, dan tidak menjalankan perhitungan atau pemanggilan yang memiliki efek samping. Jika variabel memiliki penggunaan lain atau asal-usulnya tidak pasti, jangan ubah.
4. Jangan menghapus atau mengubah import logger, meskipun menjadi tidak terpakai setelah log debug dihapus. Jangan menghapus helper, fungsi, class, blok, kondisi, atau kode pendukung lainnya. Jangan mengubah ekspresi yang sebelumnya dipakai untuk menghasilkan nilai log.
5. Jangan memindahkan, menyederhanakan, memformat ulang, memperbaiki, atau merapikan kode selama pembersihan. Jangan mengganti logger atau menambahkan log baru.
6. Pertahankan seluruh metode log selain pemanggilan sementara yang menjadi target, termasuk `log.info`, `log.warn`, `log.error`, `log.trace`, `log.track`, dan logger lain.
7. Jika penghapusan sebuah log mengharuskan perubahan lain agar kode tetap valid, **jangan lakukan perubahan tambahan**. Hentikan pembersihan pada bagian tersebut dan laporkan kepada pengguna.
8. Jangan mengubah file di luar target yang diizinkan. Jika log target berada di luar cakupan, laporkan dan minta izin untuk memperluas target.

## 4. Verifikasi

1. Baca ulang seluruh diff setiap file yang diubah.
2. Pastikan semua log `log.debug` sementara yang teridentifikasi dalam target telah dihapus.
3. Pastikan tidak ada log operasional/permanen atau log lama yang tidak terkait ikut terhapus atau berubah.
4. Pastikan import dan variabel yang tersisa masih digunakan, serta tidak ada kode rusak, blok tidak valid, atau perubahan alur akibat penghapusan.
5. Bandingkan diff dengan kondisi sebelum investigasi. Perubahan akhir harus terbatas pada penghapusan instrumentasi sementara dan kode pendukung yang terbukti khusus untuk log.
6. Jalankan pemeriksaan non-build yang relevan dan tersedia, seperti formatter check, linter, analyzer, atau pemeriksaan tipe. Jangan memasang dependency, menjalankan build lokal, atau memicu GitHub Actions.
7. Jika pemeriksaan tidak tersedia atau gagal, laporkan hasil sebenarnya. Jangan mengklaim verifikasi berhasil.
8. Jangan menghapus atau menimpa perubahan pengguna yang sudah ada sebelum pembersihan.

## 5. Laporan

Laporkan secara ringkas:

- File target yang diperiksa dan diubah.
- Jumlah pemanggilan `log.debug` sementara yang dihapus.
- Import, variabel, atau helper khusus logging yang ikut dibersihkan beserta alasan.
- `log.debug` yang tetap dipertahankan karena sudah ada sebelumnya atau asal-usulnya tidak dapat dibuktikan.
- Hasil pemeriksaan dan keterbatasannya.
- Tegaskan bahwa log permanen dan perilaku aplikasi tidak diubah.

**Prinsip akhir: bersihkan seluruh instrumentasi `log.debug` dari investigasi yang ditentukan, tetapi pertahankan log lain dan seluruh perilaku aplikasi.**
