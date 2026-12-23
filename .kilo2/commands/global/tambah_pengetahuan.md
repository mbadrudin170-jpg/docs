---
description: 'Simpan pengetahuan baru ke lokasi yang paling tepat: rules, skill, dokumentasi, atau command. Command ini tidak menulis ke MEMORI.md.'
---

# Tambah Pengetahuan

## Tujuan

Mengidentifikasi, memverifikasi, dan menyimpan pengetahuan baru ke lokasi kanonik yang paling sesuai. Untuk pengetahuan yang memperbaiki atau melengkapi cara kerja suatu topik, wajib telusuri dan perbarui Skill pemilik topik bila pengetahuan itu dapat digunakan kembali pada pelaksanaan berikutnya. Jangan otomatis memasukkan semua pengetahuan ke skill, tetapi jangan mengabaikan Skill hanya karena temuan awal berasal dari satu proyek atau satu provider.

## Larangan: Penulisan ke MEMORI.md

- Command ini tidak boleh menulis ke `MEMORI.md` global maupun `memori/repos/<nama-repository>.md`.
- Simpan pengetahuan hanya di **Rules**, **Skill**, **Dokumentasi/referensi**, atau **Command** sesuai sifat dan cakupannya.
- Jika informasi tidak cocok dengan salah satu lokasi yang tersedia, jangan dipaksakan ke `MEMORI.md`; hentikan dan tanyakan keputusan pengguna atau cari pemilik topik yang lebih tepat.

## Langkah kerja

### 1. Pahami dan verifikasi pengetahuan

1. Ambil pengetahuan dari konteks percakapan, kode, konfigurasi, hasil pengujian, dokumentasi, atau temuan yang diberikan pengguna.
2. Rumuskan inti pengetahuan, alasan atau bukti pendukung, kondisi penerapan, cakupan, serta manfaatnya untuk pekerjaan berikutnya.
3. Pisahkan fakta terverifikasi, keputusan eksplisit pengguna, rekomendasi, dan hipotesis. Jangan menyimpan hipotesis sebagai fakta atau instruksi.
4. Periksa sumber terkait dan lokasi penyimpanan yang sudah ada. Cari duplikasi, konflik, dan pemilik topik sebelum menulis.
5. Jangan menyimpan secret, token, password, kredensial, atau data sensitif. Jangan menyimpan detail sementara yang tidak berguna lintas pekerjaan.

### 2. Tentukan lokasi berdasarkan sifat pengetahuan

Gunakan urutan keputusan berikut. Pilih lokasi paling sempit yang tetap memenuhi kebutuhan penggunaan.

Sebelum memilih jenis penyimpanan, klasifikasikan cakupan pengetahuan: global lintas repository, lintas proyek dalam satu teknologi, lintas pelaksanaan dalam satu topik/keahlian, atau khusus satu proyek. Jangan menyamakan cakupan topik dengan cakupan repository: pengetahuan yang hanya berkaitan dengan produksi video, voice-over, provider tertentu, atau jenis artefak tertentu tetap dapat menjadi pengetahuan Skill yang dapat digunakan ulang setiap kali topik itu dikerjakan.


| Lokasi | Simpan di sini jika | Contoh |
|---|---|---|
| **Rules** | Berupa kewajiban, larangan, batasan, atau keputusan operasional yang wajib diketahui dan dipatuhi pada setiap pekerjaan dalam cakupannya, bahkan sebelum topik terkait muncul. | Batas keamanan global, aturan persetujuan sebelum mengubah kode, atau larangan build pada jenis proyek tertentu. |
| **Skill** | Berupa pengetahuan, metode, prosedur, standar keluaran, atau panduan yang diperlukan ketika topik/keahlian tertentu dikerjakan dan dapat digunakan kembali pada pelaksanaan berikutnya. Cakupannya boleh lintas repository, lintas proyek, satu domain khusus, atau satu provider. | Prosedur integrasi Expo Modules, debugging SQLite, standar tag TTS untuk arahan voice, atau pola implementasi fitur. |
| **Dokumentasi/referensi** | Berupa penjelasan konseptual, uraian panjang, spesifikasi, hasil riset, tabel perbandingan, atau sumber rujukan yang dibaca saat diperlukan, bukan instruksi prosedural yang harus dimuat sebagai skill. | Arsitektur sistem, panduan API, catatan riset, hasil evaluasi pustaka, atau referensi teknis. |
| **Command** | Berupa alur kerja berulang yang sengaja dijalankan pengguna melalui pemanggilan command, dengan tujuan dan keluaran yang jelas. | Audit tertentu, pembaruan dokumentasi, atau prosedur pembuatan artefak yang dipanggil secara eksplisit. |

**Larangan lokasi:** Command ini tidak boleh menulis ke `MEMORI.md` global maupun memori proyek. Jangan memilih MEMORI sebagai lokasi akhir untuk pengetahuan apa pun.

**Tes pembeda utama:**

- Jika AI wajib mengetahui dan mematuhinya pada setiap pekerjaan dalam cakupan, pilih **rules**. Jika hanya perlu diketahui saat topik muncul, jangan jadikan rules.
- Jika AI perlu memuat panduan ketika mengerjakan topik tertentu, pilih **skill**. Pengetahuan tidak harus berlaku lintas repository agar layak masuk Skill; cukup bila pengetahuan itu memperbaiki prosedur atau standar yang akan digunakan kembali setiap kali keahlian tersebut dijalankan.
- Command ini tidak boleh menggunakan **MEMORI.md** untuk menyimpan pengetahuan apa pun, termasuk konteks antar sesi.
- Jika informasi terutama untuk dibaca sebagai penjelasan atau sumber rujukan, pilih **dokumentasi/referensi**.
- Jika pengguna perlu memanggil prosedur berulang secara eksplisit, pilih **command**.
- Jangan membuat salinan pengetahuan yang sama di beberapa lokasi. Bila satu pengetahuan memiliki bagian berbeda, pecah hanya jika tiap bagian memang memiliki fungsi dan pemilik yang berbeda; hubungkan dengan referensi seperlunya.

### 3. Klasifikasikan cakupan pengetahuan

Tentukan salah satu cakupan berikut sebelum memilih file tujuan:

- **Global lintas repository:** pengetahuan berlaku tanpa bergantung pada framework atau teknologi tertentu. Aturan yang wajib dipatuhi pada setiap pekerjaan masuk ke Rules global. Pengetahuan teknis yang hanya dibutuhkan saat topik tertentu muncul masuk ke Skill global.
- **Lintas proyek dalam satu teknologi:** pengetahuan berlaku berulang pada semua atau sebagian besar repository yang menggunakan teknologi yang sama, misalnya seluruh proyek React Native Expo atau seluruh proyek Flutter. Pengetahuan teknis, pola implementasi, prosedur, dan temuan yang dapat digunakan ulang wajib dimasukkan ke Skill teknologi terkait, meskipun tidak berlaku untuk repository dengan teknologi lain. Jangan menyimpannya hanya di dokumentasi proyek karena cakupannya melampaui satu proyek.
- **Lintas pelaksanaan dalam satu topik/keahlian:** pengetahuan berlaku setiap kali suatu pekerjaan khusus dilakukan, meskipun hanya berada pada satu domain, satu jenis artefak, atau satu provider. Jika pengetahuan memperbaiki prosedur, standar keluaran, validasi, atau batasan dari Skill yang sudah ada, simpan pada Skill pemilik topik tersebut. Contoh: ketentuan tag yang wajib ada pada seluruh file arahan voice untuk provider tertentu ditempatkan pada Skill yang mengatur pembuatan file arahan voice; jangan menaruhnya hanya di dokumentasi proyek.
- **Khusus proyek:** pengetahuan hanya berupa fakta, pilihan, nilai konfigurasi, atau keputusan satu kali yang tidak mengubah cara kerja yang dapat digunakan ulang. Simpan pada dokumentasi proyek atau Command bila itu alur berulang, sesuai sifat informasinya. Jangan gunakan `MEMORI.md`. Jika temuan proyek mengungkap prosedur/standar yang berguna pada pelaksanaan topik berikutnya, klasifikasikan sebagai pengetahuan Skill, bukan otomatis sebagai pengetahuan khusus proyek.

Jika pengetahuan berlaku untuk Expo dan Flutter, periksa apakah prinsipnya benar-benar sama. Gunakan Skill global bila konsep dan prosedurnya sama lintas teknologi. Jika API, implementasi, atau batasannya berbeda, masukkan versi yang sesuai ke Skill Expo dan Skill Flutter masing-masing. Jangan menyalin instruksi yang tidak cocok antar teknologi.

Untuk domain yang memiliki Skill khusus (misalnya produksi video, animasi, voice-over, atau integrasi provider), gunakan Skill pemilik domain tersebut walaupun pengetahuan ditemukan saat mengerjakan satu proyek. Letakkan ketentuan universal domain pada bagian umum Skill dan ketentuan khusus provider/format pada bagian provider/format yang sesuai. Jangan menggeneralisasi ketentuan satu provider ke provider lain tanpa bukti.

Pengecualian: kewajiban atau larangan yang harus diketahui dan dipatuhi pada setiap pekerjaan dalam cakupan, tanpa menunggu topik tertentu muncul, tetap ditempatkan pada Rules sesuai cakupan global atau teknologinya. Skill digunakan untuk panduan teknis yang dimuat saat topik terkait dikerjakan.

### 4. Telusuri dampak dan pemilik Skill

Lakukan pemeriksaan ini sebelum memutuskan bahwa pengetahuan cukup disimpan di Rules, Skill, dokumentasi, atau Command.

1. Rumuskan perubahan perilaku yang diharapkan: apa yang sebelumnya terlewat/salah, apa yang seharusnya dilakukan AI, dan pada kondisi apa ketentuan itu berlaku.
2. Cari seluruh indeks Skill yang relevan dan evaluasi semua entri yang berpotensi menjadi pemilik topik. Jangan hanya mencari kata yang sama dengan temuan; periksa Skill berdasarkan tanggung jawabnya, termasuk Skill yang menghasilkan atau memvalidasi artefak terkait.
3. Baca penuh SKILL.md kandidat yang relevan beserta referensi wajib yang berlaku. Tentukan Skill pemilik berdasarkan tugas yang diatur, bukan hanya nama file atau tempat masalah ditemukan.
4. Telusuri cakupan dampak: semua provider, format keluaran, jenis file, tahap proses, dan variasi alur yang disebut pengguna atau tercakup oleh prosedur Skill. Bedakan ketentuan universal dari ketentuan khusus provider. Gunakan bukti dari instruksi pengguna, file, dokumentasi, atau hasil pemeriksaan; jangan menganggap satu contoh berlaku untuk semua.
5. **Wajib perbarui Skill pemilik topik** jika pengetahuan baru memperbaiki, melengkapi, atau mengoreksi prosedur, standar keluaran, validasi, batasan, atau keputusan yang akan digunakan kembali saat Skill tersebut dijalankan. Kewajiban ini tetap berlaku meskipun temuan berasal dari satu proyek, satu kasus, atau satu provider, selama ketentuannya relevan untuk pelaksanaan topik berikutnya.
6. Tempatkan pengetahuan pada bagian paling tepat di Skill: aturan umum untuk ketentuan lintas provider; bagian provider/format untuk ketentuan khusus; bagian validasi/checklist untuk persyaratan pemeriksaan. Jika ada beberapa Skill dengan tanggung jawab berbeda yang terdampak, perbarui masing-masing hanya untuk bagian yang menjadi tanggung jawabnya dan gunakan referensi silang agar tidak menggandakan isi.
7. Jangan menganggap menambahkan catatan ke command atau dokumentasi sudah menggantikan pembaruan Skill atau Rules. Jika Skill pemilik seharusnya berubah tetapi belum diperbarui, pekerjaan belum lengkap.
8. Jika tidak ada Skill yang sesuai, baru pertimbangkan membuat Skill baru setelah memastikan kebutuhan berulang, pemicu dan tanggung jawabnya berbeda, serta tidak ada Skill lama yang dapat diperluas. Jika pengetahuan benar-benar hanya fakta/keputusan satu kali yang tidak mengubah cara kerja berulang, jangan memaksakannya ke Skill.
9. Catat Skill yang diperiksa, Skill yang diperbarui, dan alasan jika kandidat tidak diubah. Jika pemilik atau cakupan tetap tidak dapat dipastikan dan akan mengubah hasil secara material, ajukan satu pertanyaan spesifik sebelum mengedit.

### 5. Periksa pemilik dan cakupan

1. **Rules:** tentukan apakah kewajiban berlaku global atau khusus teknologi. Perbarui file aturan yang sudah memiliki topik tersebut. Untuk aturan baru, ikuti ketentuan repository tentang pendaftaran pada `AGENTS.md`; jangan membuat lokasi aturan baru tanpa memeriksa konvensi.
2. **Skill:** perbarui Skill pemilik topik untuk pengetahuan yang dapat digunakan kembali pada pelaksanaan topik tersebut, termasuk pengetahuan domain/provider khusus yang ditemukan dari satu proyek. Periksa seluruh indeks yang berlaku dan baca Skill kandidat penuh. Buat Skill baru hanya jika kebutuhan berulang, pemicu dan tanggung jawabnya berbeda, serta belum ada Skill yang dapat diperluas.
3. **Dokumentasi/referensi:** pilih direktori dokumentasi yang sesuai dengan struktur repository. Perbarui dokumen yang sudah ada jika topiknya sama. Dokumentasi menyimpan uraian, spesifikasi, riset, dan bukti; jika hasilnya juga mengubah cara kerja Skill, perbarui Skill pemiliknya secara terpisah.
4. **Command:** periksa command yang sudah ada dan perbarui command pemilik alur tersebut jika lebih tepat daripada membuat duplikat.
5. Jika teknologi atau pemilik tidak dapat dipastikan dan pilihan akan mengubah cakupan atau perilaku, ajukan satu pertanyaan spesifik kepada pengguna sebelum mengubah file.

### 6. Terapkan perubahan

1. Baca seluruh file target dan aturan/skill pemeliharaan yang relevan sebelum mengedit.
2. Ikuti instruksi repository, skill terkait, format, konvensi penamaan, dan batas izin.
3. Pertahankan informasi lama yang masih benar. Ubah secara minimal, jangan menulis ulang seluruh dokumen tanpa kebutuhan.
4. Tulis pengetahuan secara ringkas, jelas, dapat diterapkan, dan sesuai cakupannya. Sertakan alasan, prasyarat, batasan, serta sumber bukti jika diperlukan.
5. Perbarui referensi silang, indeks skill, atau dokumentasi terkait jika diwajibkan oleh aturan repository.
6. Jangan mengubah file di luar lokasi yang dipilih kecuali sinkronisasi atau referensi terkait memang diwajibkan.

### 7. Verifikasi dan laporkan

1. Baca ulang semua file yang diubah.
2. Pastikan pengetahuan tersimpan pada lokasi yang tepat, tidak duplikat, tidak bertentangan, dan tidak memperluas cakupan tanpa bukti.
3. Jika pengetahuan memengaruhi pelaksanaan suatu topik, pastikan Skill pemilik benar-benar diperbarui. Baca ulang bagian hasil perubahan dan cocokkan dengan perilaku yang diharapkan serta cakupan provider/format yang telah diverifikasi. Jangan menyatakan selesai hanya karena command atau dokumentasi sudah diperbarui. Pastikan tidak ada penulisan ke `MEMORI.md`.
4. Pastikan laporan menyebut Skill yang diperiksa, Skill yang diperbarui, serta alasan eksplisit bila tidak ada Skill yang diubah.
5. Periksa format, tautan, path, indeks, dan referensi silang yang terdampak.
6. Jalankan pemeriksaan atau sinkronisasi yang diwajibkan oleh aturan repository. Jangan menyatakan pemeriksaan berhasil jika tool atau lingkungan tidak tersedia.
7. Laporkan ringkas: pengetahuan yang disimpan, alasan pemilihan lokasi, Skill yang diperiksa/diperbarui, file yang berubah, bukti/verifikasi, konfirmasi bahwa tidak ada penulisan ke `MEMORI.md`, serta keterbatasan yang belum diselesaikan.

## Batasan

- Jangan memasukkan semua pengetahuan ke Skill. Namun, jangan menolak pembaruan Skill hanya karena pengetahuan berasal dari satu kasus/proyek/provider; nilai apakah pengetahuan itu akan mengubah pelaksanaan Skill pada kesempatan berikutnya.
- Jangan menganggap penyimpanan di dokumentasi cukup jika pengetahuan tersebut merupakan prosedur/standar berulang milik Skill.
- Jangan menulis pengetahuan apa pun ke `MEMORI.md`, termasuk memori global dan memori proyek, saat memakai command ini.
- Jangan memasukkan seluruh percakapan atau dump log ke file pengetahuan.
- Jangan menyimpan informasi yang belum diverifikasi sebagai fakta atau aturan.
- Jangan membuat rules, skill, dokumentasi, atau command baru bila pembaruan terhadap pemilik yang sudah ada lebih tepat.
- Jangan melakukan perubahan tanpa izin yang diwajibkan. Jangan commit atau push kecuali pengguna memintanya secara eksplisit.
- Jika lokasi penyimpanan tetap ambigu, berhenti pada bagian yang bergantung pada keputusan pengguna dan tanyakan secara spesifik.

## Keluaran

Sampaikan:
- Klasifikasi pengetahuan dan bukti/verifikasinya.
- Lokasi yang dipilih (Rules, Skill, Dokumentasi/referensi, atau Command) beserta alasan singkat.
- Skill yang diperiksa, diperbarui, atau tidak diubah beserta alasannya.
- File yang dibuat atau diperbarui.
- Konfirmasi bahwa tidak ada penulisan ke `MEMORI.md`.
- Sinkronisasi dan pemeriksaan yang berhasil, gagal, atau belum dapat dijalankan.
