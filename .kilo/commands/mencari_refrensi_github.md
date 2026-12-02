# Cari Referensi Repository GitHub Serupa

## Tujuan dan Ruang Lingkup

Mencari repository GitHub sebanyak mungkin yang benar-benar relevan dengan proyek aktif. Pencarian harus berangkat dari kategori, masalah yang diselesaikan, fungsi, alur pengguna, fitur, arsitektur, framework, bahasa, SDK, dan teknologi aktual proyek.

**COMMAND INI WAJIB BERSIFAT GLOBAL DAN DINAMIS.**

- Berlaku untuk semua jenis proyek: aplikasi mobile, web, desktop, backend, library, CLI, tools, dan kategori lain.
- Jangan mengunci command pada Flutter, React Native Expo, bahasa, platform, kategori, atau jenis aplikasi tertentu.
- Jangan memakai konteks proyek sebelumnya sebagai dasar pencarian. Identifikasi ulang proyek setiap kali command dijalankan.
- Contoh teknologi dalam command hanya contoh, bukan daftar teknologi wajib.
- Jika proyek menggunakan beberapa framework atau bahasa, identifikasi masing-masing dan pisahkan hasilnya.
- Pencarian harus luas pada tahap penemuan, tetapi penyaringan harus ketat berdasarkan bukti implementasi.

## 1. Identifikasi Proyek Aktif

Sebelum mencari repository:

1. Pastikan root proyek aktif berdasarkan direktori kerja dan Git root. Jangan menganggap repository tempat command ini disimpan sebagai proyek target.
2. Baca README.md di root proyek sampai memahami tujuan dan ruang lingkupnya.
3. Periksa struktur folder, file konfigurasi, manifest dependensi, dokumentasi fitur, dan source code yang relevan.
4. Identifikasi:
   - Nama proyek dan nama/istilah alternatifnya.
   - Kategori produk dan domain masalah.
   - Target pengguna dan masalah yang diselesaikan.
   - Fungsi utama dan alur penggunaan dari awal sampai selesai.
   - Fitur utama serta fitur pendukung.
   - Data masukan, keluaran, dan objek/domain utama.
   - Framework, bahasa pemrograman, SDK, runtime, dan package manager.
   - Platform target dan integrasi eksternal/native.
   - Arsitektur aplikasi, backend, database, komunikasi jaringan, dan pola deployment jika ada.
5. Verifikasi informasi README dengan konfigurasi dan source code. Jangan menyimpulkan framework hanya dari nama folder atau deskripsi.
6. Jika proyek berupa monorepo/workspace, identifikasi aplikasi atau package yang sedang dikerjakan. Jangan mencampurkan beberapa proyek di dalam workspace menjadi satu profil pencarian, kecuali memang merupakan satu produk terintegrasi.
7. Jika README tidak cukup, lanjutkan pemeriksaan ke dokumentasi dan implementasi. Jangan mulai pencarian hanya berdasarkan nama repository.

**Aturan utama:** Semua kata kunci harus diturunkan dari proyek aktif yang sudah diverifikasi. Jangan menyalin kata kunci dari contoh atau proyek lain.

## 2. Periksa Referensi yang Sudah Ada

Gunakan sumber referensi berikut jika tersedia:

### link_repo_referensi.md
- Periksa file ini di root proyek dan baca seluruh URL yang tercantum.
- Semua repository yang sudah tercantum wajib dikecualikan dari hasil baru.
- Jangan mengisi, mengubah, menghapus, atau memformat ulang isinya.
- Jika file belum tersedia, buat file kosong saja. Jangan memasukkan hasil pencarian ke dalamnya.

### Folder referensi_github/
- Jika folder tersedia, periksa seluruh file referensi di dalamnya.
- Ambil URL, nama repository, kategori, framework, dan konteks referensi yang sudah disimpan.
- Gunakan informasi tersebut untuk menghindari duplikasi serta memahami referensi proyek yang sudah dimiliki.
- Jangan mengubah isi file apa pun di folder tersebut.

Jika salah satu sumber tidak tersedia, lanjutkan dengan sumber yang tersedia. Jangan membuat data referensi palsu.

## 3. Bangun Inventaris Kata Kunci

Sebelum membuka GitHub Search, susun inventaris kata kunci dari hasil identifikasi proyek. Jangan langsung mencari menggunakan satu atau dua kata dari nama proyek.

Buat beberapa kelompok istilah berikut. Isi setiap kelompok sesuai kebutuhan proyek; jangan memaksakan istilah yang tidak relevan.

1. **Kategori produk:** nama kategori utama dan nama jenis aplikasi yang umum dipakai developer.
2. **Sinonim kategori:** istilah alternatif, istilah industri, istilah teknis, singkatan, serta nama lain untuk kategori yang sama.
3. **Domain dan masalah:** bidang masalah, kebutuhan pengguna, objek yang dikelola, dan tujuan produk.
4. **Fungsi utama:** istilah yang menjelaskan pekerjaan inti aplikasi, termasuk sinonim dan variasi penyebutannya.
5. **Fitur utama:** pecah setiap fitur menjadi istilah pencarian tersendiri. Jangan menggabungkan semua fitur dalam satu query.
6. **Alur pengguna:** susun kata kerja tindakan dan objek yang terlibat pada setiap alur, misalnya mengelola, memindai, memantau, menyimpan, membagikan, menganalisis, menyinkronkan, atau tindakan lain yang benar-benar sesuai proyek.
7. **Input dan output:** cari dengan nama data, format, sumber data, hasil, atau objek domain yang digunakan aplikasi.
8. **Konsep teknis:** protokol, algoritma, API, service, database, pola arsitektur, integrasi, atau teknologi khusus yang ditemukan pada source code.
9. **Framework dan ekosistem:** nama framework, runtime, SDK, bahasa, package manager, serta teknologi pendukung yang benar-benar dipakai.
10. **Platform dan integrasi:** sistem operasi, perangkat, hardware, layanan eksternal, API platform, atau integrasi lain yang relevan.
11. **Istilah implementasi alternatif:** cara lain developer mungkin menyebut fitur atau solusi yang sama, meskipun nama fiturnya berbeda dari proyek aktif.
12. **Istilah umum GitHub:** gunakan tambahan seperti open source, self hosted, toolkit, utility, starter, atau template hanya jika sesuai dengan bentuk repository yang dicari.

Untuk setiap konsep penting, cari padanan istilah bahasa Inggris dan bahasa lain yang relevan. GitHub banyak menggunakan istilah bahasa Inggris, jadi jangan hanya memakai terjemahan literal bahasa Indonesia.

Hindari istilah terlalu umum seperti app, system, management, atau dashboard jika berdiri sendiri. Gabungkan dengan domain, fungsi, atau fitur yang spesifik.

## 4. Susun Banyak Variasi Query secara Sistematis

Buat query yang berbeda berdasarkan kombinasi konsep. Setiap query harus menjadi pencarian independen; jangan menggabungkan seluruh kata kunci ke satu query panjang yang justru mempersempit hasil.

Gunakan pola pencarian berikut secara dinamis:

| Kelompok | Pola query |
|---|---|
| Kategori | kategori utama; sinonim kategori; nama jenis produk |
| Domain | domain masalah + tujuan aplikasi; objek utama + kebutuhan pengguna |
| Fungsi | fungsi utama + sinonim; kata kerja tindakan + objek |
| Fitur | satu fitur + sinonimnya; kategori + satu fitur |
| Workflow | tahapan alur pengguna + objek/data yang diproses |
| Teknologi | framework + kategori; framework + fitur; SDK/API + fungsi |
| Arsitektur | pola arsitektur + domain; backend/service/database + fungsi |
| Integrasi | nama integrasi/API/protokol + use case |
| Alternatif | istilah teknis alternatif + fungsi yang setara |
| Tipe repository | kategori/fungsi + open source, self hosted, toolkit, atau istilah tipe proyek yang sesuai |

Aturan jumlah dan variasi:

- Untuk proyek dengan tiga fitur utama atau lebih, targetkan **minimal 25 query unik**.
- Untuk proyek sederhana, targetkan **minimal 12 query unik**.
- Proyek kompleks dengan banyak fitur, integrasi, atau subsistem harus menghasilkan **30–50 query atau lebih** bila istilah yang relevan memang tersedia.
- Jangan menambah query yang tidak relevan hanya untuk memenuhi jumlah minimum.
- Buat variasi luas dan spesifik: kategori saja, kategori + fungsi, kategori + fitur, fitur + istilah teknis, workflow + objek, serta framework + kemampuan.
- Buat query tanpa filter bahasa/framework terlebih dahulu. Setelah itu, buat query tambahan dengan filter teknologi untuk menemukan implementasi yang lebih dekat.
- Jangan mewajibkan semua kata kunci muncul bersama dalam satu query.
- Hindari query duplikat yang hanya berbeda urutan kata tanpa memperluas maksud pencarian.
- Simpan daftar query yang digunakan agar cakupan pencarian dan kata kunci yang sudah dicoba dapat ditinjau.

Contoh pola generik (placeholder harus diganti dengan hasil analisis proyek):

- [kategori produk]
- [sinonim kategori] [fungsi utama]
- [domain masalah] [tujuan aplikasi]
- [kategori] [fitur 1]
- [kategori] [fitur 2]
- [fitur] [istilah teknis alternatif]
- [kata kerja workflow] [objek/data]
- [framework aktual] [fitur spesifik]
- [SDK/API aktual] [use case]
- [arsitektur aktual] [domain proyek]

Contoh tersebut bukan daftar query tetap. Hasilkan istilah dan kombinasinya dari proyek aktif.

## 5. Jalankan Pencarian GitHub

Gunakan GitHub Repository Search untuk semua variasi query yang sudah disusun.

1. Jalankan query secara bertahap dalam beberapa kelompok agar hasil mudah ditelusuri.
2. Untuk query penting, gunakan variasi pencarian berdasarkan nama, deskripsi, README, dan topik repository jika fitur pencarian mendukungnya.
3. Coba urutan relevansi, stars, dan pembaruan terbaru. Jangan hanya mengandalkan satu urutan.
4. Gunakan pagination untuk menelusuri hasil berikutnya. Jangan berhenti setelah menemukan beberapa repository pertama.
5. Lanjutkan ke variasi query lain jika hasil satu query terlalu umum atau tidak relevan.
6. Buat query lebih spesifik hanya setelah memahami jenis hasil yang muncul; jangan langsung memberi terlalu banyak filter.
7. Filter bahasa dan istilah framework boleh digunakan sebagai pencarian tambahan, bukan syarat pada seluruh query.
8. Jangan hanya mencari nama aplikasi yang mirip. Cari solusi, fitur, workflow, dan istilah teknis yang memiliki fungsi setara.
9. Catat query yang menghasilkan kandidat relevan agar pola tersebut dapat diperluas dengan sinonim atau kombinasi fitur lain.
10. Hentikan pencarian setelah variasi relevan dan pagination sudah ditelusuri serta pencarian tambahan tidak lagi menghasilkan kandidat baru yang bermakna. Jangan berhenti hanya karena jumlah hasil sudah dianggap cukup.

Gunakan URL pencarian yang dibentuk dari query aktual dan encode parameter dengan benar. Contoh pola:

https://github.com/search?q={query_ter-encode}&type=repositories

Jangan menulis URL dengan placeholder sebagai hasil akhir. Sertakan tautan pencarian aktual yang benar-benar digunakan.

## 6. Klasifikasikan Kandidat Berdasarkan Framework dan Relevansi

Jangan mencampurkan semua repository yang cocok secara kata kunci. Klasifikasikan berdasarkan bukti implementasi dan hubungan dengan proyek aktif.

### A. Referensi utama
Repository yang:
- Memiliki kategori dan fungsi inti yang sama atau sangat dekat.
- Menggunakan framework utama yang sama.
- Menggunakan bahasa dan SDK yang sesuai dengan implementasi utama proyek.
- Memiliki source code yang dapat diverifikasi.

### B. Referensi kategori lintas framework
Repository yang memiliki kategori, tujuan, dan alur utama yang mirip, tetapi menggunakan framework atau bahasa berbeda.

- Tetap tampilkan pada kelompok terpisah jika berguna sebagai referensi fitur atau arsitektur.
- Jangan gabungkan kelompok ini dengan referensi utama.
- Tuliskan framework dan bahasa yang berbeda secara jelas.

### C. Referensi fitur atau komponen
Repository yang hanya menyediakan fitur, service, library, integrasi, atau subsistem tertentu yang relevan.

- Jelaskan fitur spesifik yang dapat dijadikan referensi.
- Jangan menyebutnya sebagai aplikasi serupa penuh jika cakupannya hanya satu komponen.

### D. Referensi arsitektur atau template
Repository yang implementasinya berguna sebagai contoh struktur, pola arsitektur, starter, atau template.

- Masukkan hanya jika memiliki hubungan teknis yang jelas dengan proyek.
- Pisahkan dari aplikasi yang memiliki fungsi produk serupa.

**Ketentuan framework dan bahasa:**

- Verifikasi framework melalui manifest, konfigurasi, dependency, serta source code.
- Verifikasi bahasa utama melalui informasi Languages GitHub dan file implementasi.
- Jangan menyimpulkan framework hanya dari bahasa yang dominan.
- Repository multi-language tetap boleh masuk kategori yang sesuai jika framework utama dan implementasinya terbukti cocok.
- Kode native atau bahasa tambahan yang mendukung framework tidak otomatis membuat repository tidak cocok.
- Repository dengan framework berbeda harus tetap dikelompokkan sebagai lintas framework, bukan dipaksakan menjadi referensi utama.
- Jangan mengunci daftar framework, bahasa, SDK, atau platform di command ini.

## 7. Filter Aktivitas dan Kelayakan Repository

Untuk hasil utama, repository wajib memenuhi ketentuan berikut:

- Terakhir diperbarui maksimal 6 bulan sebelum tanggal pencarian.
- Tidak diarsipkan.
- Source code dapat diakses.
- Tanggal pembaruan terakhir dapat diverifikasi.
- Memiliki hubungan fungsi, kategori, fitur, atau teknologi yang jelas dengan proyek aktif.

Gunakan Updated at dari metadata GitHub. Jangan menggunakan tanggal rilis terakhir atau tanggal commit terakhir yang terlihat sebagai pengganti Updated at.

Jika data aktivitas tidak dapat diverifikasi, jangan masukkan ke hasil utama. Catat sebagai tidak terverifikasi bila tetap perlu disebutkan.

## 8. Verifikasi Setiap Kandidat

Jangan menerima repository hanya berdasarkan judul, deskripsi, topic, atau hasil snippet pencarian.

Untuk setiap kandidat, periksa:

- Nama, URL, deskripsi, dan pemilik repository.
- Kategori dan fungsi yang benar-benar diimplementasikan.
- README dan dokumentasi penggunaan.
- Bahasa pemrograman beserta persentasenya jika tersedia.
- Framework, SDK, runtime, dan dependency.
- File konfigurasi atau manifest yang membuktikan teknologi tersebut.
- Source code atau struktur folder yang membuktikan fitur utama.
- Stars.
- Tanggal Updated at.
- Status archived atau tidak.
- Relevansi langsung terhadap proyek aktif.

Periksa source code lebih dalam bila README atau manifest tidak cukup untuk memastikan kecocokan.

Jangan mengarang informasi yang tidak dapat diverifikasi. Jika ada data yang belum ditemukan, tulis Tidak terverifikasi atau keluarkan repository dari hasil utama jika data tersebut merupakan syarat wajib.

## 9. Penyaringan Akhir dan Penghapusan Duplikasi

Sebelum menyajikan hasil:

- Deduplicasikan berdasarkan URL canonical dan identitas repository.
- Keluarkan semua URL yang sudah ada di link_repo_referensi.md.
- Keluarkan repository yang sudah tercatat dalam referensi_github/.
- Keluarkan repository yang tidak memiliki hubungan relevan dengan proyek.
- Pastikan repository utama sesuai framework yang diklasifikasikan.
- Pisahkan hasil lintas framework dan repository pendukung.
- Keluarkan repository yang diarsipkan, tidak dapat diakses, atau melewati batas pembaruan 6 bulan.
- Jangan menganggap fork sebagai repository berbeda jika isinya identik dan tidak memiliki nilai tambahan. Jika fork memiliki perubahan penting, jelaskan perbedaannya.

Jangan membatasi jumlah hasil secara artifisial. Tampilkan semua kandidat yang berhasil diverifikasi dan memenuhi kriteria pada kelompoknya.

## 10. Format Output

Awali dengan ringkasan identifikasi proyek:

- Kategori dan fungsi utama.
- Framework, bahasa, SDK, dan platform.
- Fitur serta istilah domain yang dijadikan dasar pencarian.
- Jumlah query unik dan kelompok kata kunci yang digunakan.

Kelompokkan hasil berdasarkan framework terlebih dahulu, kemudian kategori atau tingkat relevansinya. Jangan mencampur lintas framework dengan referensi utama.

Gunakan tabel berikut untuk setiap kelompok:

| No. | Repository | Stars | Bahasa | Framework/SDK | Updated | Kategori dan relevansi |
|---|---|---:|---|---|---|---|
| 1 | [owner/repo](URL) | 10k | Bahasa (persentase) | Framework/SDK | Tanggal | Alasan singkat kesesuaian |

Sertakan URL langsung repository. Jangan menampilkan nilai yang tidak berhasil diverifikasi.

Setelah tabel, berikan:
- Fitur atau pendekatan yang dapat dipelajari dari setiap kelompok.
- Perbedaan penting dengan proyek aktif.
- Tautan pencarian GitHub aktual yang digunakan, dikelompokkan berdasarkan jenis kata kunci.
- Kata kunci yang menghasilkan kandidat paling relevan.

## 11. Ringkasan Hasil

Tampilkan jumlah:

- Total repository unik yang ditemukan.
- Total repository yang lolos seluruh filter.
- Total referensi utama.
- Total referensi kategori lintas framework.
- Total referensi fitur/komponen.
- Total referensi arsitektur/template.
- Total duplikat.
- Total yang sudah tercantum di file/folder referensi.
- Total yang tidak sesuai kategori atau fungsi.
- Total yang tidak sesuai framework untuk kelompok utama.
- Total yang diarsipkan atau melewati batas pembaruan 6 bulan.
- Total yang gagal diverifikasi.

Pastikan setiap angka berasal dari hasil penyaringan aktual, bukan perkiraan.

## 12. Batasan Pekerjaan

Command ini hanya bertugas mencari, mengumpulkan, memverifikasi, mengklasifikasikan, dan melaporkan repository referensi.

**DILARANG:**

- Mengubah source code atau konfigurasi proyek.
- Mengubah README, rules, skills, commands, atau memori.
- Mengubah isi link_repo_referensi.md.
- Mengubah isi file di referensi_github/.
- Mengunduh atau menyalin source code repository kandidat ke proyek.
- Melakukan commit, push, merge, atau perubahan Git lainnya.
- Menambahkan repository yang ditemukan ke daftar referensi secara otomatis.

Satu-satunya perubahan file yang diperbolehkan adalah membuat link_repo_referensi.md dalam keadaan kosong jika file tersebut belum tersedia.

Jangan melakukan pekerjaan tambahan di luar ruang lingkup command ini.
