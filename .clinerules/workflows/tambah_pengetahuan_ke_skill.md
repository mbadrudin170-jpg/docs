---
description: Tambahkan pengetahuan baru ke skill yang sudah tersedia dan sinkronkan indeks
agent: code
---

# Tambah Pengetahuan ke Skill

## Tujuan

Menambahkan pengetahuan baru yang relevan, terverifikasi, dan dapat digunakan kembali ke skill yang sudah tersedia.

Setiap pembaruan skill wajib menjaga tiga bagian tetap selaras:

1. Isi dan prosedur di file `SKILL.md`.
2. Metadata `name` dan `description` pada frontmatter `SKILL.md`.
3. Entri skill yang sesuai di folder `.agents/rules/skill_index/`.

**Jangan berhenti setelah memperbarui isi `SKILL.md`. Evaluasi metadata dan verifikasi indeks skill sebagai bagian wajib dari pekerjaan.**

Command ini berlaku lintas proyek, repositori, bahasa, framework, SDK, dan teknologi. Temukan lokasi skill serta indeks dari struktur aktual; jangan mengunci command pada satu framework atau pola direktori tertentu.

## 1. Pahami konteks repositori

Sebelum melakukan perubahan:

1. Identifikasi repositori dan direktori kerja aktif.
2. Baca `README.md` di root repositori.
3. Baca instruksi proyek yang berlaku, termasuk `AGENTS.md` dan seluruh aturan di `.agents/rules/`.
4. Inventarisasi seluruh skill dan file indeks sebelum memilih skill target:
   - Temukan seluruh direktori skill dari README, konfigurasi, aturan, indeks, dan struktur repositori aktual. Jangan mengasumsikan skill hanya berada di satu direktori.
   - Gunakan `find` atau alat setara untuk mencari semua file bernama `SKILL.md` pada direktori skill yang ditemukan. Contoh pencarian dari root repositori:
     ```bash
     find . -type d -name .git -prune -o -type d -name node_modules -prune -o -type d -name build -prune -o -type d -name dist -prune -o -type d -name .dart_tool -prune -o -type d -name coverage -prune -o -type f -name SKILL.md -print
     ```
   - Periksa direktori skill yang berupa symlink secara terpisah. Baca target symlink yang sebenarnya tanpa mengikuti symlink secara rekursif atau menimbulkan loop; jangan menghitung satu skill yang sama sebagai beberapa skill hanya karena memiliki alias path.
   - Buat inventaris seluruh skill yang ditemukan, minimal berisi path `SKILL.md`, nilai frontmatter `name`, dan `description`. Baca frontmatter setiap skill untuk menyusun inventaris; jangan hanya mengandalkan nama folder.
   - Temukan seluruh direktori indeks skill dari struktur dan aturan repositori. Daftar semua file di setiap direktori indeks menggunakan `find` atau alat setara, lalu baca isi lengkap setiap file indeks. Jangan hanya membaca file indeks yang diperkirakan relevan.
   - Jika direktori indeks memiliki subdirektori, inventarisasi dan periksa file di dalamnya juga. Abaikan hanya file non-indeks yang jelas tidak relevan berdasarkan format dan aturan repositori.
   - Catat daftar skill dan daftar file indeks yang telah diperiksa. Jika ada lokasi yang tidak dapat diakses atau pembacaan terpotong, nyatakan keterbatasannya.
5. Setelah inventaris selesai, identifikasi lokasi seluruh skill yang berpotensi relevan. Jangan menentukan skill target sebelum daftar skill, metadata, dan seluruh isi file indeks diperiksa.
6. Baca `SKILL.md` dari skill yang berpotensi menjadi target.
7. Baca skill pengelola indeks (misalnya `skill-index`) jika tersedia dan ikuti prosedurnya.

Jika repositori menggunakan submodule, gunakan kondisi submodule sesuai SHA yang dipatok oleh repositori induk.

Jangan mengubah file sebelum memahami struktur dan aturan proyek.

## 2. Identifikasi pengetahuan baru

Ambil pengetahuan dari konteks pekerjaan, hasil analisis, dokumentasi resmi, eksperimen, atau temuan yang diberikan pengguna. Sumber pengetahuan tidak hanya berasal dari error, crash, atau bug, melainkan juga dari keputusan tentang kode itu sendiri. Kelompokkan asal pengetahuan ke salah satu kelompok berikut dan sebutkan kelompoknya saat melaporkan:

- **Kode yang tidak diinginkan:** kode yang ditolak, dihapus, diganti, tidak dipakai lagi, atau dinilai tidak boleh dipakai ulang. Pengetahuan dari kelompok ini berupa pola yang harus dihindari, alasan penolakannya, kondisi yang memicunya, dan pengganti yang dipilih bila ada. Contohnya konstanta beserta lognya yang dihapus karena tidak memberi informasi baru, konfigurasi yang dibatalkan, atau pendekatan yang diganti karena bertentangan dengan keputusan pengguna.
- **Kode yang diinginkan:** kode yang disetujui, dipertahankan, dibuat, diperbaiki, atau dijadikan contoh penerapan. Pengetahuan dari kelompok ini berupa pola yang harus dipakai ulang, alasan pemilihannya, kondisi penerapannya, dan contoh terpasangnya di kode, konfigurasi, atau tes.
- **Temuan teknis:** error, crash, bug, kegagalan tes, atau perilaku tak terduga yang akar penyebabnya sudah terverifikasi dan dapat digunakan kembali pada pekerjaan berikutnya.

Satu pengetahuan dapat berasal dari dua kelompok sekaligus, misalnya kode yang tidak diinginkan beserta kode penggantinya yang diinginkan; catat keduanya dan hubungkan sebagai pola lama dan pola baru, bukan sebagai dua pengetahuan yang berdiri sendiri.

Tentukan:

- Apa pengetahuan baru yang ditemukan?
- Masalah atau keputusan apa yang dapat diselesaikan oleh pengetahuan tersebut?
- Kode yang tidak diinginkan mana yang menjadi sumbernya, bila ada, dan alasan pengguna menolak atau menghapusnya?
- Kode yang diinginkan mana yang menjadi sumbernya atau penggantinya, bila ada, dan alasan pengguna menyetujui atau mempertahankannya?
- Dalam kondisi apa pengetahuan tersebut berlaku?
- Teknologi, framework, atau komponen apa yang terkait?
- Apakah pengetahuan tersebut sudah ada di skill?
- Apakah pengetahuan tersebut dapat digunakan kembali pada pekerjaan berikutnya?

Pisahkan fakta yang sudah diverifikasi dari asumsi, pendapat, dan dugaan. Keputusan pengguna tentang kode yang diinginkan dan yang tidak diinginkan juga termasuk fakta yang perlu dicatat apa adanya, lengkap dengan alasan yang diberikan pengguna bila alasan itu tersedia; jangan menggantinya dengan tebakan agen tentang alasan tersebut.

Jangan memasukkan informasi yang belum jelas kebenarannya sebagai instruksi atau fakta.

## 3. Tentukan skill target

Cari skill yang paling sesuai berdasarkan:

1. Tujuan dan cakupan skill.
2. Deskripsi pada bagian metadata skill.
3. Teknologi atau framework yang dibahas.
4. Tanggung jawab dan prosedur yang diatur skill.
5. Hubungan pengetahuan baru dengan isi skill saat ini.

Periksa juga skill terkait untuk menghindari penyimpanan pengetahuan yang sama di beberapa tempat.

Prioritaskan memperbarui skill yang sudah ada jika pengetahuan tersebut masih termasuk dalam cakupannya.

Jika tidak ada skill yang sesuai:

- Jangan memasukkan pengetahuan ke skill yang tidak berhubungan.
- Jangan membuat skill baru secara otomatis.
- Laporkan kebutuhan skill baru beserta alasan dan cakupan yang disarankan.

Jika terdapat beberapa kandidat yang sama-sama masuk akal dan pemilihannya dapat mengubah cakupan skill, minta pengguna menentukan target.

## 4. Verifikasi pengetahuan

Sebelum menambahkan pengetahuan:

- Periksa apakah informasi sudah didukung kode, konfigurasi, hasil pengujian, atau dokumentasi yang relevan.
- Untuk pengetahuan dari kode yang tidak diinginkan, pastikan kode itu benar-benar ditolak, dihapus, atau diganti oleh pengguna atau hasil pekerjaan yang terverifikasi, dan catat alasan penolakannya; jangan menyimpulkan suatu kode tidak diinginkan hanya dari dugaan agen.
- Untuk pengetahuan dari kode yang diinginkan, pastikan kode itu benar-benar disetujui, dipertahankan, atau terpasang di kode, konfigurasi, atau tes, dan catat alasan pemilihannya bila tersedia; bila alasan pengguna tidak tersedia, tulis hanya pola dan kondisi penerapannya tanpa mengarang alasan.
- Untuk informasi framework, SDK, package, dan API, utamakan dokumentasi resmi sesuai versi yang digunakan proyek.
- Periksa tanggal dan versi dokumentasi jika informasi dapat berubah.
- Bedakan perilaku yang sudah terbukti dengan perilaku yang masih berupa hipotesis.
- Catat batasan, prasyarat, dan kondisi penerapan.
- Jangan menggeneralisasi hasil yang hanya berlaku pada satu proyek atau satu kondisi khusus.

Jika pengetahuan berasal dari eksperimen, cantumkan konteks dan hasil eksperimennya agar tidak dianggap sebagai jaminan universal.

## 5. Periksa isi skill sebelum mengedit

Baca seluruh `SKILL.md` target dan file referensi yang berkaitan.

Periksa:

- Apakah pengetahuan sudah tercakup?
- Apakah ada informasi lama yang bertentangan?
- Apakah pengetahuan baru mengubah prosedur yang sudah ada?
- Apakah pengetahuan lebih tepat ditempatkan di file referensi terpisah?
- Apakah perubahan berpotensi membuat instruksi berulang atau saling bertentangan?
- Apakah `name` dan `description` pada frontmatter masih menggambarkan skill setelah pembaruan?

Jangan sekadar menambahkan paragraf baru tanpa memeriksa struktur isi yang sudah tersedia.

## 6. Tambahkan atau perbarui pengetahuan

Tambahkan pengetahuan pada bagian yang paling tepat dengan ketentuan:

1. Pertahankan struktur dan format skill yang sudah ada.
2. Gunakan instruksi yang jelas, spesifik, dan dapat diterapkan.
3. Jelaskan kapan pengetahuan harus digunakan.
4. Sertakan langkah atau contoh jika membantu penerapan.
5. Cantumkan prasyarat, batasan, dan pengecualian yang relevan.
6. Sertakan sumber dokumentasi resmi jika tersedia.
7. Hindari pengulangan informasi.
8. Perbaiki bagian lama jika memang bertentangan dengan temuan baru.
9. Untuk pengetahuan dari kode yang tidak diinginkan, tuliskan sebagai pola yang harus dihindari lengkap dengan kondisi pemicu, alasan penolakannya, dan pengganti yang diinginkan bila ada; jangan menuliskan kode yang ditolak itu sebagai contoh yang boleh dipakai.
10. Untuk pengetahuan dari kode yang diinginkan, tuliskan sebagai pola yang harus dipakai ulang lengkap dengan kondisi penerapannya dan contoh terpasangnya; bila pengetahuan itu menggantikan kode yang tidak diinginkan, hubungkan keduanya sebagai pola lama dan pola baru pada bagian yang sama.
11. Bila keputusan tentang kode yang diinginkan atau yang tidak diinginkan berlaku hanya pada satu titik atau satu berkas, nyatakan batas itu secara eksplisit dan jangan mengumumkannya sebagai larangan atau kewajiban untuk semua titik tanpa bukti yang mendukung.

Pisahkan informasi berdasarkan sifatnya:

- **Instruksi:** tindakan yang harus dilakukan AI.
- **Pengetahuan:** fakta dan konsep yang perlu dipahami.
- **Prosedur:** urutan langkah untuk melakukan pekerjaan.
- **Referensi:** dokumentasi atau sumber pendukung.
- **Batasan:** kondisi ketika informasi tidak berlaku.

Gunakan file referensi terpisah apabila materi terlalu panjang untuk dimasukkan langsung ke `SKILL.md`. Pastikan file tersebut dirujuk dengan benar dari skill.

## 7. Standar penulisan SKILL.md tanpa karakter garis miring terbalik

Aturan ini wajib diterapkan pada seluruh isi file SKILL.md yang dibuat atau diperbarui melalui command ini, bukan hanya pada paragraf pengetahuan baru.

1. **Jangan gunakan karakter U+005C (garis miring terbalik) di mana pun dalam file SKILL.md.** Larangan ini mencakup frontmatter, judul, paragraf, daftar, tabel, tautan, path, contoh kode, perintah terminal, dan blok kode.
2. Tulis Markdown menggunakan sintaks normal. Gunakan satu tanda backtick langsung untuk inline code dan tiga tanda backtick langsung untuk code fence. Jangan menambahkan karakter escape sebelum tanda backtick.
3. Jangan meng-escape tanda baca atau sintaks Markdown seperti backtick, tanda bintang, garis bawah, kurung, kurung siku, atau delimiter code fence. Tulis sintaks Markdown secara langsung agar dirender dengan benar.
4. Jika contoh teks, konfigurasi, atau kode biasanya membutuhkan karakter U+005C, susun ulang contoh agar tidak membutuhkannya. Utamakan penjelasan dalam kalimat, format kutipan yang sesuai, atau contoh alternatif yang tetap benar secara teknis. Jangan mengubah makna kode hanya untuk menghilangkan karakter tersebut.
5. Gunakan garis miring biasa untuk pemisah direktori pada semua path. Hindari path bergaya Windows, regex yang membutuhkan escape, dan perintah shell yang membutuhkan escape. Tulis perintah shell dalam satu baris atau susun ulang argumennya agar tidak memerlukan karakter U+005C.
6. Jangan menyalin karakter U+005C dari dokumentasi, log, source code, atau percakapan ke dalam SKILL.md. Bila contoh sumber memuat karakter tersebut, jelaskan perilakunya dengan cara lain tanpa menyalin karakter itu.
7. Setelah memperbarui skill, periksa seluruh isi file SKILL.md dari awal sampai akhir, termasuk bagian lama yang tidak diedit. Cari karakter U+005C secara literal. Hasil pemeriksaan wajib nol karakter.
8. Jika karakter U+005C masih ditemukan, ubah bagian terkait dengan representasi yang benar tanpa karakter tersebut, lalu periksa ulang seluruh file. Jangan menyatakan pembaruan berhasil selama masih ada satu karakter pun.
9. Jika suatu informasi teknis tidak dapat dijelaskan secara benar tanpa karakter U+005C, jangan menyisipkan karakter tersebut secara diam-diam. Laporkan bagian yang tidak dapat direpresentasikan dan minta keputusan pengguna sebelum menyelesaikan pembaruan.

## 8. Evaluasi dan perbarui metadata frontmatter

Setelah isi skill diperbarui, **wajib evaluasi frontmatter `SKILL.md` target**.

Frontmatter minimal harus memiliki:

- `name`: identitas skill yang stabil dan sesuai nama/fungsi skill.
- `description`: ringkasan spesifik mengenai kapan skill digunakan, tugas yang ditangani, serta teknologi atau cakupan yang relevan.

Aturan pembaruan:

1. Bandingkan metadata lama dengan isi skill setelah pembaruan.
2. Perbarui `description` jika tujuan, pemicu penggunaan, tanggung jawab, cakupan teknologi, atau kemampuan utama skill berubah.
3. Jika hanya menambahkan detail pengetahuan yang tidak mengubah tujuan maupun pemicu skill, pertahankan `description` yang lama.
4. Jangan membiarkan deskripsi lama ketika isi skill sudah memiliki cakupan atau pemicu baru.
5. Tulis deskripsi ringkas, spesifik, dan berorientasi pemicu penggunaan. Jelaskan kapan AI harus memuat skill dan pekerjaan apa yang ditangani.
6. Jangan memasukkan seluruh prosedur atau isi skill ke dalam `description`.
7. Jangan menyalin deskripsi dari skill lain atau membuat deskripsi generik yang sama untuk beberapa skill.
8. Pertahankan `name` agar stabil. Ubah hanya jika identitas skill memang berubah dan perubahan nama tersebut diperlukan; jangan mengganti nama hanya karena ada pengetahuan baru.
9. Pastikan format YAML frontmatter valid dan nilai `name` serta `description` tidak kosong.

**Hasil tahap ini wajib dinyatakan secara eksplisit:** `description` diperbarui beserta alasannya, atau dipertahankan karena cakupan dan pemicu penggunaan tidak berubah.

## 9. Sinkronkan folder indeks skill

Setelah memeriksa atau memperbarui frontmatter, **wajib periksa dan sinkronkan indeks skill**. Langkah ini tidak boleh dilewati meskipun `description` tidak berubah.

Prosedur:

1. Baca kembali seluruh file indeks skill yang telah diinventarisasi, bukan hanya file yang diperkirakan sesuai. Baca juga aturan pemeliharaan indeks dan skill pengelola indeks (misalnya `skill-index`) jika tersedia. Jika ada file indeks baru atau berubah sejak inventaris awal, baca ulang file tersebut sebelum mengedit.
2. Temukan file indeks yang sesuai dengan lokasi/kategori skill target. Jangan mengasumsikan semua proyek hanya memiliki indeks Flutter, global, atau Expo; ikuti struktur indeks aktual.
3. Cari entri skill target berdasarkan `name`, lokasi file, dan path skill.
4. Pastikan entri indeks memiliki nama, deskripsi, dan path yang benar sesuai format indeks.
5. **Deskripsi pada indeks wajib sama persis dengan nilai `description` terbaru di frontmatter `SKILL.md`.** Jangan menulis ulang dengan parafrasa, memendekkan, atau menggunakan deskripsi lama.
6. Jika deskripsi frontmatter berubah, ganti deskripsi lama pada entri indeks yang sesuai.
7. Jika deskripsi tidak berubah, tetap verifikasi bahwa deskripsi indeks sudah sama persis.
8. Jika skill belum terdaftar, tambahkan satu entri pada file indeks yang benar.
9. Jika ada entri ganda atau path lama, rapikan hanya entri yang terkait dengan skill target; jangan menghapus entri skill lain.
10. Jangan membuat file indeks baru atau memindahkan kategori indeks tanpa mengikuti aturan pengelola indeks dan struktur repositori.

Gunakan format yang ditetapkan oleh indeks proyek. Bila formatnya mengikuti pola berikut, nilai deskripsi harus diambil langsung dari frontmatter:

```markdown
- `nama-skill` — deskripsi persis dari frontmatter — `.agents/skills/<kategori>/<nama-skill>/SKILL.md`
```

Peta file indeks harus ditemukan dari struktur aktual. Contoh umum pada repository yang memilikinya:

- Skill global → `.agents/rules/skill_index/global_md.md`
- Skill Flutter → `.agents/rules/skill_index/flutter.md`
- Skill React Native Expo → `.agents/rules/skill_index/react_expo.md`

Contoh tersebut bukan daftar kategori tetap. Jika proyek menggunakan susunan lain, ikuti susunan yang benar-benar tersedia.

**Satu pembaruan skill dapat memerlukan perubahan lebih dari satu file:** `SKILL.md`, file referensi skill bila diperlukan, dan file indeks skill yang sesuai. Semua perubahan tersebut merupakan satu pekerjaan sinkronisasi.

## 10. Jaga kualitas dan cakupan skill

Pastikan perubahan:

- Masih sesuai dengan tujuan utama skill.
- Tidak memperluas cakupan skill secara tidak terkendali.
- Tidak bertentangan dengan aturan proyek.
- Tidak menduplikasi skill lain.
- Tidak memasukkan informasi sementara yang cepat kedaluwarsa.
- Tidak memasukkan rahasia, kredensial, atau data sensitif.
- Tidak mengubah instruksi yang tidak berkaitan dengan pengetahuan baru.
- Memiliki metadata dan indeks yang konsisten dengan isi aktual.

Jangan mengganti seluruh isi skill jika penambahan atau perbaikan terarah sudah cukup.

## 11. Verifikasi seluruh perubahan

Setelah mengedit, lakukan pemeriksaan terhadap semua file terkait:

1. Baca kembali bagian `SKILL.md` yang diubah.
2. Periksa frontmatter dan pastikan `name` serta `description` valid.
3. Baca kembali entri pada file indeks yang sesuai.
4. Bandingkan deskripsi indeks dengan frontmatter secara persis.
5. Pastikan path indeks menuju file skill yang benar.
6. Pastikan tidak ada entri ganda atau deskripsi lama yang tertinggal.
7. Pastikan referensi dan tautan dapat ditelusuri.
8. Periksa konsistensi instruksi, duplikasi, dan konflik.
9. Jalankan pemeriksaan format yang tersedia jika diperlukan.
10. Periksa diff/status Git agar hanya file skill dan referensi/indeks yang memang diperlukan yang berubah.
11. Pastikan seluruh isi SKILL.md target tidak mengandung karakter U+005C; hasil pencarian literal wajib nol.
12. Wajib menjalankan `docs/script/buat_clinerules.sh` setelah skill atau indeksnya berubah, sebelum menyatakan pembaruan berhasil, lalu verifikasi salinan di `.cline/skills` dan `.clinerules/rules` selaras penuh dengan sumber kanoniknya.

Jangan menyatakan sinkronisasi berhasil sebelum file indeks benar-benar diperiksa.

Jangan menghapus atau menimpa perubahan pengguna yang sudah ada.

## Batasan

- Perubahan utama hanya pada skill target.
- Perubahan tambahan hanya diperbolehkan pada file referensi yang diperlukan dan file indeks skill yang sesuai.
- Jangan mengubah kode aplikasi atau konfigurasi proyek.
- Jangan mengubah aturan global maupun aturan proyek.
- Jangan membuat skill baru tanpa instruksi pengguna.
- Jangan mengubah `name` tanpa alasan perubahan identitas skill yang jelas.
- Jangan memasukkan informasi yang belum terverifikasi sebagai fakta.
- Jangan menyimpan seluruh riwayat percakapan ke dalam skill.
- Jangan menambahkan pengetahuan yang hanya berlaku untuk satu sesi dan tidak memiliki manfaat penggunaan ulang.
- Jangan melakukan commit, push, merge, atau perpindahan branch.
- Jangan melakukan pekerjaan lain di luar penambahan pengetahuan dan sinkronisasi skill.

## Laporan Akhir

Sampaikan:

**Sumber pengetahuan**

- Asal pengetahuan.
- Kelompok asal pengetahuan: kode yang tidak diinginkan, kode yang diinginkan, temuan teknis, atau gabungannya.
- Ringkasan pengetahuan, termasuk pola yang harus dihindari atau dipakai ulang dan alasan pengguna bila tersedia.
- Status verifikasi.

**Skill target**

- Nama skill.
- Lokasi file.
- Alasan pemilihan.

**Metadata skill**

- `name` sebelum dan sesudah (jika berubah).
- `description` sebelum dan sesudah.
- Alasan deskripsi diperbarui atau dipertahankan.

**Indeks skill**

- Lokasi file indeks yang diperiksa/diperbarui.
- Status sinkronisasi deskripsi dengan frontmatter.
- Status path dan duplikasi entri.

**Perubahan file**

- Bagian isi skill yang ditambahkan atau diperbarui.
- Referensi pendukung yang ditambahkan.
- Semua file yang berubah.

**Verifikasi**

- Hasil pemeriksaan isi dan metadata.
- Hasil perbandingan deskripsi frontmatter dengan indeks.
- Hasil pemeriksaan duplikasi dan konflik.
- Hasil pencarian literal karakter U+005C pada seluruh isi SKILL.md target; wajib nol.

**Status**

- Berhasil: pengetahuan tersimpan, metadata telah dievaluasi, indeks telah diverifikasi/sinkron, dan seluruh isi SKILL.md target bebas dari karakter U+005C.
- Sebagian: pengetahuan tersimpan tetapi metadata atau indeks belum dapat disinkronkan; jelaskan penyebabnya.
- Tidak ada perubahan: pengetahuan sudah tersedia atau belum layak dimasukkan ke skill.
