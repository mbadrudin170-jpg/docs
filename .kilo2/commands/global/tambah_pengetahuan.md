---
description: 'Audit dan tingkatkan Rules atau Skill pada setiap pemanggilan berdasarkan kesalahan, celah, dan peluang perbaikan yang terverifikasi.'
---

# Tambah Pengetahuan

## Tujuan

Melakukan perbaikan berkelanjutan terhadap Rules atau Skill berdasarkan pekerjaan, kesalahan, koreksi pengguna, dan celah prosedur yang ditemukan. Setiap pemanggilan wajib menerapkan minimal satu peningkatan bermakna pada Rules atau Skill pemilik topik; bukan hanya menyimpan pengetahuan baru. Jika tidak ada pengetahuan baru, lakukan audit proaktif untuk menemukan instruksi yang ambigu, tahapan yang terlewat, batasan yang belum jelas, atau validasi yang lemah. Dokumentasi/referensi dan Command bukan lokasi akhir penyimpanan pengetahuan.

## Prinsip Perbaikan Berkelanjutan (Wajib)

Setiap pemanggilan command ini wajib menghasilkan **minimal satu perubahan bermakna pada Rules atau Skill** yang relevan. Jangan mengakhiri proses hanya dengan menyatakan tidak ada pengetahuan baru.

Bentuk peningkatan yang dapat diterapkan:

- **Penambahan:** memasukkan fakta atau prosedur baru yang sudah diverifikasi.
- **Penegasan:** memperkuat kewajiban yang terbukti sering terlewat.
- **Perjelasan:** menghilangkan instruksi ambigu atau tafsir ganda.
- **Penyempurnaan:** memperbaiki urutan kerja, prasyarat, atau pembagian tanggung jawab.
- **Pencegahan:** menambahkan batas, kondisi berhenti, atau penanganan kegagalan agar kesalahan tidak berulang.
- **Validasi:** menambahkan pemeriksaan hasil yang dapat membuktikan pekerjaan benar.
- **Konsolidasi:** menyelesaikan duplikasi atau konflik tanpa menghilangkan ketentuan yang masih diperlukan.

Perubahan dinilai bermakna bila memperjelas perilaku yang harus dilakukan, kondisi pemicunya, hasil yang diharapkan, atau cara memverifikasinya. Utamakan instruksi operasional yang menyebut tindakan, bukti hasil, dan respons ketika pemeriksaan gagal.

Jika kesalahan terjadi meskipun instruksi serupa sudah ada, jangan sekadar mengulang kalimat yang sama. Cari penyebab kegagalan dan perkuat mekanisme yang relevan, misalnya urutan wajib, pemeriksaan sebelum lanjut, kriteria lulus/gagal, atau kewajiban melaporkan bukti. Jangan menganggap pengulangan teks otomatis membuat instruksi lebih dipatuhi.

Jika tidak ada pengetahuan baru atau kesalahan eksplisit, lakukan audit proaktif pada Rules/Skill pemilik topik. Periksa sekurang-kurangnya:

- pemicu dan cakupan instruksi;
- prasyarat serta urutan langkah;
- kasus tepi, variasi provider, format, dan jenis file yang relevan;
- fallback ketika sumber, tool, atau akses tidak tersedia;
- kriteria validasi dan bukti penyelesaian;
- konflik, duplikasi, atau istilah yang berpotensi disalahartikan.

Jangan membuat perubahan kosmetik, mengganti sinonim tanpa memperbaiki makna, menambahkan catatan kasus sekali pakai, atau mengubah file yang tidak berkaitan hanya untuk menghasilkan diff. Jangan menghitung perubahan pada command ini, laporan, README, dokumentasi, atau MEMORI.md sebagai pemenuhan kewajiban; peningkatan wajib harus benar-benar diterapkan pada Rules atau Skill pemilik topik.

## Larangan: Penulisan ke MEMORI.md

- Command ini tidak boleh menulis ke `MEMORI.md` global maupun `memori/repos/<nama-repository>.md`.
- Simpan pengetahuan hanya di **Rules** atau **Skill** sesuai sifat dan cakupannya.
- Jika informasi tidak cocok dengan Rules atau Skill, jangan dipaksakan ke `MEMORI.md` atau ke Dokumentasi/referensi/Command; hentikan dan tanyakan keputusan pengguna atau cari pemilik topik yang lebih tepat.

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

| Lokasi    | Simpan di sini jika                                                                                                                                                                                                                                                                | Contoh                                                                                                               |
| --------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| **Rules** | Berupa kewajiban, larangan, batasan, atau keputusan operasional yang wajib diketahui dan dipatuhi pada setiap pekerjaan dalam cakupannya, bahkan sebelum topik terkait muncul.                                                                                                     | Batas keamanan global, aturan persetujuan sebelum mengubah kode, atau larangan build pada jenis proyek tertentu.     |
| **Skill** | Berupa pengetahuan, metode, prosedur, standar keluaran, atau panduan yang diperlukan ketika topik/keahlian tertentu dikerjakan dan dapat digunakan kembali pada pelaksanaan berikutnya. Cakupannya boleh lintas repository, lintas proyek, satu domain khusus, atau satu provider. | Prosedur integrasi Expo Modules, debugging SQLite, standar tag TTS untuk arahan voice, atau pola implementasi fitur. |

**Larangan lokasi:** Command ini hanya boleh menulis ke Rules atau Skill. Command ini tidak boleh menulis ke `MEMORI.md` global maupun memori proyek, dan tidak boleh memakai Dokumentasi/referensi atau Command sebagai lokasi akhir untuk pengetahuan apa pun.

**Tes pembeda utama:**

- Jika AI wajib mengetahui dan mematuhinya pada setiap pekerjaan dalam cakupan, pilih **rules**. Jika hanya perlu diketahui saat topik muncul, jangan jadikan rules.
- Jika AI perlu memuat panduan ketika mengerjakan topik tertentu, pilih **skill**. Pengetahuan tidak harus berlaku lintas repository agar layak masuk Skill; cukup bila pengetahuan itu memperbaiki prosedur atau standar yang akan digunakan kembali setiap kali keahlian tersebut dijalankan.
- Command ini tidak boleh menggunakan **MEMORI.md** untuk menyimpan pengetahuan apa pun, termasuk konteks antar sesi.
- Jangan membuat salinan pengetahuan yang sama di beberapa lokasi. Bila satu pengetahuan memiliki bagian berbeda, pecah hanya jika tiap bagian memang memiliki fungsi dan pemilik yang berbeda; hubungkan dengan referensi seperlunya.

### 3. Klasifikasikan cakupan pengetahuan

Tentukan salah satu cakupan berikut sebelum memilih file tujuan:

- **Global lintas repository:** pengetahuan berlaku tanpa bergantung pada framework atau teknologi tertentu. Aturan yang wajib dipatuhi pada setiap pekerjaan masuk ke Rules global. Pengetahuan teknis yang hanya dibutuhkan saat topik tertentu muncul masuk ke Skill global.
- **Lintas proyek dalam satu teknologi:** pengetahuan berlaku berulang pada semua atau sebagian besar repository yang menggunakan teknologi yang sama, misalnya seluruh proyek React Native Expo atau seluruh proyek Flutter. Pengetahuan teknis, pola implementasi, prosedur, dan temuan yang dapat digunakan ulang wajib dimasukkan ke Skill teknologi terkait, meskipun tidak berlaku untuk repository dengan teknologi lain. Jangan menyimpannya hanya sebagai fakta satu proyek; jika berulang, masukkan ke Skill teknologi terkait.
- **Lintas pelaksanaan dalam satu topik/keahlian:** pengetahuan berlaku setiap kali suatu pekerjaan khusus dilakukan, meskipun hanya berada pada satu domain, satu jenis artefak, atau satu provider. Jika pengetahuan memperbaiki prosedur, standar keluaran, validasi, atau batasan dari Skill yang sudah ada, simpan pada Skill pemilik topik tersebut. Contoh: ketentuan tag yang wajib ada pada seluruh file arahan voice untuk provider tertentu ditempatkan pada Skill yang mengatur pembuatan file arahan voice; jangan menaruhnya sebagai catatan proyek sekali pakai.
- **Khusus proyek:** pengetahuan hanya berupa fakta, pilihan, nilai konfigurasi, atau keputusan satu kali yang tidak mengubah cara kerja yang dapat digunakan ulang. Command ini tidak punya lokasi valid untuk hal itu; jangan dipaksakan ke Rules atau Skill, jangan gunakan `MEMORI.md`, dan hentikan untuk menanyakan keputusan pengguna bila memang perlu direkam. Jika temuan proyek mengungkap prosedur/standar yang berguna pada pelaksanaan topik berikutnya, klasifikasikan sebagai pengetahuan Skill, bukan otomatis sebagai pengetahuan khusus proyek.

Jika pengetahuan berlaku untuk Expo dan Flutter, periksa apakah prinsipnya benar-benar sama. Gunakan Skill global bila konsep dan prosedurnya sama lintas teknologi. Jika API, implementasi, atau batasannya berbeda, masukkan versi yang sesuai ke Skill Expo dan Skill Flutter masing-masing. Jangan menyalin instruksi yang tidak cocok antar teknologi.

Untuk domain yang memiliki Skill khusus (misalnya produksi video, animasi, voice-over, atau integrasi provider), gunakan Skill pemilik domain tersebut walaupun pengetahuan ditemukan saat mengerjakan satu proyek. Letakkan ketentuan universal domain pada bagian umum Skill dan ketentuan khusus provider/format pada bagian provider/format yang sesuai. Jangan menggeneralisasi ketentuan satu provider ke provider lain tanpa bukti.

Pengecualian: kewajiban atau larangan yang harus diketahui dan dipatuhi pada setiap pekerjaan dalam cakupan, tanpa menunggu topik tertentu muncul, tetap ditempatkan pada Rules sesuai cakupan global atau teknologinya. Skill digunakan untuk panduan teknis yang dimuat saat topik terkait dikerjakan.

### 4. Pastikan root workspace dan sumber kanonis

Sebelum menyatakan Rules atau Skill tidak tersedia, temukan lokasi sumber yang benar. Jangan hanya memeriksa folder target atau root repository aktif.

1. Identifikasi root workspace, root repository aktif, lokasi file yang sedang dikerjakan, serta direktori induk yang instruksinya berlaku.
2. Periksa `AGENTS.md`, `.gitmodules`, status submodule, dan symlink yang relevan. Ikuti symlink sampai ke target sebenarnya bila akses tersedia.
3. Periksa `.agents/` pada repository aktif dan root induk yang berlaku. Jika repository menggunakan submodule atau symlink `docs/`, periksa sumber kanonis `docs/.agents/` atau path hasil resolusi symlink tersebut.
4. Baca Rules, indeks, dan Skill dari sumber kanonis yang benar. Bedakan file yang tidak ada, symlink putus, submodule belum tersedia, akses ditolak, dan tool pembaca gagal.
5. Jangan menyimpulkan Rules/Skill tidak tersedia hanya karena `<root-repository-aktif>/.agents/` tidak ditemukan. Jangan menebak path; buktikan dari konfigurasi dan filesystem aktual.
6. Jika sumber kanonis tidak dapat dijangkau, laporkan setiap path yang benar-benar diperiksa dan jenis hambatannya. Jangan mengklaim semua Rules/Skill sudah diaudit atau dimuat.

### 5. Telusuri dampak dan pemilik Skill

Lakukan pemeriksaan ini sebelum memutuskan bahwa pengetahuan cukup disimpan di Rules atau Skill.

1. Rumuskan perubahan perilaku yang diharapkan: apa yang sebelumnya terlewat/salah, apa yang seharusnya dilakukan AI, dan pada kondisi apa ketentuan itu berlaku.
2. Cari seluruh indeks Skill yang relevan dan evaluasi semua entri yang berpotensi menjadi pemilik topik. Jangan hanya mencari kata yang sama dengan temuan; periksa Skill berdasarkan tanggung jawabnya, termasuk Skill yang menghasilkan atau memvalidasi artefak terkait.
3. Baca penuh SKILL.md kandidat yang relevan beserta referensi wajib yang berlaku. Tentukan Skill pemilik berdasarkan tugas yang diatur, bukan hanya nama file atau tempat masalah ditemukan. Setelah Skill kandidat teridentifikasi, wajib memuat dan membaca penuh SKILL.md-nya sebelum menentukan perubahan atau mengedit; jangan hanya membaca sebagian atau mengandalkan indeks/deskripsi.
4. Telusuri cakupan dampak: semua provider, format keluaran, jenis file, tahap proses, dan variasi alur yang disebut pengguna atau tercakup oleh prosedur Skill. Bedakan ketentuan universal dari ketentuan khusus provider. Gunakan bukti dari instruksi pengguna, file, dokumentasi, atau hasil pemeriksaan; jangan menganggap satu contoh berlaku untuk semua.
5. **Wajib perbarui Skill pemilik topik** jika pengetahuan baru memperbaiki, melengkapi, atau mengoreksi prosedur, standar keluaran, validasi, batasan, atau keputusan yang akan digunakan kembali saat Skill tersebut dijalankan. Kewajiban ini tetap berlaku meskipun temuan berasal dari satu proyek, satu kasus, atau satu provider, selama ketentuannya relevan untuk pelaksanaan topik berikutnya.
6. Tempatkan pengetahuan pada bagian paling tepat di Skill: aturan umum untuk ketentuan lintas provider; bagian provider/format untuk ketentuan khusus; bagian validasi/checklist untuk persyaratan pemeriksaan. Jika ada beberapa Skill dengan tanggung jawab berbeda yang terdampak, perbarui masing-masing hanya untuk bagian yang menjadi tanggung jawabnya dan gunakan referensi silang agar tidak menggandakan isi.
7. Jangan menganggap menambahkan catatan di lokasi lain sudah menggantikan pembaruan Skill atau Rules. Jika Skill pemilik seharusnya berubah tetapi belum diperbarui, pekerjaan belum lengkap.
8. Jika tidak ada Skill yang sesuai, baru pertimbangkan membuat Skill baru setelah memastikan kebutuhan berulang, pemicu dan tanggung jawabnya berbeda, serta tidak ada Skill lama yang dapat diperluas. Jika pengetahuan benar-benar hanya fakta/keputusan satu kali yang tidak mengubah cara kerja berulang, jangan memaksakannya ke Skill.
9. Catat Skill yang diperiksa, Skill yang diperbarui, dan alasan jika kandidat tidak diubah. Jika pemilik atau cakupan tetap tidak dapat dipastikan dan akan mengubah hasil secara material, ajukan satu pertanyaan spesifik sebelum mengedit.

### 6. Periksa pemilik dan cakupan

1. **Rules:** tentukan apakah kewajiban berlaku global atau khusus teknologi. Perbarui file aturan yang sudah memiliki topik tersebut. Untuk aturan baru, ikuti ketentuan repository tentang pendaftaran pada `AGENTS.md`; jangan membuat lokasi aturan baru tanpa memeriksa konvensi.
2. **Skill:** perbarui Skill pemilik topik untuk pengetahuan yang dapat digunakan kembali pada pelaksanaan topik tersebut, termasuk pengetahuan domain/provider khusus yang ditemukan dari satu proyek. Periksa seluruh indeks yang berlaku dan baca Skill kandidat penuh. Buat Skill baru hanya jika kebutuhan berulang, pemicu dan tanggung jawabnya berbeda, serta belum ada Skill yang dapat diperluas.
3. Jika teknologi atau pemilik tidak dapat dipastikan dan pilihan akan mengubah cakupan atau perilaku, ajukan satu pertanyaan spesifik kepada pengguna sebelum mengubah file.

### Kepatuhan terhadap persetujuan dan keputusan pengguna

Jika pengguna menyetujui rekomendasi konkret yang diajukan dalam proses ini (misalnya dengan "setuju", "oke kerjakan", atau ungkapan setara yang jelas merujuk pada usulan), lanjutkan pelaksanaan seluruh langkah yang tercakup dalam persetujuan tersebut. Jangan memperlakukan persetujuan sebagai izin untuk menganalisis saja, lalu menolak tindakan yang sebelumnya direkomendasikan dengan alasan batasan yang dibuat oleh command ini. Jangan mengubah pilihan eksplisit pengguna menjadi beberapa alternatif atau mempertahankan opsi yang telah ditolak.

Sebelum menerapkan, cocokkan tindakan dengan cakupan persetujuan dan aturan berprioritas lebih tinggi. Jika ada konflik nyata, risiko baru, prasyarat yang belum terpenuhi, atau bagian usulan yang ambigu, hentikan hanya bagian yang terdampak, jelaskan konflik/bukti spesifik, dan ajukan satu klarifikasi yang diperlukan. Jangan mengabaikan bagian lain yang sudah jelas disetujui. Catat keputusan pengguna sebagai keputusan, bukan hipotesis; jangan memperluasnya menjadi standar lintas proyek/provider kecuali cakupannya memang dinyatakan atau disetujui.

### 7. Terapkan perubahan

1. Baca seluruh file target dan aturan/skill pemeliharaan yang relevan sebelum mengedit.
2. Ikuti instruksi repository, skill terkait, format, konvensi penamaan, dan batas izin.
3. Pertahankan informasi lama yang masih benar. Ubah secara minimal, jangan menulis ulang seluruh dokumen tanpa kebutuhan.
4. Tulis pengetahuan secara ringkas, jelas, dapat diterapkan, dan sesuai cakupannya. Sertakan alasan, prasyarat, batasan, serta sumber bukti jika diperlukan.
5. Perbarui referensi silang dan indeks skill bila diwajibkan oleh aturan repository.
6. Jangan mengubah file di luar lokasi yang dipilih kecuali sinkronisasi atau referensi terkait memang diwajibkan.

### 8. Verifikasi dan laporkan

1. Baca ulang semua file yang diubah.
2. Pastikan pengetahuan tersimpan pada lokasi yang tepat, tidak duplikat, tidak bertentangan, dan tidak memperluas cakupan tanpa bukti.
3. Jika pengetahuan memengaruhi pelaksanaan suatu topik, pastikan Skill pemilik benar-benar diperbarui. Baca ulang bagian hasil perubahan dan cocokkan dengan perilaku yang diharapkan serta cakupan provider/format yang telah diverifikasi. Jangan menyatakan selesai hanya karena command ini sudah diperbarui. Pastikan tidak ada penulisan ke `MEMORI.md`.
4. Pastikan minimal satu peningkatan bermakna benar-benar diterapkan pada Rules atau Skill. Perubahan pada command ini saja tidak memenuhi kewajiban tersebut.
5. Pastikan laporan menyebut Rules/Skill yang diperiksa dan diperbarui, serta alasan dan bukti untuk setiap kandidat relevan yang tidak diubah.
6. Periksa format, tautan, path, indeks, dan referensi silang yang terdampak.
7. Jalankan pemeriksaan atau sinkronisasi yang diwajibkan oleh aturan repository. Jangan menyatakan pemeriksaan berhasil jika tool atau lingkungan tidak tersedia.
8. Laporkan ringkas: pengetahuan yang disimpan, alasan pemilihan lokasi, Skill yang diperiksa/diperbarui, file yang berubah, bukti/verifikasi, konfirmasi bahwa tidak ada penulisan ke `MEMORI.md`, serta keterbatasan yang belum diselesaikan.

## Batasan

- Jangan memasukkan semua pengetahuan ke Skill. Namun, jangan menolak pembaruan Skill hanya karena pengetahuan berasal dari satu kasus/proyek/provider; nilai apakah pengetahuan itu akan mengubah pelaksanaan Skill pada kesempatan berikutnya.
- Jangan menulis pengetahuan apa pun ke `MEMORI.md`, termasuk memori global dan memori proyek, saat memakai command ini.
- Jangan memasukkan seluruh percakapan atau dump log ke file pengetahuan.
- Jangan menyimpan informasi yang belum diverifikasi sebagai fakta atau aturan.
- Jangan membuat rules atau skill baru bila pembaruan terhadap pemilik yang sudah ada lebih tepat.
- Jangan melakukan perubahan tanpa izin yang diwajibkan. Jangan commit atau push kecuali pengguna memintanya secara eksplisit.
- Jika lokasi penyimpanan tetap ambigu, berhenti pada bagian yang bergantung pada keputusan pengguna dan tanyakan secara spesifik.

## Kondisi Selesai, Hambatan, dan Pelaporan

Command baru dianggap selesai jika minimal satu peningkatan bermakna telah diterapkan pada Rules atau Skill pemilik topik, dibaca ulang, dan diverifikasi. Penambahan informasi baru tidak diwajibkan; peningkatan dapat berupa penegasan, perjelasan, penyempurnaan prosedur, pencegahan, validasi, atau konsolidasi yang memiliki alasan jelas.

Jika tidak ada temuan baru, jangan berhenti. Selesaikan audit proaktif pada Rules/Skill yang relevan, pilih celah paling berdampak dan paling sempit cakupannya, lalu perbaiki pemiliknya. Bila satu kesalahan telah berulang, prioritaskan perbaikan yang mencegah pengulangan, bukan sekadar mencatat bahwa kesalahan pernah terjadi.

Jika perubahan tidak dapat diterapkan karena sumber kanonis tidak dapat diakses, izin tidak tersedia, konflik aturan belum dapat diselesaikan, atau tidak ada cara aman untuk membuktikan perubahan, jangan membuat edit palsu atau mengklaim command selesai. Laporkan penyebab spesifik, path dan sumber yang diperiksa, perubahan yang terhambat, serta satu keputusan yang diperlukan untuk melanjutkan. Kondisi ini adalah hambatan pekerjaan, bukan hasil normal berupa "tidak ada pengetahuan baru".

Laporan harus membedakan:

- kesalahan atau celah yang ditemukan dan bukti pendukungnya;
- jenis peningkatan yang diterapkan serta dampak perilaku yang diharapkan;
- Rules/Skill pemilik yang diperiksa dan diperbarui;
- Rules/Skill kandidat yang tidak diubah beserta alasannya;
- file yang berubah dan hasil pembacaan ulang/verifikasi;
- konfirmasi tidak ada penulisan ke `MEMORI.md`;
- sinkronisasi/pemeriksaan yang berhasil, gagal, atau belum dapat dijalankan.

Jangan mengklaim kesalahan sudah dicegah sepenuhnya hanya karena instruksi diperbarui. Nyatakan bahwa instruksi telah diperkuat; efektivitasnya baru terbukti setelah diterapkan dan diverifikasi pada pelaksanaan berikutnya.

Sampaikan:

- Klasifikasi pengetahuan dan bukti/verifikasinya.
- Lokasi yang dipilih (Rules atau Skill) beserta alasan singkat.
- Skill yang diperiksa, diperbarui, atau tidak diubah beserta alasannya.
- File yang dibuat atau diperbarui.
- Konfirmasi bahwa tidak ada penulisan ke `MEMORI.md`.
- Sinkronisasi dan pemeriksaan yang berhasil, gagal, atau belum dapat dijalankan.
