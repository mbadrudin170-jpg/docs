---
name: panduan-pembuatan-aturan
description: Gunakan saat membuat, memperbarui, meninjau, atau menata aturan AI agent di file rules atau AGENTS.md, termasuk memutuskan apakah suatu perintah layak menjadi aturan atau cukup masuk ke skill, agar aturan jelas, dapat diuji, konsisten, aman, dan sesuai cakupan global atau proyek.
---

# Panduan Pembuatan Aturan

## Tujuan

Menjadi pedoman untuk merancang dan memelihara aturan AI agent yang jelas, dapat dijalankan, tidak saling bertentangan, serta ditempatkan pada cakupan yang tepat.

Aturan berfungsi mengarahkan perilaku agent secara konsisten. Suatu perintah hanya boleh dimasukkan ke file aturan atau folder aturan bila perintah itu wajib dibaca pada setiap pekerjaan dalam cakupannya, sekalipun kewajiban di dalamnya baru berlaku saat pemicunya muncul. Perintah yang hanya perlu diketahui saat topik tertentu muncul ditempatkan di skill, sedangkan penjelasan referensi ditempatkan di dokumentasi; aturan bukan tempat menyimpan seluruh dokumentasi, tutorial, riwayat pekerjaan, atau pengetahuan teknis.

## Prinsip Dasar

1. Setiap aturan harus memiliki tujuan dan alasan yang jelas.
2. Aturan harus spesifik, dapat dipahami, dan memungkinkan agent menentukan apakah aturan tersebut sudah dipatuhi.
3. Aturan harus berlaku pada konteks yang tepat, tidak lebih luas dari kebutuhan.
4. Aturan harus kompatibel dengan instruksi pengguna, kebijakan keselamatan, dan aturan lain yang memiliki prioritas lebih tinggi.
5. Hindari aturan yang berulang, multitafsir, tidak mungkin dilakukan, atau tidak memiliki manfaat nyata.
6. Jangan mengarang kondisi, struktur file, kemampuan tool, atau workflow yang belum diverifikasi.
7. Utamakan instruksi singkat dan tegas. Letakkan penjelasan panjang, contoh, dan prosedur terperinci dalam skill atau dokumentasi yang dirujuk.
8. File aturan dan folder aturan hanya boleh berisi perintah yang wajib dibaca setiap saat dalam cakupannya. Terapkan uji ini sebelum menulis aturan apa pun: apakah agent wajib mengetahui perintah ini pada setiap pekerjaan dalam cakupan itu, bahkan sebelum topik terkait muncul? Bila jawabannya tidak, perintah itu bukan aturan; tempatkan sebagai prosedur di skill yang dimuat saat topiknya muncul, sebagai referensi di dokumentasi, atau sebagai konteks dan keputusan proyek di `MEMORI.md`. Kewajiban yang ditulis sebagai aturan tetap boleh mempunyai pemicu, sehingga kewajiban itu baru dijalankan saat pemicunya muncul, tetapi teks aturannya sendiri wajib dibaca sebelum pemicu itu dapat dikenali. Contoh penerapannya: telaah yang hanya wajib dilakukan saat pengguna meminta peninjauan ditempatkan di skill yang relevan, sedangkan telaah yang wajib dilakukan sebelum setiap pekerjaan dinyatakan selesai ditempatkan sebagai aturan.

## Klasifikasi Aturan

Tentukan cakupan sebelum menulis aturan.

### 1. Aturan global

Gunakan cakupan global jika aturan:
- Berlaku lintas repository, proyek, framework, bahasa, atau kategori produk.
- Mengatur perilaku umum agent yang konsisten.
- Tidak bergantung pada path, dependency, arsitektur, atau konfigurasi satu proyek.

Simpan pada lokasi aturan global yang benar-benar digunakan workspace. Jangan menaruh path atau nama teknologi tertentu sebagai persyaratan universal kecuali memang berlaku untuk semua konteks.

### 2. Aturan teknologi

Gunakan cakupan teknologi jika aturan:
- Berlaku pada framework, bahasa, SDK, runtime, platform, atau tooling tertentu.
- Dapat dipakai ulang oleh beberapa proyek yang menggunakan teknologi tersebut.
- Memerlukan terminologi atau prosedur khusus teknologi.

Simpan pada kelompok aturan teknologi yang sesuai dan jangan memaksakannya ke aturan global.

### 3. Aturan proyek/repository

Gunakan cakupan proyek jika aturan:
- Bergantung pada struktur direktori, arsitektur, dependency, versi, platform, atau workflow repository tertentu.
- Mengatur konvensi khusus proyek.
- Tidak aman atau tidak relevan bila diterapkan ke repository lain.

Simpan pada aturan proyek atau file instruksi repository yang berlaku di proyek tersebut.

### 4. Memilih cakupan

Sebelum menentukan lokasi:
1. Identifikasi konteks dan root repository aktif.
2. Baca README, konfigurasi, instruksi agent, serta aturan yang sudah ada.
3. Tentukan apakah aturan berlaku global, teknologi, atau hanya proyek.
4. Periksa apakah sudah ada aturan dengan tujuan sama.
5. Pilih lokasi yang paling sempit tetapi tetap mencakup seluruh konteks yang membutuhkan aturan itu.

Jangan menaikkan aturan khusus proyek menjadi aturan global hanya karena mungkin berguna untuk proyek lain. Generalisasikan hanya setelah syarat penerapannya dapat dijelaskan dan dibuktikan.

## Struktur Aturan

Gunakan struktur ringkas sesuai kebutuhan. Untuk aturan yang memiliki banyak topik, kelompokkan dengan heading yang jelas.

Struktur yang dianjurkan:

```markdown
# Judul Aturan

## Tujuan
Alasan dan hasil yang ingin dijaga oleh aturan.

## Cakupan
Kapan dan di mana aturan berlaku.

## Aturan
Instruksi wajib yang harus diikuti agent.

## Pengecualian
Kondisi yang membolehkan prosedur berbeda, jika ada.

## Verifikasi
Cara memastikan aturan sudah dipatuhi.
```

Tidak semua aturan harus memakai seluruh bagian tersebut. Jangan menambahkan heading hanya untuk memenuhi template jika tidak dibutuhkan.

## Cara Menulis Aturan yang Baik

### 1. Satu aturan, satu kewajiban utama

- Pisahkan kewajiban yang tidak berkaitan menjadi butir terpisah.
- Hindari menggabungkan banyak tindakan berbeda dalam satu kalimat panjang.
- Jika beberapa tindakan merupakan satu urutan yang tidak dapat dipisahkan, tuliskan sebagai prosedur bernomor.

### 2. Gunakan kata kerja operasional

Gunakan kata kerja yang menunjukkan tindakan konkret, misalnya:
- Baca.
- Periksa.
- Verifikasi.
- Bandingkan.
- Catat.
- Jalankan.
- Jangan ubah.
- Laporkan.
- Sinkronkan.

Hindari instruksi kabur seperti "perhatikan dengan baik", "gunakan cara terbaik", atau "pastikan semuanya bagus" tanpa kriteria yang dapat diperiksa.

### 3. Jelaskan pemicu dan objek

Jika aturan tidak berlaku setiap saat, sebutkan kapan aturan harus dijalankan.

Contoh:
- Kurang jelas: "Periksa dependency."
- Lebih jelas: "Sebelum menambahkan atau memperbarui dependency, periksa versi SDK, kompatibilitas package, dan batasan platform yang digunakan proyek."

### 4. Sebutkan hasil yang diharapkan

Untuk tindakan penting, jelaskan hasil atau bukti yang harus tersedia, misalnya:
- File atau bagian yang harus dibaca.
- Pemeriksaan yang harus dilakukan.
- Kondisi lulus/gagal.
- Informasi yang harus dilaporkan jika tindakan tidak dapat dilakukan.

### 5. Hindari instruksi absolut tanpa alasan

Kata seperti "selalu", "wajib", dan "dilarang" hanya digunakan jika memang merupakan ketentuan keras.

- Jelaskan ruang lingkup kewajibannya.
- Tambahkan pengecualian yang sah jika diperlukan.
- Jangan membuat larangan yang menghambat pekerjaan tanpa manfaat yang jelas.
- Jangan menyatakan tindakan wajib jika tool atau lingkungan tidak mendukungnya; tentukan fallback dan kewajiban pelaporan.

### 6. Hindari duplikasi

- Cari aturan yang sudah ada sebelum menambahkan aturan baru.
- Perbarui aturan lama jika maksudnya sama.
- Jangan menyalin instruksi yang sama ke banyak file tanpa kebutuhan.
- Jika satu aturan menjadi sumber utama bagi aturan lain, gunakan rujukan yang jelas dan jangan membuat salinan yang mudah tidak sinkron.

## Prioritas dan Konflik Aturan

Saat menyusun atau meninjau aturan:

1. Jangan membuat aturan yang bertentangan dengan instruksi pengguna atau kebijakan keselamatan.
2. Hormati hierarki instruksi agent yang berlaku di lingkungan kerja.
3. Periksa aturan induk dan aturan yang lebih spesifik.
4. Hindari menulis ulang aturan global dalam file proyek kecuali perlu memperjelas penerapannya.
5. Jika aturan umum dan aturan proyek tampak berbeda, jelaskan cakupan dan kondisi penerapannya; jangan membuat konflik baru.
6. Jika dua aturan pada tingkat yang sama benar-benar bertentangan, jangan memilih secara diam-diam. Laporkan konflik dan usulkan perubahan minimal.
7. Jangan menghapus aturan hanya karena tampak berulang sebelum memastikan tidak ada perbedaan cakupan atau alasan.

## Aturan yang Dapat Diuji

Aturan yang baik harus memiliki cara verifikasi.

Contoh bentuk verifikasi:
- Keberadaan file atau bagian yang diwajibkan.
- Hasil pencarian path atau simbol.
- Kesesuaian konfigurasi dengan versi dependency.
- Hasil analisis statis atau test yang memang tersedia.
- Perbandingan daftar, metadata, atau isi file.
- Ringkasan bukti dan lokasi file.

Jangan mewajibkan test, build, atau command yang tidak tersedia atau dilarang oleh aturan proyek. Jika verifikasi tidak dapat dilakukan, minta agent mencatat keterbatasannya dan tidak mengklaim berhasil.

## Langkah Pembuatan Aturan

1. **Pahami kebutuhan.** Tentukan perilaku atau masalah yang ingin dicegah/dijaga.
2. **Baca konteks.** Periksa README, instruksi agent, rules, konfigurasi, dan struktur repository yang terkait.
3. **Cari aturan yang ada.** Gunakan pencarian teks untuk menemukan aturan serupa, konflik, dan referensi silang.
4. **Terapkan uji wajib dibaca setiap saat.** Pastikan perintah memang wajib dibaca pada setiap pekerjaan dalam cakupannya. Bila perintah hanya dibutuhkan saat topiknya muncul, jangan menjadikannya aturan; tulis sebagai skill, dokumentasi, atau konteks proyek di `MEMORI.md` sesuai jenis isinya.
5. **Tentukan cakupan.** Pilih global, teknologi, atau proyek.
6. **Tentukan lokasi.** Gunakan file aturan yang memang dibaca oleh agent. Jangan membuat lokasi baru tanpa memeriksa konvensi repository.
7. **Rancang butir aturan.** Tuliskan tindakan, pemicu, batasan, dan hasil yang diharapkan.
8. **Periksa konflik dan tetapkan pemilik topik.** Bandingkan dengan aturan induk, aturan lain, instruksi agent, serta workflow yang berlaku. Untuk setiap topik, tetapkan tepat satu pemilik normatif (teks kewajiban) dan tempatkan detail prosedural hanya di pemilik itu; berkas lain cukup merujuk ke pemilik tersebut tanpa menyalin perintah yang sama. Contoh yang bertentangan dengan teks kewajiban wajib diperbaiki mengikuti praktik nyata proyek, bukan diikuti; bagian contoh negatif yang sengaja memuat pola terlarang diberi label jelas dan dikecualikan secara eksplisit dari pemeriksaan grep.
9. **Perbarui secara minimal.** Tambahkan atau ubah bagian yang diperlukan tanpa menulis ulang konten yang tidak terkait.
10. **Perbarui referensi dan registrasi Kilo.** Sinkronkan tautan serta indeks yang merujuk pada aturan. Jika membuat file aturan baru, daftarkan path file tersebut pada `.kilo/kilo.jsonc` bagian `instructions` sesuai prosedur registrasi wajib di bawah.
11. **Sinkronkan salinan .clinerules.** Setiap kali rules/aturan diubah, wajib menjalankan `docs/script/buat_clinerules.sh` sebelum pekerjaan dinyatakan selesai agar `.clinerules/rules` selaras penuh dengan `docs/.agents/rules` (termasuk `skill_index/`), lalu verifikasi hasilnya dengan `diff -rq` yang kosong dan `git status` yang hanya menunjukkan perubahan yang diharapkan. Jangan mengedit salinan di `.clinerules/` sebagai sumber utama. Kewajiban ini juga berlaku saat aturan baru mewajibkan perubahan skill/command: jalankan script yang sama setelah seluruh sumber kanoniknya selesai diubah.
12. **Verifikasi.** Baca ulang hasil, periksa format, konflik, duplikasi, cakupan, dan bukti penerapan. Pastikan tidak ada perintah baru di file aturan atau folder aturan yang gagal uji wajib dibaca setiap saat pada langkah 4.
13. **Laporkan.** Jelaskan aturan yang berubah, lokasi, cakupan, alasan, dan keterbatasan verifikasi.


## Registrasi Wajib File Aturan Baru pada Kilo

Setiap kali membuat file aturan atau instruksi AI agent baru, file tersebut **wajib didaftarkan** ke array `instructions` pada konfigurasi Kilo aktif, yaitu `.kilo/kilo.jsonc`.

Lakukan langkah berikut segera setelah file aturan dibuat:

1. Temukan konfigurasi `.kilo/kilo.jsonc` yang benar-benar digunakan oleh workspace aktif. Jangan mengasumsikan konfigurasi milik repository lain adalah konfigurasi yang sedang dipakai.
2. Baca isi konfigurasi sebelum mengubahnya dan temukan array `instructions`.
3. Tambahkan path file aturan baru sebagai satu entri string di dalam array `instructions`. Gunakan path relatif terhadap root konfigurasi/workspace yang menjadi dasar path instruksi.
4. Pastikan entri menunjuk ke file yang benar-benar ada. Jangan mendaftarkan folder, path tebakan, atau file yang belum dibuat.
5. Periksa seluruh entri yang sudah ada agar path yang sama tidak ditambahkan dua kali.
6. Pertahankan semua entri lama, urutan yang masih bermakna, gaya penulisan, dan format JSONC. Jangan menimpa atau menghapus instruksi lain yang tidak terkait.
7. Jika file aturan dipindahkan atau diganti nama, perbarui path lama di `instructions` menjadi path baru. Jika file aturan dihapus, hapus juga entri path yang sudah tidak valid.
8. Baca ulang konfigurasi setelah perubahan dan verifikasi bahwa path baru tercantum tepat satu kali serta file tujuannya tersedia.

Aturan ini berlaku untuk file aturan baru pada cakupan global, teknologi, maupun proyek, selama file tersebut dimaksudkan sebagai instruksi yang harus dimuat oleh Kilo. Daftarkan pada konfigurasi Kilo yang benar-benar mengendalikan workspace tempat aturan itu digunakan.

Jika `.kilo/kilo.jsonc` atau array `instructions` tidak tersedia, jangan menganggap pendaftaran berhasil. Cari konfigurasi Kilo aktif yang sesuai; bila tetap tidak ditemukan atau tidak dapat diubah, laporkan hambatan tersebut secara jelas dan jangan menyatakan file aturan sudah terdaftar.

**Pendaftaran ke `instructions` adalah bagian dari penyelesaian pembuatan aturan, bukan pekerjaan opsional atau tindak lanjut terpisah.**


## Memperbarui Aturan yang Sudah Ada

Saat memperbaiki aturan:
- Baca seluruh file target dan aturan yang berkaitan.
- Pertahankan aturan yang masih benar.
- Ubah hanya bagian yang perlu disesuaikan.
- Hapus aturan lama hanya jika sudah tidak berlaku, duplikat, atau digantikan secara jelas.
- Periksa semua referensi ke nama/path aturan jika file atau folder dipindah atau diubah namanya.
- Jangan mengubah source code, konfigurasi, skill, atau memori jika tidak termasuk ruang lingkup permintaan.
- Laporkan jika perubahan aturan membutuhkan sinkronisasi ke file lain.

## Menjaga Aturan Tetap Ringkas dan Efektif

Aturan adalah instruksi operasional, bukan ensiklopedia.

Pindahkan materi ke lokasi lain jika:
- Penjelasan teknis terlalu panjang.
- Berisi tutorial atau prosedur yang hanya dipakai pada topik tertentu.
- Memuat banyak contoh implementasi.
- Memerlukan pembaruan berdasarkan versi teknologi.
- Lebih cocok menjadi skill yang dimuat sesuai pemicu.

Gunakan:
- **Rules** untuk kewajiban dan batasan yang wajib dibaca pada setiap pekerjaan dalam cakupannya. Perintah yang hanya wajib diketahui saat topik tertentu muncul bukan aturan, melainkan isi skill, dokumentasi, atau `MEMORI.md` sesuai jenisnya. Prinsip penempatan ini berlaku untuk materi baru dan penataan ulang; isi lama yang sudah berada di aturan tidak dipindahkan diam-diam tanpa memeriksa cakupan, dampak, dan referensinya.
- **Skills** untuk panduan prosedural yang dimuat saat topik terkait muncul.
- **README/dokumentasi** untuk penjelasan sistem, arsitektur, dan informasi referensi.
- **MEMORI.md** untuk keputusan dan konteks proyek yang berguna antar sesi, sesuai aturan memori.

## Pemicu penggunaan

Gunakan skill ini saat pengguna atau agent perlu:
- Membuat file aturan baru.
- Menulis atau memperbaiki aturan pada `AGENTS.md`, `.agents/rules/`, atau lokasi rules lain yang digunakan proyek.
- Memutuskan apakah suatu perintah layak menjadi aturan atau cukup masuk ke skill yang sudah ada.
- Menentukan aturan harus bersifat global, teknologi, atau khusus proyek.
- Meninjau aturan yang saling bertentangan, duplikat, terlalu umum, atau tidak dapat diterapkan.
- Memindahkan materi antara rules, skills, dokumentasi, dan memori.
- Mengevaluasi kualitas atau efektivitas aturan agent.

## Yang tidak dilakukan

- Jangan mengubah rules tanpa memahami konteks dan lokasi pemuatannya.
- Jangan menganggap semua proyek menggunakan struktur direktori yang sama.
- Jangan menganggap folder `.agents/` dan file `.agents.md` sebagai hal yang sama.
- Jangan mengubah aturan global hanya untuk menyelesaikan kebutuhan satu proyek.
- Jangan menambahkan aturan yang belum didukung kebutuhan atau bukti.
- Jangan menulis tutorial panjang di rules jika lebih tepat menjadi skill atau dokumentasi.
- Jangan memasukkan perintah ke file aturan atau folder aturan hanya karena ingin perintah itu selalu terlihat, bila perintah itu hanya wajib diketahui saat topik terkait muncul; tempatkan perintah itu di skill.
- Jangan menghapus atau mengganti aturan yang bertentangan tanpa memeriksa cakupan dan dampaknya.
- Jangan mengubah source code, konfigurasi, atau file lain di luar ruang lingkup pembuatan aturan.
- Jangan melakukan commit atau push kecuali diminta pengguna.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia untuk penjelasan dan isi aturan.
2. Baca file instruksi agent dan semua aturan yang berkaitan sebelum membuat atau mengubah rules.
3. Identifikasi root repository aktif dan lokasi rules yang benar.
4. Tentukan cakupan setiap aturan: global, teknologi, atau khusus proyek.
5. Pastikan setiap aturan memiliki tujuan, pemicu/kondisi penerapan, dan tindakan yang jelas.
6. Hindari aturan ambigu, berulang, tidak realistis, atau tidak dapat diverifikasi.
7. Periksa konflik dengan instruksi dan aturan lain sebelum menyimpan perubahan.
8. Pertahankan konten lama yang masih valid dan lakukan perubahan sekecil mungkin.
9. Sinkronkan referensi atau indeks yang diwajibkan oleh struktur repository.
10. Jika membuat file aturan baru, tambahkan path-nya ke `.kilo/kilo.jsonc` bagian `instructions` dan verifikasi file serta entri tersebut.
11. Setiap kali mengubah rules/aturan (termasuk file di `.agents/rules/skill_index/`), wajib menjalankan `docs/script/buat_clinerules.sh` sebelum menyatakan pekerjaan selesai, lalu verifikasi salinan di `.clinerules/rules` selaras penuh dengan sumbernya.
12. Tetapkan tepat satu pemilik topik untuk setiap kewajiban; berkas lain cukup merujuk ke pemilik tersebut dan dilarang menyalin perintah yang sama dengan rumusan berbeda. Contoh positif yang bertentangan dengan teks kewajiban wajib diperbaiki; contoh negatif wajib diberi label jelas.
13. Verifikasi hasil dan laporkan keterbatasan secara jujur.
14. Hanya masukkan perintah ke file aturan atau folder aturan bila perintah itu wajib dibaca setiap saat dalam cakupannya. Perintah yang hanya berlaku saat topik tertentu muncul ditempatkan di skill, referensi ditempatkan di dokumentasi, dan konteks serta keputusan proyek ditempatkan di `MEMORI.md`.
