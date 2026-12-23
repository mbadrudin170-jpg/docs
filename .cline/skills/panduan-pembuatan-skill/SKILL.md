---
name: panduan-pembuatan-skill
description: Gunakan skill ini ketika agent perlu merancang atau mengelola definisi skill berbasis SKILL.md: membuat skill baru; memperbarui, meninjau, mengaudit, memindahkan, atau menyusun ulang skill yang ada; menentukan apakah kebutuhan baru harus menjadi skill tersendiri atau menjadi bagian dari skill pemilik yang sudah ada; serta memperbaiki nama, frontmatter, struktur, pemicu, cakupan, referensi, dan pendaftaran pada indeks. Muat skill ini sebelum mengubah isi atau metadata SKILL.md, sebelum memutuskan kepemilikan topik lintas skill global dan skill teknologi, dan saat memeriksa apakah deskripsi skill cukup akurat untuk membantu agent memilih skill yang tepat. Skill ini mencakup standar kualitas deskripsi frontmatter, batas cakupan global/global-code/Flutter/React Native Expo, struktur dokumen, konsistensi indeks, dan sinkronisasi mirror. Gunakan hanya untuk pengelolaan instruksi skill; bukan untuk mengubah kode aplikasi, menulis aturan agent atau command (gunakan panduan khusus masing-masing), atau menjalankan prosedur teknis yang menjadi isi skill lain.
metadata:
  scope: global
  category: skill-management
---

# Panduan Pembuatan Skill

## Tujuan
Menjamin skill memiliki format, nama, dan struktur konsisten agar mudah ditemukan, dimuat, dan digunakan sesuai topik.

## Lokasi file skill
Setiap skill ditempatkan di `.agents/skills/<folder>/<nama-skill>/SKILL.md`.
Folder `<folder>` mengikuti nilai `metadata.scope`. Scope inti yang tersedia: `global`, `global-code`, `flutter`, dan `react_expo`.

## Cakupan Skill

Cakupan skill ditentukan oleh `metadata.scope` dan harus konsisten dengan folder sumber serta indeksnya:

- `global`: berlaku lintas aktivitas, repository, bahasa, dan framework. Skill tetap dimuat hanya jika isi dan pemicunya relevan dengan unit pekerjaan.
- `global-code`: berlaku untuk pekerjaan pemrograman lintas bahasa dan framework, misalnya analisis, penulisan, debugging, pengujian, dan pemeliharaan kode. Tidak digunakan untuk pekerjaan non-koding.
- `flutter`: khusus pekerjaan yang menggunakan atau menyentuh Flutter.
- `react_expo`: khusus pekerjaan yang menggunakan atau menyentuh React Native Expo.
- Scope domain/teknologi lain boleh ditambahkan bila diperlukan, tetapi harus memiliki folder sumber dan file indeks yang sesuai. Contoh `video-production` hanya berlaku setelah struktur tersebut benar-benar dibuat.

Nilai `scope` bukan kategori keahlian. `metadata.category` mengelompokkan fungsi skill, misalnya `coding`, `debugging`, `documentation`, atau `video-production`; karena itu `coding` tidak boleh digunakan sebagai scope. Skill tidak boleh dibatasi untuk satu repository tertentu. Nama repository, path, basis data, atau konfigurasi proyek hanya boleh digunakan sebagai contoh terpasang yang diberi label jelas, disertai pola umum tanpa nilai repository.

## Kapan membuat skill baru dan kapan memperbarui yang ada
1. Periksa seluruh indeks dan description frontmatter skill relevan (global + teknologi pendamping + skill area pendukung).
2. Jika skill ada, perbarui skill tersebut. Jangan mengulang kewajiban atau memindahkan kepemilikan topik tanpa update indeks rujukan.
3. Jika pengetahuan tersebar fragment per skill area, perbaiki di skill area pemilik. Bukan alasan buat skill umum mengulang isi area.
4. Skill baru layak bila kebutuhan berulang, pemicu berbeda dari skill ada, dan punya metode bersama belum dimiliki skill mana pun. Bila syarat belum terpenuhi, laporkus ke pengguna jangan buat otomatis.
5. Pastikan nama skill baru belum dipakai skill lain pada kategori apa pun (salinan datar gabung kategori jadi satu folder, nama sama menimpa).
6. Ikuti uji wajib tiap saat di skill panduan-pembuatan-aturan; jangan menyalin teks kewajibannya ke skill ini.

## Aturan nama skill
Hanya huruf kecil `a-z`, angka `0-9`, dan tanda hubung `-` sebagai pemisah. Boleh: `skill-index`, `pencari-paket`, `setup-tabs-expo-router`. Dilarang underscore `_`, spasi, huruf besar.

## Standar Deskripsi Skill

Field `description` pada frontmatter bukan sekadar ringkasan judul atau kalimat pemicu yang umum. Deskripsi adalah metadata utama yang membantu agent memutuskan apakah suatu skill harus dimuat sebelum bekerja. Karena itu, **setiap skill wajib memiliki deskripsi yang sangat detail, spesifik, dan cukup mandiri untuk dipakai memilih skill tanpa harus menebak dari nama folder atau nama skill**.

### Informasi yang wajib dijelaskan

Setiap deskripsi harus menjelaskan unsur-unsur berikut sesuai konteks skill:

1. **Fungsi dan tujuan utama:** bidang pekerjaan atau masalah spesifik yang menjadi tanggung jawab skill, bukan sekadar kategori luas seperti "pengembangan aplikasi" atau "mengelola kode".
2. **Pemicu pemuatan:** kondisi, permintaan, gejala, atau jenis tugas konkret yang membuat agent wajib memuat skill. Sebutkan variasi pekerjaan yang relevan, seperti membuat, memperbaiki, meninjau, mendiagnosis, mengaudit, mengonfigurasi, atau memverifikasi jika memang ditangani.
3. **Cakupan pekerjaan:** objek, artefak, lapisan sistem, konsep, teknologi, atau tahapan yang benar-benar ditangani. Cantumkan teknologi hanya jika skill memang berlaku khusus untuk teknologi tersebut.
4. **Contoh konteks yang dapat dikenali:** istilah, fitur, masalah, operasi, atau bentuk permintaan yang mungkin digunakan pengguna ketika membutuhkan skill. Gunakan istilah teknis dan sinonim yang relevan agar pemicu tidak hanya cocok dengan satu frasa.
5. **Peran dan hasil yang diharapkan:** jelaskan apa yang dipandu atau dipastikan oleh skill, misalnya keputusan desain, perubahan terarah, pemeriksaan, validasi, atau hasil kerja yang konsisten. Jangan mengklaim hasil yang tidak dapat dijamin oleh prosedurnya.
6. **Batas cakupan:** jelaskan hal yang tidak ditangani atau kapan agent harus memilih skill lain jika ada potensi tumpang tindih. Sebutkan nama skill lain hanya bila perbedaannya nyata dan nama/path tersebut sudah diverifikasi.
7. **Prasyarat atau konteks khusus:** cantumkan syarat penting untuk menggunakan skill, seperti harus membaca konfigurasi, versi dependency, struktur repository, atau sumber referensi terlebih dahulu, jika syarat tersebut menentukan penerapannya.

### Tingkat perincian dan kualitas

- Tulis deskripsi dalam **minimal 4 kalimat substantif** dan umumnya sekitar **60–120 kata**. Deskripsi boleh lebih panjang bila ruang lingkupnya memang kompleks; jangan menambah kalimat hanya untuk memenuhi hitungan.
- Gunakan kalimat operasional yang menjelaskan kapan skill dimuat dan pekerjaan apa yang dicakup. Hindari deskripsi yang hanya berbentuk "Gunakan saat mengerjakan X" tanpa rincian masalah, tindakan, dan batasannya.
- Buat deskripsi cukup spesifik untuk membedakan skill dari skill lain yang namanya mirip atau menangani tahap berdekatan. Jika dua skill memiliki cakupan beririsan, jelaskan pembeda tanggung jawabnya.
- Sebutkan beberapa contoh tugas atau kondisi konkret yang mewakili cakupan skill, tetapi jangan mengubah deskripsi menjadi daftar panjang semua isi prosedur.
- Jangan menyalin seluruh langkah, checklist, larangan, tutorial, atau contoh implementasi dari isi `SKILL.md` ke `description`. Metadata harus menjelaskan sinyal pemuatan dan batas tanggung jawab; prosedur lengkap tetap berada pada bagian isi skill.
- Hindari kata kunci yang sekadar ditumpuk, klaim kemampuan yang belum diverifikasi, cakupan yang terlalu luas, dan kalimat promosi yang tidak membantu pemilihan skill.
- Gunakan Bahasa Indonesia. Pertahankan nama API, framework, library, istilah teknis, dan nama file dalam bentuk aslinya jika diperlukan agar agent dapat mengenalinya.
- Untuk skill `global`, jelaskan cakupan lintas framework dan jangan menjadikan API khusus satu framework sebagai kewajiban global. Untuk skill `flutter` atau `react_expo`, sebutkan teknologi dan konteks spesifik yang memang ditanganinya.
- Jangan menetapkan batas jumlah karakter yang kaku. Utamakan kelengkapan informasi dan ketepatan pemicu daripada memperpanjang deskripsi secara artifisial.

### Uji kelayakan deskripsi

Sebelum menyimpan atau memperbarui deskripsi, lakukan uji berikut:

1. **Uji pemilihan:** dari deskripsi saja, agent dapat mengenali beberapa contoh permintaan yang jelas mengharuskan skill dimuat.
2. **Uji pembeda:** agent dapat membedakan setidaknya satu tugas yang mirip tetapi menjadi tanggung jawab skill lain atau berada di luar cakupan skill ini.
3. **Uji konteks:** prasyarat penting dan cakupan teknologi tidak menimbulkan asumsi yang keliru.
4. **Uji kemandirian:** deskripsi tetap dapat dipahami tanpa membuka nama folder, isi indeks, atau isi prosedur skill.
5. **Uji kesesuaian:** setiap klaim di deskripsi didukung oleh isi aktual `SKILL.md`; jangan menjanjikan prosedur atau kemampuan yang tidak tersedia.

Jika salah satu uji gagal, perbaiki deskripsi sebelum menyimpan skill. Setelah itu, salin deskripsi yang sama ke entri `skill_index`; jangan meringkas, mengembangkan versi berbeda, atau memangkas rincian ketika mendaftarkannya.

## Identitas dan format frontmatter
Setiap file `SKILL.md` harus diawali frontmatter YAML yang valid. `name` dan `description` wajib diisi; identitas cakupan dan bidang keahlian diletakkan di dalam `metadata`.

```yaml
---
name: nama-skill
description: >-
  Deskripsi detail yang menjelaskan tujuan, pemicu konkret, cakupan pekerjaan,
  hasil yang dipandu, prasyarat, dan batas penggunaan skill.
metadata:
  scope: global
  category: skill-management
---
```

Field identitas:
- `metadata.scope`: cakupan penerapan skill. Nilai inti: `global`, `global-code`, `flutter`, atau `react_expo`; scope tambahan hanya boleh digunakan jika folder sumber dan indeksnya tersedia.
- `metadata.category`: bidang keahlian skill, misalnya `coding`, `debugging`, `architecture`, `testing`, `video-production`, `audio-production`, `documentation`, `skill-management`, `research`, `automation`, `workflow`, `security`, atau `data`. Gunakan kategori paling spesifik yang masih dapat dipakai konsisten. Jika belum ada kategori yang sesuai, pilih istilah baru yang singkat, deskriptif, huruf kecil, dan menggunakan tanda hubung.

`scope` dan `category` wajib ditulis di dalam `metadata`, bukan sebagai field terpisah di tingkat teratas. Keduanya adalah metadata klasifikasi; jangan menganggapnya otomatis membatasi pemanggilan skill kecuali mekanisme pemuatan agent memang menerapkan pembatasan tersebut. `scope` menjelaskan di mana skill berlaku, sedangkan `category` menjelaskan bidang keahliannya. Contohnya, skill coding lintas framework menggunakan `scope: global-code` dan `category: coding`; skill lintas aktivitas menggunakan `scope: global`; skill khusus Flutter menggunakan `scope: flutter` dan `category: coding`.

Jangan gunakan `project-specific` sebagai nilai `scope` dalam repository ini karena standar repository melarang skill yang hanya berlaku untuk satu repository. Jangan menambahkan field metadata lain tanpa kebutuhan yang jelas dan tanpa memastikan kompatibilitasnya dengan runtime yang digunakan.

Field `description` harus berupa string YAML yang valid. Scalar terlipat (`>-`) boleh digunakan agar deskripsi panjang mudah dibaca, selama hasil string-nya tetap satu paragraf yang utuh.

## Struktur wajib file SKILL.md
Setiap skill harus mencakup (bahasa Indonesia):
1. `# <Judul Skill>` — judul sesuai nama skill
2. `## Tujuan` — tujuan singkat penggunaan skill
3. `## Format yang dipakai` (opsional) — format file atau pola hasil
4. `## Pola` (opsional) — contoh kode/pola
5. `## Langkah` — langkah-langkah penggunaan skill
6. `## Pemicu penggunaan` — kondisi kapan skill dipanggil
7. `## Yang tidak dilakukan` — hal dilarang dalam skill
8. `## Aturan wajib` — aturan keras harus dipatuhi

## Pendaftaran ke skill_index
Setiap skill baru wajib didaftarkan di `.agents/rules/skill_index/<folder>.md` sesuai folder:
- Global → `global.md`
- Global Code → `global-code.md`
- Flutter → `flutter.md`
- React Native Expo → `react_expo.md`
- Scope domain/teknologi lain → `<scope>.md` setelah indeksnya dibuat

Format entri: `- `nama-skill` — <deskripsi lengkap yang sama dengan frontmatter> — .agents/skills/<folder>/<nama-skill>/SKILL.md`. Deskripsi harus disalin utuh dari frontmatter, bukan diringkas atau dipersingkat.
Untuk builtin (mis. `kilo-config`), tambahkan keterangan `builtin`.

## Aturan wajib
1. Selalu gunakan bahasa Indonesia.
2. Nama skill hanya boleh huruf kecil, angka, tanda hubung (tanpa underscore).
3. Setiap skill wajib punya file `SKILL.md` dengan frontmatter `name`, `description`, `metadata.scope`, dan `metadata.category`. `scope` harus sesuai folder sumber dan indeks (`global`, `global-code`, `flutter`, `react_expo`, atau scope khusus yang sudah memiliki folder dan indeks); `category` menjelaskan bidang keahlian. Keduanya berada di dalam objek `metadata`, bukan sebagai field tingkat teratas.
4. Setiap skill baru wajib terdaftar di `.agents/rules/skill_index` sesuai folder.
5. Setiap kali menggunakan skill, wajib memuat/membaca file `SKILL.md`-nya terlebih dahulu.
6. Jangan membuat file kustom di luar `.agents/rules/skill_index/`.
7. Setiap kali membuat, memperbarui, menghapus, memindahkan, mengganti nama, atau mengubah metadata skill (termasuk sinkronisasi `skill_index`), wajib menjalankan `script/buat_clinerules.sh` sebelum pekerjaan selesai agar salinan datar `.cline/skills` dan `.clinerules/rules` selaras penuh dengan sumber kanoniknya, lalu verifikasi hasilnya (jumlah file dan isi salinan sama dengan sumber). Jangan edit salinan di `.cline/skills/` sebagai sumber utama.
8. Cakupan skill mengikuti `metadata.scope`: `global` untuk semua aktivitas lintas framework, `global-code` untuk pekerjaan pemrograman lintas teknologi, `flutter` untuk pekerjaan Flutter, dan `react_expo` untuk pekerjaan React Native Expo. Scope domain/teknologi lain hanya boleh ditambahkan bersama folder dan indeksnya. Skill dilarang dikhususkan untuk satu repo; nilai repo hanya boleh contoh terpasang yang dilabeli jelas dan didampingi pola umum.
9. Sebelum membuat skill baru, periksa kepemilikan topik pada seluruh indeks dan frontmatter skill relevan (termasuk pasangan global dan teknologi pendamping, skill area pendukung). Bila topik sudah ada pemiliknya, perbarui pemiliknya dan jangan buat skill baru yang menumpang tindih.

## Pemicu penggunaan
- Pengguna ingin membuat skill baru.
- Pengguna ingin memperbarui skill yang sudah ada.
- Perlu memutuskan apakah pengetahuan baru memerlukan skill baru atau cukup masuk ke skill yang sudah ada.
- Perlu meninjau apakah skill sudah konsisten dengan standar ini.

## Yang tidak dilakukan
- Jangan membuat deskripsi frontmatter yang hanya berupa judul, slogan, satu kalimat generik, atau tumpukan kata kunci tanpa menjelaskan pemicu dan cakupan.
- Jangan meringkas atau mengubah deskripsi ketika menyalinnya ke `skill_index`; gunakan isi yang sama dengan frontmatter.
- Jangan gunakan underscore atau huruf besar dalam nama skill.
- Jangan buat skill tanpa file `SKILL.md`.
- Jangan lupa mendaftarkan skill baru ke `skill_index`.
- Jangan membuat skill baru bila topiknya sudah dimiliki skill yang ada (termasuk pasangan global dan teknologi pendamping, skill area pendukung); perbarui skill pemiliknya.
- Jangan membuat file `kustom.md` di luar struktur `skill_index`.
- Jangan mengunci skill pada satu repository dengan menuliskan nilai repo tertentu sebagai norma wajib.