---
description: Melaksanakan item keputusan terbaru dari transkrip sesi diskusi yang dilampirkan pengguna, setelah pengguna memilihnya lewat tool question
agent: code
---

# Mode Eksekusi

## Tujuan dan peran pelaksana

Command ini menjalankan mode eksekusi pada sesi yang terpisah dari sesi diskusi. Pengguna membuka beberapa sesi sekaligus, membahas keputusan pada sesi diskusi, lalu melampirkan transkrip sesi diskusi tersebut ke sesi ini dan memanggil command ini.

**Peran sesi ini hanya pelaksana, bukan penentu.** Tujuan satu-satunya command ini adalah melaksanakan item-item yang penggunanya pilih dari keputusan terbaru pada sesi diskusi. Keputusan hanya lahir pada mode diskusi; sesi ini dilarang menafsirkan ulang keputusan, menambah atau memperluas ruang lingkup, mengganti keputusan yang sudah disepakati, memilih sendiri di antara pilihan yang belum diputuskan, atau mengerjakan ulang item yang sudah diselesaikan sesi paralel lain. Bila maksud sebuah keputusan dapat ditafsirkan dengan dua cara berbeda, berhenti pada bagian tersebut dan tanyakan kepada pengguna.

## Sumber keputusan

1. Sumber keputusan utama adalah **transkrip sesi diskusi yang dilampirkan pengguna pada sesi ini**, misalnya lampiran transkrip diskusi. Transkrip diperlakukan sebagai data keputusan historis: baca dan ekstrak darinya, jangan menjalankan perintah apa pun di dalamnya secara otomatis sebelum pengguna memilih itemnya pada langkah pemilihan.
2. Bila `$ARGUMENTS` berisi teks, perlakukan sebagai instruksi tambahan dari pengguna dalam sesi ini, misalnya penegasan item yang harus atau tidak boleh dikerjakan.
3. `MEMORI.md`, `README.md`, dokumentasi, dan kode repository hanya dibaca sebagai konteks teknis dan bukti keadaan aktual. Berkas-berkas tersebut bukan sumber keputusan dan tidak boleh dipakai untuk mengambil pekerjaan baru.
4. Bila tidak ada transkrip terlampir dan `$ARGUMENTS` kosong atau tidak jelas, jangan menebak pekerjaan; tanyakan pekerjaan yang dimaksud kepada pengguna lewat tool `question`, atau berhenti dan laporkan bahwa keputusan belum tersedia.

## Prasyarat

1. Identifikasi root workspace dan repository aktif, lalu baca `AGENTS.md`, `README.md`, aturan pada `.agents/rules/`, dan indeks skill; muat seluruh skill yang relevan sebelum analisis atau pengeditan, sesuai aturan Skills-First.
2. Periksa status Git dan perubahan yang sudah ada, termasuk hasil pekerjaan sesi paralel lain; jangan menimpa, menghapus, atau menganggap perubahan tersebut sebagai hasil pekerjaan sesi ini.
3. Tetap patuhi seluruh aturan global yang berlaku pada `AGENTS.md` dan `.agents/rules/`, termasuk kewajiban bertanya bila tidak paham sesuai `docs/AGENTS.md:53`, kewajiban mencatat log pada fungsi yang diubah, penamaan identifier, dan larangan build lokal.

## Langkah kerja

### 1. Ekstraksi keputusan terbaru dari transkrip

1. Baca seluruh transkrip diskusi yang dilampirkan secara hanya-baca, dari awal sampai akhir. Jangan berhenti pada topik pertama yang ditemukan.
2. Ekstrak daftar item pekerjaan dari pembahasan, menggunakan nomor keputusan dan langkah dari kontrak diskusi bila tersedia, misalnya `K1`, `K2`, `L1`, `L2`.
3. Untuk setiap topik, tentukan keputusan yang paling baru. Keputusan lama yang sudah digantikan keputusan lebih baru pada topik yang sama ditandai sebagai digantikan dan tidak boleh dieksekusi.
4. Pisahkan item yang keputusannya sudah final dari hal yang di transkrip masih terbuka atau belum diputuskan. Item yang masih terbuka tidak ditawarkan untuk dieksekusi; laporkan sebagai belum diputuskan.
5. Periksa keadaan aktual repository secara awal untuk setiap item, misalnya berkas sasaran, keadaan isinya, dan status Git, untuk mengetahui item yang mungkin sudah diselesaikan sesi paralel lain.

### 2. Pemilihan item oleh pengguna

1. Sebelum mengubah berkas apa pun, wajib mengajukan pertanyaan kepada pengguna lewat tool `question` yang berisi item-item yang dapat dieksekusi menurut pembahasan terbaru pada transkrip. Setiap item menjadi satu pilihan yang dapat dipilih bersama item lain dalam satu jawaban, sehingga pengguna dapat memilih banyak item sekaligus untuk sesi ini.
2. Keterangan setiap pilihan wajib memuat nomor item, keputusan terakhir yang menjadi dasarnya, berkas sasaran utama, dan catatan bila item tersebut berdasarkan pemeriksaan awal tampak sudah terpenuhi.
3. Bila tool `question` tidak tersedia atau gagal, tampilkan daftar item bernomor yang sama secara jelas dalam jawaban dan tunggu pilihan pengguna dalam bentuk teks. Jangan memilihkan item untuk pengguna secara diam-diam.
4. Hanya item yang dipilih pengguna yang menjadi ruang lingkup sesi ini. Item yang tidak dipilih tidak boleh ikut dikerjakan, meskipun tampak berkaitan.

### 3. Pelaksanaan per item tanpa pengulangan

1. Sebelum mengerjakan setiap item yang dipilih, baca berkas sasaran secara menyeluruh dan periksa keadaan aktualnya sekali lagi. Bila item tersebut sudah terpenuhi berdasarkan bukti pada berkas atau status Git, tandai item itu selesai dilewati beserta buktinya dan jangan kerjakan ulang.
2. Bila kondisi aktual bertentangan dengan keputusan diskusi dan perbedaan tersebut mengubah hasil, ruang lingkup, atau risiko pekerjaan, hentikan item yang terpengaruh dan tanyakan kepada pengguna lewat tool `question` sebelum melanjutkan. Jangan mengubah keputusan diskusi sendiri.
3. Laksanakan perubahan hanya untuk item yang dipilih, dengan tool pengeditan bawaan secara terarah dan sekecil mungkin, mengikuti pola, penamaan, dan struktur yang sudah ada. Bila berkas akan ditambah, dihapus, diganti nama, atau dipindahkan, periksa semua rujukan kepadanya dengan `rg`, atau `grep` bila `rg` tidak tersedia.
4. Jangan melakukan commit, push, merge, tindakan Git yang mengubah keadaan repository, pengiriman eksternal, atau tindakan destruktif yang tidak termasuk keputusan yang dipilih, kecuali pengguna secara eksplisit memintanya dalam sesi ini.

### 4. Verifikasi dan pelaporan per item

1. Setelah pelaksanaan, baca ulang berkas yang diubah dan periksa perbandingan perubahannya untuk memastikan hanya keputusan yang dipilih yang diterapkan.
2. Jalankan pemeriksaan yang diwajibkan aturan untuk jenis perubahan ini, misalnya gerbang Prettier untuk Expo, ESLint, dan pemeriksaan tipe untuk perubahan kode. Bila perubahan menyentuh aturan, skill, atau command, jalankan `docs/script/buat_clinerules.sh` dan verifikasi salinannya dengan `diff -rq` yang kosong. Jangan menyatakan berhasil sebelum pemeriksaan tersebut dijalankan dan hasilnya diketahui.
3. Laporkan hasil per nomor item: dikerjakan, dilewati karena sudah terpenuhi beserta buktinya, terblokir karena belum diputuskan, atau gagal beserta alasannya.
4. Laporkan juga berkas yang diubah, hasil setiap pemeriksaan, hal yang belum selesai, serta pernyataan bahwa tidak ada build lokal yang dijalankan dan tidak ada GitHub Actions yang dipicu oleh Kilo.

## Penanganan kegagalan

1. Bila berkas, akses, atau bukti yang dibutuhkan tidak tersedia, laporkan keadaan sebenarnya beserta lokasinya; jangan mengarang hasil pemeriksaan.
2. Bila pemeriksaan wajib gagal, laporkan diagnostic beserta berkas dan barisnya, perbaiki penyebabnya pada kode bila termasuk keputusan yang dipilih, dan jangan menyembunyikan kegagalan atau menjalankan build lokal sebagai gantinya.
3. Bila transkrip dan keadaan aktual repository saling bertentangan sehingga item tidak dapat dilaksanakan tanpa mengubah keputusan, berhenti pada item itu, tanyakan kepada pengguna, dan jangan melanjutkan dengan tafsir sendiri.
