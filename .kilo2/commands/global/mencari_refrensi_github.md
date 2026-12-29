---
description: Cari dan verifikasi repository GitHub serupa sebagai referensi proyek
agent: code
---

# Cari Referensi Repository GitHub Serupa

## Tujuan

Mencari repository GitHub yang relevan dengan proyek aktif dalam jumlah seluas mungkin, kemudian mengumpulkan, mengelompokkan, memverifikasi, dan menyortir semuanya berdasarkan relevansi.

**PRINSIP WAJIB: DISCOVERY FIRST, FILTERING LATER.**

Urutan kerja tidak boleh dibalik:

1. Pahami proyek aktif.
2. Baca seluruh URL pencarian dari `link_penncarian_github.md`.
3. Untuk setiap URL GitHub Repository Search, proses URL asli sebagai halaman pertama lalu buat varian halaman `p=2` sampai `p=10`.
4. Kumpulkan kandidat mentah dari seluruh URL dan seluruh halaman yang dapat diakses.
5. Setelah semua URL dan halaman selesai diproses, baru deduplikasi, sortir, verifikasi, dan klasifikasikan.

Jangan membuat query pencarian baru. Perluasan yang diperbolehkan hanya membuat varian pagination `p=2` sampai `p=10` dari setiap URL pencarian yang sudah diberikan pengguna. Jangan langsung menyaring hasil ketika masih ada URL atau halaman yang belum diproses.

## Sifat Global

Command ini wajib berlaku untuk semua kategori proyek, bukan hanya Flutter atau React Native Expo.

- Berlaku untuk aplikasi mobile, web, desktop, backend, library, CLI, tools, game, sistem, dan kategori lain.
- Jangan mengunci framework, bahasa, SDK, platform, atau domain tertentu.
- Identifikasi teknologi dari proyek aktif setiap kali command dijalankan.
- Jika proyek memakai beberapa framework, bahasa, atau komponen, identifikasi semuanya dan pisahkan hasil berdasarkan teknologi.
- Semua contoh kata kunci dan teknologi di dokumen ini hanya pola, bukan daftar tetap.
- Jangan memakai konteks proyek sebelumnya untuk menggantikan pemeriksaan repository yang sedang aktif.

## 1. Identifikasi Proyek Aktif

Sebelum mencari:

1. Pastikan direktori kerja dan Git root proyek aktif. Jangan menganggap repository tempat command ini disimpan sebagai proyek target.
2. Baca README.md di root proyek sampai memahami produk dan tujuannya.
3. Periksa struktur folder, manifest dependency, file konfigurasi, dokumentasi fitur, dan source code yang relevan.
4. Identifikasi:
   - Nama proyek dan istilah alternatif.
   - Kategori produk dan domain masalah.
   - Target pengguna dan kebutuhan yang diselesaikan.
   - Fungsi inti dan alur penggunaan.
   - Semua fitur utama dan pendukung.
   - Objek/domain data, input, output, dan format data.
   - Framework, bahasa, SDK, runtime, package manager, dan platform.
   - Arsitektur, database, API, protokol, integrasi, service, serta teknologi native jika ada.
   - Modul atau subsistem yang bisa dicari secara terpisah.
5. Verifikasi README dengan konfigurasi dan source code. Jangan menyimpulkan teknologi hanya dari nama folder atau deskripsi.
6. Jika monorepo/workspace berisi beberapa aplikasi, tentukan aplikasi atau package yang sedang menjadi target. Jangan menggabungkan proyek berbeda kecuali memang satu produk terintegrasi.
7. Jika README tidak cukup, baca file lain yang relevan sebelum menyusun kata kunci.

Hasil tahap ini adalah profil proyek yang menjadi dasar seluruh pencarian.

## 2. Inventaris Referensi yang Sudah Ada

Periksa sumber referensi lama hanya untuk mengenali repository yang sudah dimiliki dan mencegah duplikasi. Jangan gunakan sumber ini untuk membuat query pencarian baru.

### link_repo_referensi.md

- Jika tersedia di root proyek, baca seluruh URL repository yang tercantum.
- Gunakan hanya sebagai daftar pengecualian/referensi yang sudah dimiliki.
- Jangan mengubah, menambahkan hasil, atau membuat file ini jika belum tersedia.

### referensi_github/

- Jika tersedia, inventarisasi nama dan URL repository yang sudah tersimpan.
- Gunakan sebagai daftar pengecualian agar kandidat lama tidak ditampilkan sebagai referensi baru.
- Jangan mengubah atau mengunduh ulang isinya.

### link_penncarian_github.md

- File ini merupakan **satu-satunya sumber link pencarian GitHub** untuk command ini.
- Cara membaca dan menggunakan link di dalamnya diatur pada bagian 3 dan 4.
- Jangan mengganti nama file, memperbaiki ejaan nama file, atau membuat file pengganti.
- Jangan membuat query pencarian sendiri jika file tidak tersedia atau tidak berisi link yang valid.

## 3. Baca Link Pencarian dari File Pengguna

Sebelum membuka GitHub:

1. Identifikasi root repository proyek aktif, bukan root repository `docs` yang menyimpan command ini.
2. Baca seluruh file `link_penncarian_github.md` pada root repository aktif.
3. Jika file tidak ada di root proyek tetapi workspace memiliki satu file dengan nama persis sama di root workspace, baca file workspace tersebut dan catat lokasinya.
4. Jangan mencari nama file dengan variasi ejaan, jangan mengambil file dengan nama mirip, dan jangan memilih file dari repository lain secara sembarang.
5. Ekstrak semua URL GitHub yang ditulis sebagai teks biasa maupun tautan Markdown. Pertahankan URL dan parameter query persis seperti yang ditulis pengguna.
6. Ambil tautan GitHub Search untuk repository sebagai link pencarian. Jika file juga berisi URL langsung ke halaman repository, perlakukan URL tersebut sebagai kandidat langsung, bukan query pencarian.
7. Hilangkan URL duplikat tanpa mengubah urutan kemunculan pertama.
8. Catat nomor urut, URL asli, jenis link (pencarian atau repository langsung), dan status validasinya.

### Jika file tidak tersedia atau tidak valid

- Jika `link_penncarian_github.md` tidak ditemukan, laporkan path yang sudah diperiksa dan hentikan tahap pencarian. Jangan membuat query sendiri.
- Jika file kosong atau tidak memiliki URL GitHub yang valid, laporkan kondisi tersebut dan hentikan tahap pencarian.
- Jika sebagian URL tidak valid atau bukan link GitHub, catat sebagai link yang dilewati dan tetap proses link valid lainnya.
- Jangan mengubah file sumber, menambah URL, atau mengoreksi query milik pengguna secara otomatis.

**Batas utama:** tugas command adalah menggunakan link pencarian yang sudah disediakan pengguna, bukan merancang atau memperluas daftar query baru.

## 4. Buat Halaman Pencarian 1–10 untuk Setiap Link

Untuk setiap URL GitHub Repository Search yang dibaca dari `link_penncarian_github.md`, proses halaman 1 sampai 10.

### Aturan pembentukan URL

1. URL asli yang diberikan pengguna dianggap sebagai halaman pertama (`p=1`) jika belum memiliki parameter `p`.
2. Buat sembilan URL tambahan untuk halaman `p=2`, `p=3`, sampai `p=10`.
3. Jika URL sudah memiliki parameter `p`, ganti nilainya dengan nomor halaman yang sedang dibuat. Jangan menambahkan parameter `p` kedua.
4. Jika URL belum memiliki parameter `p`, tambahkan `&p=N` ketika URL sudah memiliki query string (`?`), atau `?p=N` jika belum memiliki query string.
5. Pertahankan seluruh parameter lain, kata kunci, qualifier bahasa, jenis pencarian, pengurutan, dan arah pengurutan persis seperti URL sumber.
6. Jangan mengubah URL dasar di `link_penncarian_github.md`. Varian halaman hanya dibuat di memori saat command dijalankan.
7. Terapkan penambahan halaman hanya pada URL GitHub Search untuk repository, misalnya URL dengan `github.com/search` dan `type=repositories`. URL repository langsung atau URL lain yang bukan halaman pencarian tidak diberi parameter `p`.
8. Jika URL sumber memuat fragment (`#...`), pertahankan fragment di akhir URL setelah parameter query.
9. Hilangkan URL hasil generasi yang duplikat, tetapi jangan menghapus URL berbeda yang memiliki query atau filter berbeda.
10. Jika suatu URL tidak bisa diproses sebagai URL GitHub Repository Search, jangan menebak formatnya. Catat alasan dan proses URL valid lainnya.

### Contoh

URL sumber:

```text
https://github.com/search?q=language%3ATypeScript+language%3AJava+language%3AKotlin+wifi+discovery&type=repositories&s=stars&o=desc
```

Buat dan proses URL dengan akhiran parameter halaman berikut:

```text
&p=2
&p=3
&p=4
&p=5
&p=6
&p=7
&p=8
&p=9
&p=10
```

URL asli tetap diproses sebagai halaman pertama. Contoh ini hanya menunjukkan perubahan parameter halaman; jangan mengganti query atau parameter lain dari URL sumber.

### Ketentuan pemrosesan

- Proses setiap URL halaman 1 sampai 10 untuk setiap link pencarian secara berurutan.
- Jangan hanya membuka halaman pertama.
- Jangan berhenti setelah menemukan cukup banyak kandidat.
- Jika halaman tertentu gagal dibuka, catat URL lengkap, nomor halaman, dan error-nya. Lanjutkan ke halaman berikutnya dan link sumber lainnya.
- Jangan mengklaim halaman 1–10 sudah diperiksa jika ada halaman yang gagal atau tidak dapat diakses.
- Jangan mengganti halaman yang gagal dengan query pencarian baru.
- Simpan URL sumber asli dan nomor halaman untuk setiap kandidat agar asal temuan dapat dilacak.

Jika file berisi URL repository langsung, verifikasi URL tersebut satu kali sebagai kandidat langsung tanpa membuat varian pagination.

## 5. Kumpulkan Kandidat dari Semua Link dan Halaman

Tahap ini hanya mengumpulkan kandidat dari URL yang diberikan pengguna beserta varian pagination `p=2` sampai `p=10` yang dibentuk sesuai bagian 4. Jangan menambah query pencarian baru.

Aturan wajib:

1. Buat daftar lengkap URL halaman 1–10 untuk setiap URL GitHub Repository Search yang valid.
2. Buka seluruh URL halaman tersebut, bukan hanya halaman pertama atau beberapa link pilihan.
3. Kumpulkan repository dari setiap halaman yang berhasil diakses.
4. Jangan menyaring kandidat secara final saat masih ada URL halaman yang belum diproses.
5. Simpan URL GitHub canonical repository dari hasil atau metadata GitHub, bukan URL halaman pencarian sebagai URL repository.
6. Catat URL pencarian sumber dan nomor halaman yang menemukan setiap kandidat.
7. Jika kandidat sama ditemukan di beberapa halaman atau link, simpan semua sumber penemuannya sebelum deduplikasi.
8. Jika alat membatasi akses atau suatu halaman gagal, laporkan halaman yang tidak berhasil dibuka. Jangan menyatakan seluruh halaman telah diperiksa.
9. Jangan mengubah file `link_penncarian_github.md` setelah pencarian selesai.

Jangan memakai pencarian web, GitHub Search, atau sumber eksternal lain untuk menemukan kandidat tambahan di luar URL yang tercantum. Sumber lain hanya boleh digunakan untuk **memverifikasi kandidat yang sudah ditemukan**, bukan untuk memperluas daftar kandidat.

## 6. Batas Perluasan Pencarian

Command ini tidak melakukan perluasan kata kunci atau query secara otomatis. Satu-satunya URL tambahan yang boleh dibentuk adalah varian pagination `p=2` sampai `p=10` dari setiap URL GitHub Repository Search yang tertulis di `link_penncarian_github.md`.

- Jangan mengambil istilah dari README atau repository kandidat untuk membuat query baru.
- Jangan mencari repository terkait, fork, dependency, atau rekomendasi repository lain sebagai kandidat tambahan kecuali URL-nya sudah tercantum di file pengguna.
- Jangan membuat query pencarian baru hanya untuk mengejar target jumlah kandidat.
- Kata kunci dari profil proyek tetap boleh digunakan untuk menilai relevansi dan mengelompokkan hasil, bukan untuk membuat URL pencarian baru.
- Jika link yang tersedia belum mencakup Kotlin, Java, Expo, atau teknologi lain yang dibutuhkan, laporkan kekurangan cakupan tersebut. Jangan membuat link pencarian baru sendiri.
- Jangan menambah `p=2` sampai `p=10` pada URL repository langsung atau URL yang bukan GitHub Repository Search.

Pemisahan ini menjaga query tetap milik pengguna, sementara halaman 2–10 ditelusuri agar kandidat dari setiap link tidak terlewat.

## 7. Kumpulkan Kandidat Mentah Sebelum Sortir

Gabungkan hasil dari seluruh URL pencarian sumber dan seluruh halaman `p=1` sampai `p=10` yang berhasil diproses ke satu kumpulan kandidat sementara.

Untuk setiap kandidat, catat minimal:

| Data           | Isi                                                                                                       |
| -------------- | --------------------------------------------------------------------------------------------------------- |
| Repository     | Nama lengkap `owner/repo`                                                                                 |
| URL canonical  | URL halaman repository GitHub yang diperoleh dari hasil/tool resmi atau metadata repository terverifikasi |
| Status URL     | Terverifikasi / Belum terverifikasi                                                                       |
| Link sumber    | URL pencarian asli, URL halaman hasil (`p=N`), dan nomor halaman yang menemukan repository                |
| Deskripsi awal | Deskripsi dari hasil pencarian                                                                            |
| Stars          | Jumlah stars saat ditemukan, jika tersedia                                                                |
| Bahasa         | Informasi awal jika tersedia                                                                              |
| Update         | Tanggal update jika tersedia                                                                              |
| Status         | Belum diverifikasi                                                                                        |

**Wajib:** simpan URL canonical sebagai field terpisah untuk setiap kandidat. Jangan mengandalkan teks `owner/repo` sebagai pengganti URL. Kandidat yang belum memiliki URL GitHub valid harus tetap berada di kumpulan kerja untuk ditelusuri, tetapi tidak boleh ditampilkan sebagai rekomendasi repository final sampai URL-nya berhasil diverifikasi.

Tahap ini hanya pengumpulan dari link yang diberikan pengguna. Jangan gunakan jumlah stars, bahasa, framework, tanggal update, atau penilaian subjektif untuk menghentikan pengumpulan.

Jangan membatasi jumlah kandidat mentah secara artifisial. Pertahankan semua kandidat unik yang ditemukan dari seluruh link sampai seluruh tahapan pencarian selesai. Jangan menambah kandidat dari query atau link buatan sendiri.

## 8. Tahap Ketiga: Deduplikasi dan Penyaringan

Penyaringan baru boleh dilakukan setelah semua URL pencarian dan varian halaman `p=1` sampai `p=10` selesai diproses atau setiap kegagalannya dicatat.

### A. Deduplikasi

- Gabungkan URL yang sama dan variasi URL menuju repository yang sama.
- Kenali repository yang sama ditemukan oleh banyak query; simpan semua query asalnya.
- Kenali fork yang identik. Jangan menghitungnya sebagai kandidat berbeda kecuali memiliki perubahan atau nilai referensi tersendiri.
- Tandai repository yang sudah tercantum di link_repo_referensi.md atau referensi_github/ sebagai referensi lama dan jangan tampilkan sebagai rekomendasi baru.
- Laporkan jumlah kandidat duplikat dan referensi lama yang ditemukan.

### B. Relevansi fungsi dan kategori

Sortir berdasarkan tingkat kecocokan:

1. **Sangat relevan:** kategori, tujuan, dan fungsi inti sama atau sangat dekat.
2. **Relevan:** fungsi utama sama meskipun kategori atau pendekatan produk berbeda.
3. **Referensi fitur:** memiliki satu atau beberapa fitur yang dibutuhkan proyek.
4. **Referensi teknis:** implementasi API, algoritma, integrasi, arsitektur, atau subsistem yang dapat dipelajari.
5. **Kurang relevan:** hanya memiliki kemiripan istilah tanpa fungsi atau hubungan teknis yang jelas. Keluarkan dari hasil rekomendasi dan hitung sebagai hasil tidak relevan.

Jangan menganggap repository tidak relevan hanya karena nama, deskripsi, atau istilah yang dipakai berbeda dari proyek aktif.

### C. Framework, bahasa, dan platform

Kelompokkan, jangan gunakan sebagai filter pencarian awal:

- Framework dan bahasa sama dengan proyek aktif.
- Ekosistem atau bahasa serupa.
- Framework berbeda tetapi kategori/fungsi sangat relevan.
- Komponen atau implementasi native yang mendukung fitur proyek.
- Android Native berbasis Kotlin.
- Android Native berbasis Java.
- Repository lintas framework yang memuat modul native Kotlin/Java.
- Teknologi lain yang hanya berfungsi sebagai referensi arsitektur.

Jangan mencampur kelompok tersebut. Repository lintas framework tetap dapat berguna dan harus dipertahankan pada kelompok terpisah jika relevan. Untuk proyek Expo/React Native, pisahkan aplikasi Expo dari repository Android Native Kotlin/Java dan dari repository React Native yang memiliki modul native.

Verifikasi framework melalui manifest, konfigurasi, dependency, dan source code. Jangan menyimpulkan framework hanya dari bahasa dominan.

### D. Aktivitas dan status pemeliharaan

Gunakan metadata GitHub untuk memeriksa:

- Updated at.
- Archived atau tidak.
- Source code dapat diakses.
- Aktivitas commit atau release jika dibutuhkan untuk konteks pemeliharaan.

**Tanggal update bukan filter pencarian awal dan bukan alasan otomatis membuang referensi yang relevan.**

Kelompokkan status pemeliharaan:

- Aktif: diperbarui dalam 6 bulan terakhir.
- Cukup baru: diperbarui lebih dari 6 bulan sampai 1 tahun.
- Lama/tidak aktif: lebih dari 1 tahun.
- Archived: repository diarsipkan.
- Tidak diketahui: data aktivitas tidak tersedia.

Tampilkan repository aktif lebih dahulu. Repository lama yang sangat relevan tetap boleh ditampilkan dalam kelompok terpisah dengan peringatan status. Jangan merekomendasikan repository lama sebagai pilihan utama tanpa menjelaskan risikonya.

### E. Kualitas dan popularitas

Stars, forks, dokumentasi, contoh penggunaan, issue, dan aktivitas dapat dipakai sebagai indikator kualitas atau popularitas setelah kandidat terkumpul.

- Jangan menjadikan stars sebagai syarat minimum.
- Jangan menyamakan stars tinggi dengan relevansi tinggi.
- Jangan membuang repository kecil yang implementasinya sangat sesuai.
- Bedakan kualitas bukti dari popularitas.

## 9. Verifikasi Kandidat Terpilih

Verifikasi kandidat yang masuk kategori sangat relevan, relevan, referensi fitur, atau referensi teknis.

Periksa:

- Nama lengkap repository (`owner/repo`) dan identitas pemiliknya.
- URL canonical langsung ke halaman utama repository GitHub.
- Kesesuaian antara identitas repository dan tujuan URL.
- README dan deskripsi fungsi.
- Kategori dan fitur yang benar-benar diterapkan.
- Bahasa beserta persentasenya jika tersedia.
- Framework, SDK, runtime, dan dependency.
- Manifest dan konfigurasi.
- Source code atau struktur folder yang membuktikan implementasi.
- Stars dan forks.
- Updated at dan status archived.
- Kegunaan sebagai referensi untuk proyek aktif.
- Perbedaan penting dari implementasi proyek aktif.

### Pemeriksaan khusus repository Kotlin/Java Android

Untuk kandidat Android Native atau repository yang memiliki modul Android, periksa:

- Bahasa dan lokasi source aktual (`.kt`, `.java`), bukan hanya label bahasa GitHub.
- Struktur Gradle (`build.gradle`, `build.gradle.kts`, version catalog, dan konfigurasi plugin) serta versi Android Gradle Plugin/Kotlin jika tersedia.
- `AndroidManifest.xml`, permission, service, receiver, provider, dan deklarasi komponen yang berkaitan dengan fitur.
- Android SDK/API level, `minSdk`, `targetSdk`, serta pembatasan versi Android yang dapat memengaruhi implementasi.
- Pemakaian Android API, lifecycle, background execution, threading, dan penanganan permission/runtime restriction.
- Apakah kode merupakan aplikasi native utuh, library, atau modul native yang dapat dipakai lintas framework.

### Penilaian adaptasi ke proyek Expo/React Native

Jika proyek aktif menggunakan Expo/React Native, klasifikasikan cara pemanfaatan repository Kotlin/Java:

1. **Konsep/algoritma dapat dipindahkan:** logika dapat ditulis ulang dalam TypeScript/JavaScript tanpa bergantung pada Android API.
2. **Perlu native module:** implementasi memakai Android SDK atau API Kotlin/Java yang tidak tersedia di JavaScript; evaluasi pembungkusan melalui Expo Modules API/local Expo Module atau integrasi native yang kompatibel.
3. **Perlu adaptasi konfigurasi:** permission, AndroidManifest, Gradle, config plugin, atau native project setup perlu disesuaikan dengan Expo.
4. **Referensi saja:** UI Android, pola lifecycle, atau arsitektur native berguna sebagai pembelajaran tetapi implementasinya tidak dapat digunakan langsung di React Native.

Jangan menyalin kode Kotlin/Java langsung ke TypeScript atau menyebutnya kompatibel dengan Expo tanpa bukti. Verifikasi dokumentasi resmi Expo dan Android sesuai versi SDK proyek sebelum menyarankan API, integrasi, atau kebutuhan development build. Periksa juga apakah pendekatan tersebut bisa berjalan di Expo Go atau membutuhkan development build; jangan mengasumsikannya.

### Cara mendapatkan dan memvalidasi URL

1. Utamakan URL halaman repository yang diberikan langsung oleh hasil pencarian atau metadata GitHub, misalnya field `html_url` jika tersedia.
2. Jika hasil pencarian hanya memberikan identitas `owner/repo`, ambil metadata repository dari GitHub untuk memastikan pemilik dan nama repository. Setelah identitasnya terverifikasi, gunakan URL canonical halaman repository `https://github.com/owner/repo`.
3. Pastikan URL membuka halaman utama repository yang tepat. Jangan menggunakan URL profil pemilik, halaman pencarian, issue, pull request, halaman file, atau URL clone sebagai pengganti.
4. Jangan menebak atau mengoreksi sendiri owner maupun nama repository.
5. Simpan URL canonical dan status verifikasinya untuk setiap kandidat.
6. Kandidat yang URL-nya belum terverifikasi tidak boleh ditampilkan dengan nama sebagai rekomendasi. Laporkan jumlah kandidat tertunda dan alasan umum tanpa mencantumkan nama repository tanpa tautan.

Jangan mengarang nilai atau menganggap snippet pencarian sebagai bukti final.

Untuk kandidat yang hanya cocok sebagai referensi fitur, jelaskan fitur spesifik yang dapat dipelajari. Jangan menyebutnya aplikasi serupa penuh.

## 10. Urutkan Hasil Setelah Semua Pencarian Selesai

Urutkan penyajian harus mengutamakan:

1. Tingkat relevansi terhadap kategori, tujuan, dan fungsi proyek.
2. Kelengkapan fitur yang sesuai.
3. Kesesuaian teknologi/framework sebagai faktor pengelompokan.
4. Kesesuaian implementasi native dengan platform dan API proyek; untuk target Android, repository Kotlin/Java yang membuktikan implementasi fitur dapat menjadi referensi teknis utama meskipun framework berbeda.
5. Status pemeliharaan: aktif lebih dahulu.
6. Kualitas dokumentasi dan implementasi.
7. Stars/forks sebagai indikator popularitas, bukan penentu relevansi utama.

Urutkan stars tertinggi ke terendah hanya di dalam kelompok dengan tingkat relevansi dan status yang sebanding.

Jangan mengurutkan seluruh hasil hanya berdasarkan stars. Jangan menempatkan repository populer tetapi tidak relevan di atas repository kecil yang benar-benar sesuai.

Tampilkan semua kandidat yang lolos kategori relevan. Jangan membatasi jumlah rekomendasi hanya menjadi 5 atau 10 jika lebih banyak kandidat berkualitas ditemukan.

## 11. Format Hasil

Awali dengan profil singkat proyek:

- Kategori dan fungsi utama.
- Framework, bahasa, SDK, dan platform.
- Fitur utama yang dijadikan dasar pencarian.
- Lokasi file `link_penncarian_github.md` yang dibaca.
- Jumlah URL pencarian valid, URL repository langsung, URL duplikat, dan URL tidak valid.
- Jumlah URL halaman yang dihasilkan untuk `p=2` sampai `p=10`.
- Jumlah halaman `p=1` sampai `p=10` yang berhasil dan gagal dibuka, dirinci per link sumber.
- Kelompok teknologi yang benar-benar muncul dari hasil link, termasuk Kotlin/Java Android jika tersedia.

Setelah itu tampilkan jumlah kandidat pada setiap tahap:

1. Total hasil mentah dari seluruh halaman `p=1` sampai `p=10` yang berhasil diproses.
2. Total kandidat unik setelah deduplikasi.
3. Total referensi yang sudah dimiliki.
4. Total sangat relevan.
5. Total relevan.
6. Total referensi fitur.
7. Total referensi teknis/arsitektur.
8. Total kurang relevan.
9. Total aktif, cukup baru, lama/tidak aktif, archived, dan tidak diketahui.
10. Total kandidat tertunda karena URL belum berhasil diverifikasi.

Sajikan repository dalam kelompok yang terpisah berdasarkan framework, bahasa, platform, dan jenis relevansi. Jika pencarian Android Native dilakukan, buat kelompok terpisah minimal untuk:

- React Native/Expo atau framework aktif proyek.
- Android Native Kotlin.
- Android Native Java.
- Repository lintas framework yang memiliki modul native Android.
- Referensi fitur/algoritma lintas bahasa lainnya.

Untuk setiap kandidat Kotlin/Java yang direkomendasikan kepada proyek Expo, jelaskan apakah pendekatannya dapat ditulis ulang di TypeScript, memerlukan native module, memerlukan konfigurasi Android/Expo, atau hanya berguna sebagai inspirasi. Jangan mencampurkan kategori tersebut dalam satu kelompok tanpa penjelasan.

### Format tabel wajib

Gunakan kolom berikut. Pada kolom **Repository**, nama setiap repository harus ditulis sebagai tautan Markdown yang bisa diklik dan mengarah langsung ke halaman utama repository GitHub yang sudah diverifikasi.

| No. | Repository                                            | Stars | Bahasa | Framework/SDK | Updated | Status | Alasan relevansi |
| --- | ----------------------------------------------------- | ----: | ------ | ------------- | ------- | ------ | ---------------- |
| 1   | [nama repository](URL canonical GitHub terverifikasi) | Nilai | Bahasa | Framework/SDK | Tanggal | Status | Alasan kecocokan |

Baris di atas hanya pola struktur, bukan data hasil. Ganti seluruh teks contoh dengan nilai nyata. Jangan pernah mengirim placeholder seperti `nama repository`, `owner/repo`, atau `URL canonical GitHub terverifikasi` sebagai hasil pencarian.

### Kewajiban tautan untuk setiap repository

1. **Tidak boleh ada nama repository yang ditampilkan sebagai teks biasa.** Setiap nama repository yang ditampilkan kepada pengguna wajib menjadi link Markdown dengan format `[nama-repository](URL-GitHub-canonical)`.
2. Terapkan kewajiban ini pada semua kelompok tabel dan seluruh bagian laporan: hasil sangat relevan, relevan, referensi fitur, referensi teknis/arsitektur, rekomendasi terbaik, serta ringkasan akhir.
3. Link harus melekat langsung pada nama repository di setiap penyebutan. Jangan hanya menaruh URL mentah di kolom lain, catatan kaki, atau daftar tautan terpisah.
4. Setiap link harus menuju halaman utama repository yang sesuai persis dengan nama repository yang terlihat.
5. Gunakan URL canonical yang sudah diverifikasi pada tahap 9. Jangan membuat link dari tebakan atau memakai link profil, pencarian, issue, pull request, file, atau clone URL.
6. Jika satu repository disebut berulang di bagian berbeda, tautkan namanya pada setiap penyebutan. Jangan menganggap link di tabel sebelumnya berlaku untuk penyebutan berikutnya.
7. Kandidat yang URL-nya belum terverifikasi tidak boleh ditampilkan dengan nama atau masuk tabel rekomendasi. Cukup laporkan jumlah kandidat tertunda dan penyebab umumnya.
8. Tautan pencarian GitHub untuk kelompok kata kunci boleh ditampilkan sebagai tautan pencarian terpisah, tetapi tidak menggantikan tautan halaman repository masing-masing.

Di bagian akhir, sertakan:

- Repository yang paling mirip dengan proyek aktif, masing-masing sebagai tautan langsung.
- Repository yang paling berguna sebagai referensi fitur, masing-masing sebagai tautan langsung.
- Repository yang berguna untuk arsitektur/implementasi teknis, masing-masing sebagai tautan langsung.
- URL dari `link_penncarian_github.md` yang menghasilkan kandidat terbanyak dan paling relevan.
- Tautan pencarian asli yang digunakan dari file tersebut; jangan membuat tautan pencarian pengganti.
- Jumlah kandidat tertunda karena URL belum terverifikasi beserta alasan umumnya.
- Keterbatasan pencarian jika ada query atau pagination yang tidak dapat ditelusuri.

### Checklist wajib sebelum mengirim laporan

- [ ] Setiap baris repository pada seluruh tabel memakai tautan Markdown yang bisa diklik.
- [ ] Setiap nama repository di ringkasan dan rekomendasi juga memakai tautan Markdown.
- [ ] URL setiap tautan sudah diverifikasi melalui hasil atau metadata GitHub.
- [ ] Nama repository pada teks tautan sesuai dengan tujuan URL.
- [ ] Tidak ada nama repository tanpa tautan, URL tebakan, atau placeholder contoh yang tertinggal.
- [ ] Kandidat yang URL-nya belum terverifikasi tidak ditampilkan sebagai rekomendasi bernama.
- [ ] Jika masih ada satu nama repository yang tidak memiliki tautan langsung dan terverifikasi, perbaiki laporan sebelum mengirimkannya. **Jangan kirim hasil akhir yang hanya menampilkan nama repository sebagai teks biasa.**

## 12. Batasan Pekerjaan

Command ini hanya melakukan pencarian, pengumpulan kandidat, verifikasi, klasifikasi, penyortiran, dan pelaporan repository.

DILARANG:

- Membuat query pencarian baru atau URL pencarian dengan kata kunci/filter baru yang tidak tercantum di `link_penncarian_github.md`. Pengecualian: membuat varian pagination `p=2` sampai `p=10` untuk setiap URL GitHub Repository Search yang tercantum.
- Mengubah isi `link_penncarian_github.md` atau file sumber referensi lainnya.
- Mengubah source code atau konfigurasi proyek.
- Mengubah README, rules, skills, commands, atau memori.
- Mengubah isi `link_repo_referensi.md`.
- Mengubah file di `referensi_github/`.
- Mengunduh atau menyalin source code kandidat ke proyek.
- Menambahkan hasil pencarian ke file referensi secara otomatis.
- Melakukan commit, push, merge, atau perubahan Git lainnya.

Command ini hanya membaca file link, membuka URL yang sudah disediakan, memverifikasi kandidat yang ditemukan, melakukan deduplikasi, klasifikasi, penyortiran, dan pelaporan.

Jangan melakukan pekerjaan tambahan di luar ruang lingkup command ini.
