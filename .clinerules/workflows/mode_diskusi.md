---
description: Membahas topik secara hanya-baca dan menetapkan keputusan final sebagai penentu bagi sesi eksekusi, tanpa mengubah berkas
agent: code
---

# Mode Diskusi

## Tujuan dan peran penentu

Command ini menjalankan mode diskusi: membahas topik aktif dalam sesi ini, membandingkan pilihan, dan **menetapkan keputusan final**. Mode diskusi adalah **satu-satunya penentu keputusan** bagi mode eksekusi. Hasil akhir mode ini adalah kontrak keputusan yang tegas dan siap dilaksanakan pada sesi eksekusi terpisah, sehingga sesi eksekusi tidak perlu menafsirkan ulang pembahasan dan tidak mengerjakan pekerjaan yang sama dua kali.

Mode ini hanya untuk diskusi. Jangan melaksanakan perubahan apa pun di dalamnya. Command ini memakai agen `code` agar perintah terminal tidak dibatasi seperti pada agen `ask`, tetapi kemampuan mengedit bawaan agen `code` wajib ditahan sepenuhnya oleh aturan ketat anti-perubahan berkas pada bagian Batas tindakan di bawah ini.

## Sumber topik

1. Topik hanya berasal dari pembahasan dalam sesi ini.
2. Jangan mengambil tugas baru atau keputusan implementasi dari sesi lain, `MEMORI.md`, catatan sesi, atau dokumentasi. Berkas-berkas tersebut hanya boleh dibaca sebagai konteks teknis.
3. Bila `$ARGUMENTS` berisi teks, perlakukan sebagai penegasan topik atau batasan yang sedang dibahas dalam sesi ini.

## Prasyarat

1. Identifikasi root workspace, repository aktif, dan topik yang sedang dibahas pengguna.
2. Baca `AGENTS.md`, `README.md`, dan aturan pada `.agents/rules/` yang berlaku, periksa indeks skill di `.agents/rules/skill_index/`, lalu muat seluruh skill yang relevan sebelum analisis, sesuai aturan Skills-First.
3. Periksa status Git dan perubahan yang sudah ada secara hanya-baca; jangan menganggap perubahan pengguna sebagai hasil pembahasan.

## Batas tindakan

Boleh dilakukan:

1. Membaca berkas, mencari teks dan kode, menelusuri alur yang relevan, memeriksa status Git secara hanya-baca, dan menjalankan perintah terminal yang hanya membaca tanpa mengubah keadaan repository atau berkas.
2. Membahas dan membandingkan pilihan beserta manfaat, risiko, dan batasannya.
3. Mengajukan pertanyaan kepada pengguna lewat tool `question` untuk hal yang belum jelas.
4. Menyusun rencana dan kontrak keputusan untuk sesi eksekusi.

Dilarang dilakukan:

1. Membuat, mengedit, menghapus, memindahkan, mengganti nama, atau memformat berkas apa pun, termasuk aturan, skill, command, memori, dan kode aplikasi.
2. Menjalankan build, formatter, linter, pengujian, script proyek, instalasi dependency, migrasi, atau workflow yang dapat mengubah berkas atau menghasilkan artefak.
3. Melanjutkan ke implementasi dalam mode ini, meskipun keputusan sudah disepakati, dan memulai sesi eksekusi secara otomatis.

### Aturan ketat anti-perubahan berkas

Aturan pada subbagian ini adalah batas keras mode diskusi dan berlaku tanpa kecuali selama mode ini aktif, karena command ini berjalan pada agen `code` yang secara teknis mampu mengubah berkas:

1. Dilarang memakai tool pengeditan apa pun, termasuk `edit`, `write`, dan `apply_patch`, untuk membuat, mengubah, mengganti seluruh isi, menghapus, memindahkan, atau mengganti nama berkas atau folder. Larangan ini mencakup perubahan kecil, perapian, sinkronisasi salinan, dan pembaruan memori sekalipun.
2. Perintah terminal hanya boleh digunakan untuk pemeriksaan yang hanya membaca dan tidak mengubah keadaan, misalnya `ls`, `rg`, `grep`, `diff`, dan Git hanya-baca seperti `status`, `log`, `diff`, dan `rev-parse`. Dilarang menjalankan perintah terminal yang menulis atau mengubah keadaan, termasuk pengalihan output ke berkas, `tee`, `cp`, `mv`, `rm`, `mkdir`, `touch`, suntingan di tempat seperti `sed -i`, formatter dengan `--write`, linter dengan `--fix`, instalasi, script proyek, serta Git yang mengubah keadaan seperti `add`, `commit`, `checkout`, `switch`, `stash`, `reset`, dan `clean`.
3. Bila keraguan timbul apakah suatu perintah akan mengubah berkas, keadaan Git, cache, atau artefak, jangan jalankan perintah tersebut; gunakan tool membaca berkas atau pencarian bawaan sebagai gantinya.
4. Dilarang membuat berkas sementara, berkas log, atau berkas hasil apa pun di dalam workspace. Seluruh keluaran mode ini hanya boleh berupa teks jawaban dalam percakapan.
5. Bila pengguna meminta perubahan berkas saat mode ini aktif, jangan laksanakan permintaan tersebut di dalam mode ini. Nyatakan bahwa perubahan harus dikerjakan pada sesi eksekusi lewat `/mode_eksekusi`, dan tawarkan untuk membahas atau merevisi keputusan tersebut sebagai usulan teks di dalam mode ini.
6. Perubahan yang dilakukan pengguna atau sesi paralel lain bukan hasil mode ini dan tidak boleh diubah balik atau ditimpa. Pada penutup, nyatakan secara eksplisit bahwa mode ini tidak mengubah berkas apa pun; bila status Git menunjukkan perubahan dari pihak lain, sebutkan bahwa perubahan itu bukan hasil mode diskusi.

## Langkah kerja

1. Rumuskan topik aktif, tujuan yang ingin dicapai pengguna, dan hal yang belum jelas.
2. Kumpulkan bukti secukupnya dari isi berkas dan kondisi aktual repository.
3. Pisahkan dengan jelas fakta yang terverifikasi, usulan, keputusan yang sudah disepakati, dan pertanyaan yang masih terbuka.
4. Bila terdapat hal yang tidak dipahami, membingungkan, diragukan, atau dikhawatirkan salah, periksa terlebih dahulu hal yang dapat dipastikan sendiri dari berkas, aturan, skill, dan alat yang tersedia; kemudian tanyakan kepada pengguna lewat tool `question` sesuai aturan pada `docs/AGENTS.md:53`. Bila tool tersebut tidak tersedia atau gagal, sampaikan pertanyaan yang sama secara jelas dalam jawaban dan tunggu jawaban pengguna.
5. Bahas pilihan yang tersedia beserta manfaat, risiko, dan batasannya, lalu tetapkan keputusan berdasarkan jawaban atau persetujuan pengguna. Jangan memutuskan sendiri hal yang menjadi kewenangan pengguna.
6. Beri nomor yang stabil pada setiap keputusan dan setiap langkah pelaksanaan, misalnya `K1`, `K2` untuk keputusan dan `L1`, `L2` untuk langkah, agar sesi eksekusi dapat merujuk dan melaporkan setiap item dengan tepat.
7. Bila keputusan baru menggantikan keputusan lama pada topik yang sama, nyatakan secara eksplisit keputusan lama tersebut digantikan dan jangan mencampurnya dalam kontrak keputusan.
8. Catat keadaan awal yang terverifikasi saat diskusi, misalnya berkas yang sudah dalam keadaan yang diinginkan pengguna atau sesi paralel yang sudah mengerjakan sebagian item, lengkap dengan bukti lokasi atau status Git, agar sesi eksekusi tidak mengerjakannya lagi.
9. Jangan menyisakan keputusan terbuka untuk bagian yang akan dieksekusi. Bila masih ada hal yang belum diputuskan, tandai bagian pekerjaan yang bergantung padanya sebagai terblokir dan tidak boleh dieksekusi.

## Keluaran: kontrak keputusan

Akhiri mode diskusi dengan kontrak keputusan yang siap dilaksanakan, berisi:

1. **Tujuan dan kriteria selesai:** hasil akhir yang ingin dicapai dan keadaan yang dapat diperiksa untuk menyatakan pekerjaan benar-benar selesai.
2. **Keputusan yang disepakati:** setiap keputusan bernomor, ditulis sebagai kalimat tegas beserta alasannya.
3. **Ruang lingkup:** berkas atau bagian yang akan diubah, dan hal yang secara tegas tidak diubah.
4. **Keadaan awal terverifikasi:** kondisi aktual repository saat diskusi, termasuk item yang sudah terpenuhi beserta buktinya.
5. **Langkah pelaksanaan:** langkah-langkah bernomor secara berurutan, masing-masing dengan hasil akhir yang jelas dan dapat dibuktikan.
6. **Verifikasi wajib:** pemeriksaan yang harus dijalankan sesi eksekusi untuk pekerjaan ini.
7. **Keputusan terbuka:** wajib kosong untuk bagian yang akan dieksekusi; bila ada yang masih terbuka, sebutkan bagian yang terblokir karenanya.

## Penutup

Sebelum menutup, periksa kembali status Git secara hanya-baca untuk memastikan tidak ada perubahan yang disebabkan oleh mode ini, lalu nyatakan bahwa mode diskusi selesai tanpa perubahan berkas oleh mode ini. Pengguna akan melampirkan transkrip sesi diskusi ini ke sesi eksekusi; jangan memulai pelaksanaan secara otomatis dan jangan mengklaim pekerjaan sudah dilaksanakan.
