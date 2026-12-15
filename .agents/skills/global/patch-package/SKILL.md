---
name: patch-package
description: Gunakan saat perlu mengubah kode dependency yang terpasang di node_modules secara permanen lewat patch-package, termasuk membuat, menerapkan, meninjau, atau membuat ulang berkas patch saat dependency diperbarui, memasang paketnya sebagai devDependency dengan script postinstall, serta mendiagnosis kegagalan pembuatan atau penerapan patch pada npm ci lokal dan CI.
---

# Skill Patch Package

## Tujuan

Menstandarkan cara menambal kode dependency npm yang terpasang di `node_modules` (folder berisi paket terpasang) secara permanen dan dapat direproduksi di komputer lain serta CI, tanpa mengubah paket aslinya di registry dan tanpa mem-fork (membuat salinan sendiri dari) seluruh library. Tambalan disimpan sebagai berkas catatan perubahan yang ikut ter-commit, lalu diterapkan otomatis ke salinan lokal setiap instalasi dependency selesai.

Istilah yang dipakai dalam skill ini:

- `devDependency` adalah dependency khusus pengembangan yang hanya dipakai saat instalasi dependency, bukan saat aplikasi berjalan.
- `postinstall` adalah script yang otomatis dijalankan sesudah instalasi dependency selesai.
- `npm ci` adalah perintah memasang dependency secara bersih dan persis sesuai lockfile; pada proyek ini perintah itulah yang menjalankan `postinstall` di lokal maupun CI.

## Format yang dipakai

Tambahan pada `package.json` sesudah pemasangan lewat terminal:

```json
{
  "devDependencies": {
    "patch-package": "<versi-terpasang>"
  },
  "scripts": {
    "postinstall": "patch-package"
  }
}
```

Nomor versi pada contoh format tidak boleh disalin sebagai patokan; ambil versi yang benar-benar terpasang dari hasil perintah package manager proyek dan lockfile yang diperbaruinya.

Berkas hasil tambalan disimpan di folder `patches/` dengan nama terikat versi persis paket yang ditambal, misalnya sebagai contoh terpasang `patches/contoh-paket+1.2.3.patch` untuk paket `contoh-paket` versi 1.2.3. Nama itu mencatat versi asal patch dibuat dan menjadi patokan resmi patch tersebut, tetapi nama versi bukan kunci yang mencegah penerapan ke versi lain: sesudah dependency diperbarui, `patch-package` tetap mencoba menerapkan berkas patch lama ke salinan versi baru, seperti dijelaskan pada bagian berikutnya.

## Langkah

1. Periksa dulu apakah library yang bersangkutan sudah menyediakan jalur konfigurasi resmi untuk perubahan yang diinginkan, misalnya field appearance, props, atau config plugin. Tambalan `patch-package` dipakai bila jalur resmi memang tidak ada atau tidak mencukupi, dan kebutuhan akan tambalan itu dinyatakan apa adanya beserta alasannya.
2. Nilai kelayakan paket baru mengikuti skill pencari-paket: periksa registry resmi, lisensi, umur rilis terakhir, status alert, dan isu terbuka repository upstream sebelum mengadopsi. Keterbatasan yang tidak dapat diverifikasi, misalnya halaman alert yang tidak dapat dibuka, ditulis apa adanya dan tidak disamarkan sebagai lolos pemeriksaan.
3. Pasang paket sebagai devDependency lewat terminal dengan package manager yang dipakai proyek; pada proyek Expo ikuti skill pengelolaan-dependensi. Jangan menulis rentang versi secara manual tanpa bukti dari perintah pemasangan, dan biarkan lockfile diperbarui oleh package manager.
4. Tambahkan script `postinstall` berisi `patch-package` pada `package.json` sesudah pemasangan selesai.
5. Ubah kode pada salinan terpasang di `node_modules` hanya pada berkas yang memang perlu diubah, dengan tool pengeditan bawaan. Perubahan manual pada `node_modules` tanpa berkas patch akan hilang pada instalasi berikutnya, jadi langkah ini selalu dilanjutkan dengan pembuatan berkas patch.
6. Hasilkan berkas patch dengan perintah `npx patch-package <nama-paket>`, lalu baca isi berkas patch yang dihasilkan dan pastikan hanya perubahan yang dimaksud yang masuk, tidak ada perubahan lain dari working tree yang ikut terbawa.
7. Bila generator gagal dengan status 1 dan output kosong pada npm lokal tertentu, ulangi pembuatan patch lewat versi npm yang sama dengan yang dipakai CI, misalnya memakai salinan npm pada folder sementara di luar proyek; jangan mengubah versi npm, manifest, atau lockfile proyek hanya untuk pembuatan patch. Perilaku ini merupakan contoh terpasang yang terverifikasi pada satu proyek untuk npm 12 lokal melawan npm 10, bukan jaminan semua versi npm berperilaku sama, jadi versi npm lingkungan pembuatan dan lingkungan penerapan selalu diperiksa dari file aktual. Bedakan kegagalan membuat patch (generate) dari kegagalan menerapkan patch (apply saat `postinstall`): kegagalan generate lokal tidak otomatis berarti jalur penerapan di CI rusak.
8. Uji siklus terapkan dari nol sebelum menyatakan tambalan selesai: kembalikan berkas yang ditambal ke keadaan asli paket terpasang, jalankan `git apply --check` pada berkas patch, lalu terapkan dengan `npx patch-package`, dan periksa isi berkas hasil tambalan sudah memuat perubahan yang dimaksud.
9. Commit berkas di folder `patches/`, `package.json`, dan lockfile secara bersamaan sebagai satu paket perubahan; folder `node_modules` tidak di-commit dan tidak boleh dijadikan pengganti berkas patch.
10. Pastikan setiap workflow CI yang memasang dependency dengan `npm ci` menjalankan `postinstall` secara normal tanpa pengabaian script, dan bila workflow build mempunyai filter `paths`, daftarkan pola `patches/**` agar push yang hanya mengubah tambalan tetap memicu build. Rincian filter pemicu dan kunci cache untuk script `postinstall` yang mengubah `node_modules` mengikuti skill penyiapan-workflow-android.
11. Saat dependency yang ditambal diperbarui, tindak lanjuti berkas patch lama sampai selesai menurut bagian `Bila versi paket yang ditambal berubah` di bawah: periksa apakah patch lama berhasil diterapkan dengan peringatan ketidakcocokan versi atau gagal dengan error konflik, pastikan perubahan masih diperlukan dan berperilaku benar pada kode versi baru, lalu buat ulang patch untuk versi baru dengan langkah 5 sampai 8 atau hapus patch bila perubahan sudah masuk upstream sehingga tidak diperlukan lagi. Peringatan yang dibiarkan begitu saja dan kegagalan `postinstall` sama-sama tidak boleh dilewati dengan menghapus script `postinstall` atau mengabaikan script instalasi.
12. Verifikasi perilaku hasil tambalan hanya melalui build atau run manual pengguna sesuai aturan build proyek yang berlaku. Patch yang bersih, pemeriksaan statis, dan keberhasilan penerapan tidak membuktikan tampilan atau perilaku runtime benar, jadi jangan klaim terverifikasi sebelum build manual itu selesai dan hasilnya diperiksa.

## Bila versi paket yang ditambal berubah

Saat dependency yang ditambal diperbarui, berkas patch lama tidak otomatis ditolak hanya karena nomor versi pada namanya berbeda dari versi terpasang. Perilaku ini terverifikasi pada kode `patch-package` versi terpasang: fungsi penerapannya tetap mencoba menerapkan patch lama ke salinan versi baru terlebih dahulu, lalu membandingkan versi sesudah percobaan itu. Hasilnya bercabang dua dan keduanya wajib ditindaklanjuti sampai selesai, bukan dibiarkan permanen begitu saja.

- Patch lama berhasil diterapkan pada versi baru. Hasilnya peringatan ketidakcocokan versi, yang menyatakan patch tetap berhasil diterapkan, memperingatkan ada kemungkinan kecil kerusakan perilaku, dan menyarankan pengguna memastikan paket tetap berperilaku seperti harapan lalu menjalankan `patch-package <nama-paket>` untuk memperbarui nomor versi pada nama berkas patch. Keberhasilan menerapkan teks patch tidak menjamin maknanya tetap benar pada kode baru, karena perubahan upstream pada berkas yang sama dapat membuat potongan perubahan lama menempel pada konteks yang berbeda. Peringatan ini bukan tanda selesai dan bukan izin membiarkan nama berkas versi lama dipakai permanen pada versi baru.
- Patch lama gagal diterapkan pada versi baru. Hasilnya error konflik penerapan, yang menjelaskan paket berubah sejak patch dibuat sehingga timbul konflik seperti konflik penggabungan Git, serta menyatakan patch mungkin sudah tidak diperlukan lagi sehingga boleh dihapus, atau selain itu patch baru wajib dibuat dengan meniru langkah pembuatan pertama, yaitu mengubah berkas dengan tangan lalu menjalankan `patch-package <nama-paket>`. Pada cabang ini patch gagal tidak terpasang, dan untuk paket dengan rangkaian beberapa patch berurutan kegagalan satu patch menghentikan penerapan patch berikutnya agar tidak menimpa keadaan yang rusak.

Urutan tindak lanjut yang wajib:

1. Baca hasil penerapan sesudah pembaruan dependency, jangan hanya melihat instalasi selesai. Bedakan peringatan ketidakcocokan versi dari error konflik penerapan, dan catat nama paket, versi asal patch, serta versi terpasang yang dilaporkan.
2. Periksa dulu apakah perubahan tambalan masih diperlukan pada versi baru. Bila perilaku yang ditambal sudah masuk upstream atau sudah tidak relevan, hapus berkas patch lama, pasang ulang salinan paket sampai bersih, dan verifikasi perilaku tanpa patch; jangan mempertahankan patch yang tidak lagi diperlukan.
3. Bila perubahan masih diperlukan, pastikan perilaku paket hasil tambalan pada kode versi baru benar-benar sesuai harapan melalui pengujian proyek dan, untuk perilaku runtime, build manual pengguna sesuai aturan build yang berlaku. Peringatan ketidakcocokan versi hanya boleh ditutup sesudah pemeriksaan ini dan pemeriksaan isi patch.
4. Hasilkan ulang patch untuk versi baru: kembalikan salinan paket ke keadaan asli versi baru, terapkan kembali perubahan yang dimaksud dengan tangan pada kode versi baru dan sesuaikan bila API berubah, lalu hasilkan patch dengan `npx patch-package <nama-paket>`. Periksa isi patch baru, hapus berkas patch versi lama, pastikan nama berkas baru memakai versi terpasang persis, dan jalankan kembali siklus uji dari nol pada langkah 8. Jangan sekadar mengganti nama berkas atau mengganti nomor versi di dalam berkas lama tanpa membuat ulang isinya dari salinan versi baru.
5. Bila satu paket mempunyai rangkaian patch berurutan, buat ulang dan periksa rangkaian itu sebagai satu kesatuan dari salinan versi baru, bukan memperbaiki satu berkas secara terpisah lalu menganggap sisanya otomatis cocok.

Kode keluar (exit code, nilai akhir proses terminal yang menandakan sukses atau gagal) perlu dibaca dengan hati-hati pada cabang ini. Secara bawaan, penerapan patch di lokal yang gagal tetap berakhir dengan kode keluar 0 kecuali opsi `--error-on-fail` dipakai atau lingkungan sedang pengujian, sedangkan di CI error penerapan secara bawaan berakhir dengan kode keluar 1; peringatan ketidakcocokan versi secara bawaan tidak menggagalkan proses, dan baru menggagalkan bila opsi `--error-on-warn` dipakai. Karena itu instalasi lokal yang tampak selesai bukan bukti patch terpasang: baca ringkasan peringatan dan error pada output, lalu periksa langsung isi salinan paket di `node_modules`. Proyek boleh secara sadar menambahkan `--error-on-warn` atau `--error-on-fail` pada script `postinstall` agar ketidakcocokan dan kegagalan langsung menggagalkan instalasi, tetapi perubahan itu adalah keputusan proyek yang dinyatakan apa adanya, bukan dilakukan diam-diam.

## Pemicu penggunaan

- Perlu mengubah perilaku atau kode library dependency dari dalam proyek karena library tidak menyediakan konfigurasi resmi untuk kebutuhan tersebut.
- Membuat berkas `.patch` baru untuk satu paket dan satu versi persis, atau meninjau isi patch lama sebelum dipakai.
- Mendiagnosis kegagalan pembuatan patch oleh generator, kegagalan penerapan patch saat `postinstall`, atau patch yang tidak lagi cocok sesudah dependency diperbarui.
- Muncul peringatan ketidakcocokan versi atau error konflik penerapan sesudah dependency yang ditambal diperbarui, baik patch lama berhasil diterapkan pada versi baru dengan peringatan maupun gagal diterapkan.
- Memastikan tambalan tetap terpasang pada instalasi bersih, termasuk `npm ci` lokal dan di GitHub Actions.
- Menilai apakah perubahan pada `node_modules` sudah aman disimpan permanen lewat patch, atau justru harus memakai jalur resmi library, config plugin, atau script khusus proyek.

## Yang tidak dilakukan

- Jangan mengubah kode di `node_modules` tanpa menghasilkan berkas patch, karena perubahan itu hilang pada instalasi dependency berikutnya.
- Jangan mengedit paket aslinya di registry, membuat fork diam-diam, atau mengklaim perubahan lokal berlaku untuk pengguna lain dari paket yang sama.
- Jangan menonaktifkan script `postinstall`, memakai pengabaian script instalasi, atau menghapus berkas patch hanya untuk membuat instalasi lolos sesudah tambalan gagal diterapkan.
- Jangan membiarkan berkas patch versi lama dipakai permanen pada versi baru hanya karena berhasil diterapkan dengan peringatan, dan jangan sekadar mengganti nama berkas atau nomor versi di dalamnya tanpa membuat ulang serta memeriksa isinya dari salinan versi baru.
- Jangan mengedit berkas `.patch` sebagai sumber utama perubahan; hasilkan patch lewat generator, lalu periksa isinya. Bila isinya salah, perbaiki kode sumber tambalannya dan hasilkan ulang patch.
- Jangan melakukan commit pada folder `node_modules` hasil tambalan sebagai pengganti folder `patches/`.
- Jangan menjalankan build aplikasi lokal untuk membuktikan tambalan; verifikasi perilaku adalah milik build manual pengguna sesuai aturan build proyek.

## Aturan wajib

1. Patch hanya berlaku untuk salinan lokal proyek ini. Paket asli di registry tidak berubah, jadi perubahan harus dapat direproduksi dari berkas patch yang ter-commit di setiap mesin dan CI yang memasang dependency proyek.
2. Satu berkas patch terikat pada nama paket dan versi persis asal pembuatannya, tetapi pengaplikasian patch tetap mencoba menerapkannya pada versi terpasang yang berbeda. Karena itu setiap pembaruan dependency yang ditambal wajib ditindaklanjuti sampai selesai: periksa peringatan ketidakcocokan versi atau error konfliknya, pastikan perubahan masih diperlukan dan berperilaku benar di versi baru, lalu buat ulang patch untuk versi baru atau hapus patch bila perubahan sudah masuk upstream sehingga tidak diperlukan lagi. Peringatan versi yang dibiarkan dan error `postinstall` yang dilewati sama-sama dilarang.
3. Paket dipasang sebagai devDependency lewat terminal package manager proyek, script `postinstall` berisi `patch-package`, dan `patches/`, manifest, serta lockfile di-commit bersamaan.
4. Pembuatan patch dan penerapan patch adalah dua tahap berbeda dengan lingkungan yang dapat berbeda versinya; kegagalan salah satu tahap didiagnosis pada tahapnya sendiri dan versi npm atau package manager lingkungan terkait diperiksa dari file aktual, bukan dari ingatan.
5. Setiap tambalan baru atau yang diubah wajib melewati siklus uji dari nol: berkas dikembalikan ke keadaan asli, `git apply --check` lolos, penerapan lewat `patch-package` berhasil, dan isi patch diperiksa hanya memuat perubahan yang dimaksud.
6. Folder `patches/` wajib ikut terdaftar pada filter pemicu workflow build yang bergantung pada hasil tambalan, dan kunci cache yang terdampak script `postinstall` mengikuti skill penyiapan-workflow-android.
7. Penilaian paket `patch-package` atau versi barunya mengikuti skill pencari-paket, pemasangannya mengikuti skill pengelolaan-dependensi, dan penerapan khusus satu fitur library mengikuti skill pemilik fitur tersebut; skill ini tidak menggantikan ketiganya.
8. Keberhasilan menerapkan patch tidak pernah dilaporkan sebagai bukti tampilan atau perilaku runtime benar. Bukti itu hanya berasal dari build manual pengguna dan pemeriksaan hasil build tersebut.
9. Jangan menyimpan nilai versi, nama paket, atau path berkas proyek tertentu sebagai norma wajib dalam skill ini; nilai proyek hanya boleh muncul sebagai contoh terpasang yang dilabeli jelas, didampingi pola umumnya.

## Referensi

- Dokumentasi bawaan paket terpasang pada `node_modules/patch-package/README.md`, bagian Applying patches mengenai opsi `--error-on-fail` dan bagian Updating patches mengenai cara memperbarui patch dengan proses yang sama seperti pembuatan pertama.
- Kode penerapan terpasang pada `node_modules/patch-package/dist/applyPatches.js`, fungsi pembuat peringatan ketidakcocokan versi dan pembuat error kegagalan penerapan beda versi, serta penentuan kode keluar proses pada fungsi penerapannya; periksa ulang ketiga tempat itu bila versi `patch-package` diperbarui karena perilaku cabang versi mana pun dapat berubah antarversi.
- Kode penentuan kegagalan pada `node_modules/patch-package/dist/index.js` mengenai kapan opsi `--error-on-fail` dan `--error-on-warn` membuat proses berakhir dengan kode keluar 1, termasuk di CI.
