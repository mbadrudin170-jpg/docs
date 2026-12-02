# Cari Referensi Repository GitHub Serupa

## Tujuan

Mencari repository GitHub yang relevan dengan proyek aktif dalam jumlah seluas mungkin, kemudian mengumpulkan, mengelompokkan, memverifikasi, dan menyortir semuanya berdasarkan relevansi.

**PRINSIP WAJIB: DISCOVERY FIRST, FILTERING LATER.**

Urutan kerja tidak boleh dibalik:

1. Pahami proyek aktif.
2. Susun banyak kata kunci dan variasinya.
3. Cari dengan query luas tanpa filter ketat.
4. Kumpulkan semua kandidat mentah dari seluruh query dan halaman hasil.
5. Perluas pencarian menggunakan istilah baru yang ditemukan.
6. Setelah pencarian luas selesai, baru deduplikasi, sortir, verifikasi, dan klasifikasikan.

Jangan langsung menyaring hasil ketika baru menemukan beberapa repository. Jangan berhenti hanya karena satu query sudah menghasilkan beberapa kandidat.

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

Periksa sumber referensi jika tersedia:

### link_repo_referensi.md
- Baca seluruh URL yang tercantum.
- Catat repository yang sudah dimiliki agar tidak muncul kembali sebagai referensi baru.
- Jangan mengubah atau mengisi file ini.
- Jika belum ada, boleh buat file kosong. Jangan mengisinya dengan hasil pencarian.

### referensi_github/
- Periksa file referensi yang tersedia.
- Catat URL repository, nama, kategori, teknologi, dan konteks referensinya.
- Gunakan informasi tersebut untuk mengenali duplikasi serta referensi yang sudah dimiliki.
- Jangan mengubah isi folder tersebut.

**Penting:** Pemeriksaan file referensi hanya untuk menyiapkan daftar pengecualian. Jangan gunakan daftar tersebut untuk mempersempit kata kunci atau menghentikan pencarian. Kumpulkan kandidat mentah terlebih dahulu, lalu cocokkan dengan daftar referensi pada tahap penyaringan.

## 3. Susun Bank Kata Kunci yang Luas

Buat bank kata kunci sebelum membuka hasil pencarian. Jangan hanya memakai nama proyek atau satu kategori.

Untuk setiap fitur dan konsep penting, buat beberapa istilah berbeda. Gunakan istilah bahasa Inggris yang lazim dipakai developer serta padanan bahasa lain jika relevan.

Kelompok kata kunci:

1. **Nama kategori:** nama kategori produk dan nama jenis aplikasi.
2. **Sinonim kategori:** istilah alternatif, istilah industri, singkatan, dan nama lain.
3. **Domain masalah:** bidang masalah, kebutuhan pengguna, objek yang dikelola, dan tujuan aplikasi.
4. **Fungsi utama:** kata kerja dan fungsi inti, beserta sinonimnya.
5. **Setiap fitur:** satu fitur dipecah menjadi beberapa istilah pencarian mandiri. Jangan satukan seluruh fitur dalam satu query.
6. **Alur pengguna:** tindakan, tahapan workflow, dan objek yang diproses.
7. **Objek dan data:** nama entitas, format, sumber data, output, dan struktur data.
8. **Teknologi inti:** API, SDK, protokol, algoritma, database, service, library, atau integrasi aktual.
9. **Arsitektur:** pola arsitektur, jenis backend, komunikasi, sinkronisasi, penyimpanan, dan deployment.
10. **Platform:** sistem operasi, perangkat, hardware, atau lingkungan eksekusi.
11. **Solusi alternatif:** cara lain untuk menyelesaikan masalah yang sama, termasuk istilah yang tidak dipakai di proyek sendiri.
12. **Jenis repository:** application, open source, self-hosted, toolkit, utility, starter, template, engine, framework, atau modul jika sesuai.
13. **Ekosistem native lintas framework:** jika platform target proyek mencakup Android atau fitur bergantung pada Android API, sertakan istilah Android Native dan bahasa Kotlin/Java. Ini berlaku juga untuk proyek React Native Expo dan Flutter; jangan menganggap pencarian hanya perlu mencari repository dengan framework proyek aktif.

Untuk setiap fitur utama, usahakan menghasilkan:
- Istilah nama fitur.
- Sinonim atau istilah industri.
- Tujuan atau masalah yang diselesaikan.
- Tindakan pengguna dan objek terkait.
- Istilah teknis atau teknologi implementasinya.
- Kombinasi fitur dengan kategori produk.
- Jika relevan dengan Android: nama fitur + Android + Kotlin.
- Jika relevan dengan Android: nama fitur + Android + Java.
- Nama Android API/class + tujuan penggunaan + Kotlin atau Java.
- Istilah Android SDK, AndroidX, Jetpack, atau Jetpack Compose hanya jika berkaitan dengan fitur yang dicari.

Jangan memaksakan kelompok yang tidak sesuai dengan proyek. Hindari kata terlalu umum yang tidak punya konteks domain.

### Cakupan khusus Android Native

Jika proyek menargetkan Android—termasuk aplikasi Expo/React Native atau Flutter—atau fitur yang dicari menggunakan Android API, wajib lakukan pencarian tambahan untuk implementasi Android Native. Cari repository yang source code utamanya Kotlin maupun Java, serta repository lintas framework yang menyimpan modul native Android.

Pencarian ini merupakan jalur referensi teknis tersendiri, bukan pengganti pencarian framework proyek aktif. Jangan menganggap repository Kotlin/Java sebagai aplikasi Expo, dan jangan membuangnya hanya karena framework berbeda. Jika proyek tidak menargetkan Android dan tidak memerlukan Android API, lewati pencarian khusus ini dan catat alasannya bila relevan.

## 4. Buat Banyak Query Independen

Jangan memasukkan semua kata kunci ke satu query panjang. Setiap kombinasi harus menjadi query independen agar hasilnya tidak terlalu sempit.

Buat query dari kombinasi:

- Kategori saja.
- Setiap sinonim kategori.
- Domain masalah + tujuan produk.
- Fungsi utama + sinonim.
- Kategori + satu fitur.
- Setiap fitur + istilah alternatif.
- Workflow + objek/data.
- Nama entitas + tindakan yang dilakukan.
- Teknologi/API/SDK + fungsi.
- Arsitektur + domain.
- Platform/integrasi + use case.
- Istilah solusi alternatif tanpa menyebut framework.
- Framework + kategori atau fitur sebagai pencarian tambahan.
- Nama jenis repository + domain/fungsi.
- Fitur + Android + Kotlin.
- Fitur + Android + Java.
- Kategori aplikasi Android + Kotlin atau Java.
- Nama Android API/class + fitur atau use case.
- Native Android module + fitur, termasuk istilah integrasi React Native/Expo jika relevan.

Untuk proyek Android, buat query native Kotlin dan Java secara terpisah. Jangan hanya mencari kata `Kotlin` atau `Java` tanpa nama fitur, API, kategori, atau domain masalah karena hasilnya terlalu umum.

Query repository dengan qualifier bahasa seperti `language:Kotlin` dan `language:Java` boleh dijalankan sebagai batch tambahan setelah query luas. Jangan gunakan qualifier tersebut untuk menggantikan pencarian awal tanpa filter bahasa atau sebagai alasan mengecualikan kandidat dari bahasa lain.

### Target jumlah query

- Proyek sederhana: minimal 20 query unik.
- Proyek dengan beberapa fitur utama: minimal 30 query unik.
- Proyek kompleks, banyak modul, atau banyak integrasi: target 50–80 query unik atau lebih jika istilah relevan tersedia.

Target tersebut adalah panduan cakupan, bukan alasan membuat query yang tidak relevan. Jika hasil identifikasi proyek menghasilkan banyak fitur dan istilah, jumlah query harus mengikuti cakupan itu.

Query dianggap unik jika mewakili maksud pencarian berbeda, bukan hanya bertukar urutan kata yang sama.

Sebelum pencarian, tampilkan atau catat bank kata kunci dan daftar query yang akan digunakan. Pastikan setiap fitur utama memiliki query tersendiri.

## 5. Tahap Pertama: Pencarian Luas Tanpa Filter Ketat

Ini tahap pengumpulan kandidat. **Jangan melakukan penyaringan relevansi secara final di tahap ini.**

Aturan wajib:

1. Jalankan semua query dari bank kata kunci, bukan hanya beberapa query pilihan.
2. Cari kategori, sinonim, fungsi, fitur, workflow, objek, integrasi, dan teknologi secara terpisah.
3. Mulai dengan query luas tanpa filter framework, bahasa, stars, tanggal update, atau platform.
4. Jangan menambahkan syarat minimum stars.
5. Jangan membatasi hasil hanya ke repository yang memakai framework yang sama.
6. Jangan membatasi hasil hanya ke repository yang baru diperbarui.
7. Jangan hanya mencari nama aplikasi yang mirip. Cari juga repository yang menyelesaikan fungsi atau masalah yang sama.
8. Simpan semua kandidat yang ditemukan meskipun relevansinya belum pasti. Relevansi diputuskan pada tahap sortir.
9. Catat query asal untuk setiap kandidat agar diketahui kata kunci yang menghasilkan kandidat tersebut.
10. Jangan menghapus kandidat hanya karena hasil pencarian awal belum menampilkan bukti lengkap. Tandai sebagai perlu verifikasi.

### Pagination wajib

Untuk setiap query:

- Telusuri halaman hasil berikutnya sampai habis, sampai tidak ada kandidat baru, atau sampai batas layanan pencarian tercapai.
- Gunakan jumlah hasil per halaman terbesar yang didukung alat.
- Jangan hanya mengambil halaman pertama jika masih ada halaman berikutnya.
- Jika alat hanya mengembalikan sebagian hasil, gunakan query variasi atau metode pencarian lain untuk memperluas kandidat.
- Jangan mengklaim seluruh hasil sudah diperiksa jika pagination atau batas layanan belum ditelusuri.
- Catat keterbatasan pencarian jika layanan membatasi jumlah halaman atau hasil.

Gunakan GitHub Repository Search sebagai sumber utama. Gunakan pencarian GitHub tambahan, pencarian topik, dan pencarian web terindeks untuk memperluas penemuan jika diperlukan. Hasil dari sumber tambahan tetap harus diverifikasi melalui halaman repository GitHub.

### Pencarian tambahan Android Native (Kotlin/Java)

Jika cakupan Android Native berlaku, jalankan batch khusus yang mencakup:
- Query repository berdasarkan fitur + Android + Kotlin.
- Query repository berdasarkan fitur + Android + Java.
- Query berdasarkan nama API/class Android yang relevan, misalnya `WifiManager`, `ConnectivityManager`, `CameraManager`, atau API lain yang benar-benar berkaitan dengan fitur proyek.
- Query berdasarkan komponen AndroidX/Jetpack atau Jetpack Compose jika relevan.
- Query untuk repository React Native/Expo yang mempunyai direktori atau modul native Kotlin/Java, bukan hanya aplikasi Android Native murni.

Jika layanan mendukung filter bahasa, jalankan pencarian tambahan dengan `language:Kotlin` dan `language:Java` untuk fitur/domain yang sama. Jalankan setelah pencarian luas tanpa filter bahasa, dan tetap sortir hasil berdasarkan fungsi serta bukti implementasinya.

Jangan membuat daftar API contoh tersebut menjadi daftar wajib untuk semua proyek. Turunkan istilah API dari kebutuhan proyek aktif dan verifikasi bahwa API tersebut memang berhubungan dengan fitur yang dicari.

Contoh pola URL pencarian, dengan query aktual yang sudah di-encode:

https://github.com/search?q={query-ter-encode}&type=repositories

Jangan menampilkan placeholder sebagai tautan pencarian final.

## 6. Tahap Kedua: Perluas Kata Kunci dari Temuan Awal

Setelah seluruh query awal dijalankan, pelajari kandidat yang terkumpul untuk menemukan istilah baru.

Ambil ide kata kunci dari:
- Nama repository.
- Deskripsi.
- Topic/tags.
- Judul dan istilah pada README.
- Nama fitur atau modul.
- Nama API, library, protokol, dan arsitektur.
- Sinonim yang digunakan developer lain.
- Repository terkait yang dirujuk atau direkomendasikan oleh kandidat.

Kemudian:

1. Tambahkan istilah baru yang benar-benar relevan ke bank kata kunci.
2. Susun query baru dari istilah tersebut.
3. Jalankan pencarian tambahan dan pagination.
4. Gabungkan hasilnya ke kumpulan kandidat mentah.
5. Ulangi jika hasil baru masih menghasilkan istilah relevan yang belum dicoba.

Jangan berhenti setelah batch pertama. Tujuannya adalah memperluas cakupan, bukan sekadar mengulang pencarian awal.

## 7. Kumpulkan Kandidat Mentah Sebelum Sortir

Gabungkan hasil dari seluruh query dan seluruh halaman ke satu kumpulan kandidat sementara.

Untuk setiap kandidat, catat minimal:

| Data | Isi |
|---|---|
| Repository | Nama lengkap `owner/repo` |
| URL canonical | URL halaman repository GitHub yang diperoleh dari hasil/tool resmi atau metadata repository terverifikasi |
| Status URL | Terverifikasi / Belum terverifikasi |
| Query asal | Semua kata kunci yang menemukan repository |
| Deskripsi awal | Deskripsi dari hasil pencarian |
| Stars | Jumlah stars saat ditemukan, jika tersedia |
| Bahasa | Informasi awal jika tersedia |
| Update | Tanggal update jika tersedia |
| Status | Belum diverifikasi |

**Wajib:** simpan URL canonical sebagai field terpisah untuk setiap kandidat. Jangan mengandalkan teks `owner/repo` sebagai pengganti URL. Kandidat yang belum memiliki URL GitHub valid harus tetap berada di kumpulan kerja untuk ditelusuri, tetapi tidak boleh ditampilkan sebagai rekomendasi repository final sampai URL-nya berhasil diverifikasi.

Tahap ini hanya pengumpulan. Jangan gunakan jumlah stars, bahasa, framework, tanggal update, atau penilaian subjektif untuk menghentikan pengumpulan.

Jangan membatasi jumlah kandidat mentah secara artifisial. Pertahankan semua kandidat unik sampai seluruh tahapan pencarian selesai.

## 8. Tahap Ketiga: Deduplikasi dan Penyaringan

Penyaringan baru boleh dilakukan setelah pencarian luas dan perluasan kata kunci selesai.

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

Urutan penyajian harus mengutamakan:

1. Tingkat relevansi terhadap kategori, tujuan, dan fungsi proyek.
2. Kelengkapan fitur yang sesuai.
3. Kesesuaian teknologi/framework sebagai faktor pengelompokan.
4. Kesesuaian implementasi native dengan platform dan API proyek; untuk target Android, repository Kotlin/Java yang membuktikan implementasi fitur dapat menjadi referensi teknis utama meskipun framework berbeda.
5. Status pemeliharaan: aktif lebih dahulu.
5. Kualitas dokumentasi dan implementasi.
6. Stars/forks sebagai indikator popularitas, bukan penentu relevansi utama.

Urutkan stars tertinggi ke terendah hanya di dalam kelompok dengan tingkat relevansi dan status yang sebanding.

Jangan mengurutkan seluruh hasil hanya berdasarkan stars. Jangan menempatkan repository populer tetapi tidak relevan di atas repository kecil yang benar-benar sesuai.

Tampilkan semua kandidat yang lolos kategori relevan. Jangan membatasi jumlah rekomendasi hanya menjadi 5 atau 10 jika lebih banyak kandidat berkualitas ditemukan.

## 11. Format Hasil

Awali dengan profil singkat proyek:
- Kategori dan fungsi utama.
- Framework, bahasa, SDK, dan platform.
- Fitur utama yang dijadikan dasar pencarian.
- Jumlah query awal dan query tambahan.
- Kelompok kata kunci yang sudah dicoba.

Setelah itu tampilkan jumlah kandidat pada setiap tahap:

1. Total hasil mentah dari seluruh query.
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

| No. | Repository | Stars | Bahasa | Framework/SDK | Updated | Status | Alasan relevansi |
|---|---|---:|---|---|---|---|---|
| 1 | [nama repository](URL canonical GitHub terverifikasi) | Nilai | Bahasa | Framework/SDK | Tanggal | Status | Alasan kecocokan |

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
- Kata kunci yang menghasilkan kandidat terbanyak dan paling relevan.
- Tautan pencarian GitHub aktual untuk setiap kelompok kata kunci.
- Jumlah kandidat tertunda karena URL belum terverifikasi beserta alasan umumnya.
- Keterbatasan pencarian jika ada query atau pagination yang tidak dapat ditelusuri.

### Checklist wajib sebelum mengirim laporan

- [ ] Setiap baris repository pada seluruh tabel memakai tautan Markdown yang bisa diklik.
- [ ] Setiap nama repository di ringkasan dan rekomendasi juga memakai tautan Markdown.
- [ ] URL setiap tautan sudah diverifikasi melalui hasil atau metadata GitHub.
- [ ] Nama repository pada teks tautan sesuai dengan tujuan URL.
- [ ] Tidak ada nama repository tanpa tautan, URL tebakan, atau placeholder contoh yang tertinggal.
- [ ] Kandidat yang URL-nya belum terverifikasi tidak ditampilkan sebagai rekomendasi bernama.

Jika masih ada satu nama repository yang tidak memiliki tautan langsung dan terverifikasi, perbaiki laporan sebelum mengirimkannya. **Jangan kirim hasil akhir yang hanya menampilkan nama repository sebagai teks biasa.**

## 12. Batasan Pekerjaan

Command ini hanya melakukan pencarian, pengumpulan kandidat, verifikasi, klasifikasi, penyortiran, dan pelaporan repository.

DILARANG:
- Mengubah source code atau konfigurasi proyek.
- Mengubah README, rules, skills, commands, atau memori.
- Mengubah isi link_repo_referensi.md.
- Mengubah file di referensi_github/.
- Mengunduh atau menyalin source code kandidat ke proyek.
- Menambahkan hasil pencarian ke file referensi secara otomatis.
- Melakukan commit, push, merge, atau perubahan Git lainnya.

Satu-satunya perubahan file yang diperbolehkan adalah membuat link_repo_referensi.md dalam keadaan kosong jika file tersebut belum tersedia.

Jangan melakukan pekerjaan tambahan di luar ruang lingkup command ini.
