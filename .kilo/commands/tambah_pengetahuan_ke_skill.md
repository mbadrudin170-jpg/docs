# Tambah Pengetahuan ke Skill

## Tujuan

Menambahkan pengetahuan baru yang relevan, terverifikasi, dan dapat digunakan kembali ke dalam skill yang sudah tersedia di repositori.

Pengetahuan harus memperkuat kemampuan skill, bukan sekadar menambahkan catatan percakapan atau informasi sementara.

## 1. Pahami konteks repositori

Sebelum melakukan perubahan:

1. Identifikasi repositori dan direktori kerja aktif.
2. Baca `README.md` di root repositori.
3. Baca instruksi proyek yang berlaku, termasuk `AGENTS.md` dan aturan di `.agents/rules/`.
4. Periksa struktur direktori skill.
5. Identifikasi lokasi seluruh skill yang relevan.
6. Baca `SKILL.md` dari skill yang berpotensi menjadi target.

Jika repositori menggunakan submodule, gunakan kondisi submodule sesuai SHA yang dipatok oleh repositori induk.

Jangan mengubah file sebelum memahami struktur dan aturan proyek.

## 2. Identifikasi pengetahuan baru

Ambil pengetahuan dari konteks pekerjaan, hasil analisis, dokumentasi resmi, eksperimen, atau temuan yang diberikan pengguna.

Tentukan:

- Apa pengetahuan baru yang ditemukan?
- Masalah apa yang dapat diselesaikan oleh pengetahuan tersebut?
- Dalam kondisi apa pengetahuan tersebut berlaku?
- Teknologi, framework, atau komponen apa yang terkait?
- Apakah pengetahuan tersebut sudah ada di skill?
- Apakah pengetahuan tersebut dapat digunakan kembali pada pekerjaan berikutnya?

Pisahkan fakta yang sudah diverifikasi dari asumsi, pendapat, dan dugaan.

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

Jangan sekadar menambahkan paragraf baru tanpa memeriksa struktur isi yang sudah tersedia.

## 6. Tambahkan pengetahuan

Tambahkan pengetahuan pada bagian yang paling tepat dengan ketentuan:

1. Pertahankan struktur dan format skill yang sudah ada.
2. Gunakan instruksi yang jelas, spesifik, dan dapat diterapkan.
3. Jelaskan kapan pengetahuan harus digunakan.
4. Sertakan langkah atau contoh jika membantu penerapan.
5. Cantumkan prasyarat, batasan, dan pengecualian yang relevan.
6. Sertakan sumber dokumentasi resmi jika tersedia.
7. Hindari pengulangan informasi.
8. Perbaiki bagian lama jika memang bertentangan dengan temuan baru.

Pisahkan informasi berdasarkan sifatnya:

- **Instruksi:** tindakan yang harus dilakukan AI.
- **Pengetahuan:** fakta dan konsep yang perlu dipahami.
- **Prosedur:** urutan langkah untuk melakukan pekerjaan.
- **Referensi:** dokumentasi atau sumber pendukung.
- **Batasan:** kondisi ketika informasi tidak berlaku.

Gunakan file referensi terpisah apabila materi terlalu panjang untuk dimasukkan langsung ke `SKILL.md`. Pastikan file tersebut dirujuk dengan benar dari skill.

## 7. Jaga kualitas dan cakupan skill

Pastikan perubahan:

- Masih sesuai dengan tujuan utama skill.
- Tidak memperluas cakupan skill secara tidak terkendali.
- Tidak bertentangan dengan aturan proyek.
- Tidak menduplikasi skill lain.
- Tidak memasukkan informasi sementara yang cepat kedaluwarsa.
- Tidak memasukkan rahasia, kredensial, atau data sensitif.
- Tidak mengubah instruksi yang tidak berkaitan dengan pengetahuan baru.

Jangan mengganti seluruh isi skill jika penambahan atau perbaikan terarah sudah cukup.

## 8. Verifikasi perubahan

Setelah mengedit:

1. Baca kembali seluruh bagian yang diubah.
2. Pastikan pengetahuan baru tersusun dengan benar.
3. Pastikan referensi dan tautan dapat ditelusuri.
4. Periksa konsistensi instruksi dan metadata skill.
5. Periksa apakah terdapat duplikasi atau konflik.
6. Jalankan pemeriksaan format yang tersedia jika diperlukan.
7. Periksa `git diff` untuk memastikan hanya file skill yang diperlukan yang berubah.

Jangan menghapus perubahan pengguna yang sudah ada.

## Batasan

- Hanya ubah skill target dan file referensi yang benar-benar diperlukan.
- Jangan mengubah kode aplikasi atau konfigurasi proyek.
- Jangan mengubah aturan global maupun aturan proyek.
- Jangan membuat skill baru tanpa instruksi pengguna.
- Jangan melakukan commit, push, merge, atau perpindahan branch.
- Jangan memasukkan informasi yang belum terverifikasi sebagai fakta.
- Jangan menyimpan seluruh riwayat percakapan ke dalam skill.
- Jangan menambahkan pengetahuan yang hanya berlaku untuk satu sesi dan tidak memiliki manfaat penggunaan ulang.
- Jangan melakukan pekerjaan lain di luar penambahan pengetahuan ke skill.

## Laporan Akhir

Sampaikan:

**Sumber pengetahuan**

- Asal pengetahuan.
- Ringkasan temuan.
- Status verifikasi.

**Skill target**

- Nama skill.
- Lokasi file.
- Alasan pemilihan.

**Perubahan**

- Bagian yang ditambahkan atau diperbarui.
- Pengetahuan lama yang dikoreksi, jika ada.
- Referensi pendukung yang ditambahkan.

**Verifikasi**

- Hasil pemeriksaan konsistensi.
- Hasil pemeriksaan duplikasi dan konflik.
- Daftar file yang berubah.

**Status**

- Berhasil: pengetahuan terverifikasi telah ditambahkan.
- Sebagian: ada informasi yang belum dapat diverifikasi atau belum dapat dimasukkan.
- Tidak ada perubahan: pengetahuan sudah tersedia atau belum layak dimasukkan ke skill.
