---
description: Simpan pengetahuan baru ke lokasi yang paling tepat: rules, skill, MEMORI.md, dokumentasi, atau command.
---

# Tambah Pengetahuan

## Tujuan

Mengidentifikasi, memverifikasi, dan menyimpan pengetahuan baru ke satu lokasi kanonik yang paling sesuai dengan sifat, cakupan, dan cara penggunaannya. Jangan otomatis memasukkan semua pengetahuan ke skill.

## Langkah kerja

### 1. Pahami dan verifikasi pengetahuan

1. Ambil pengetahuan dari konteks percakapan, kode, konfigurasi, hasil pengujian, dokumentasi, atau temuan yang diberikan pengguna.
2. Rumuskan inti pengetahuan, alasan atau bukti pendukung, kondisi penerapan, cakupan, serta manfaatnya untuk pekerjaan berikutnya.
3. Pisahkan fakta terverifikasi, keputusan eksplisit pengguna, rekomendasi, dan hipotesis. Jangan menyimpan hipotesis sebagai fakta atau instruksi.
4. Periksa sumber terkait dan lokasi penyimpanan yang sudah ada. Cari duplikasi, konflik, dan pemilik topik sebelum menulis.
5. Jangan menyimpan secret, token, password, kredensial, atau data sensitif. Jangan menyimpan detail sementara yang tidak berguna lintas pekerjaan.

### 2. Tentukan lokasi berdasarkan sifat pengetahuan

Gunakan urutan keputusan berikut. Pilih lokasi paling sempit yang tetap memenuhi kebutuhan penggunaan.

Sebelum memilih jenis penyimpanan, klasifikasikan cakupan pengetahuan: global lintas repository, lintas proyek dalam satu teknologi, atau khusus satu proyek. Cakupan teknologi tidak boleh otomatis dianggap sebagai cakupan proyek.


| Lokasi | Simpan di sini jika | Contoh |
|---|---|---|
| **Rules** | Berupa kewajiban, larangan, batasan, atau keputusan operasional yang wajib diketahui dan dipatuhi pada setiap pekerjaan dalam cakupannya, bahkan sebelum topik terkait muncul. | Batas keamanan global, aturan persetujuan sebelum mengubah kode, atau larangan build pada jenis proyek tertentu. |
| **Skill** | Berupa pengetahuan teknis, metode, prosedur, atau panduan yang hanya diperlukan ketika topik atau pekerjaan tertentu muncul. | Prosedur integrasi Expo Modules, debugging SQLite, audit keamanan, atau pola implementasi fitur. |
| **MEMORI.md** | Berupa konteks, preferensi, keputusan, batasan, atau status penting yang perlu dipertahankan antar sesi dan tidak cukup dijelaskan oleh kode atau riwayat Git. | Keputusan arsitektur, alasan memilih pendekatan, lingkungan kerja, atau preferensi pengguna. |
| **Dokumentasi/referensi** | Berupa penjelasan konseptual, uraian panjang, spesifikasi, hasil riset, tabel perbandingan, atau sumber rujukan yang dibaca saat diperlukan, bukan instruksi prosedural yang harus dimuat sebagai skill. | Arsitektur sistem, panduan API, catatan riset, hasil evaluasi pustaka, atau referensi teknis. |
| **Command** | Berupa alur kerja berulang yang sengaja dijalankan pengguna melalui pemanggilan command, dengan tujuan dan keluaran yang jelas. | Audit tertentu, pembaruan dokumentasi, atau prosedur pembuatan artefak yang dipanggil secara eksplisit. |

**Tes pembeda utama:**

- Jika AI wajib mengetahui dan mematuhinya pada setiap pekerjaan dalam cakupan, pilih **rules**. Jika hanya perlu diketahui saat topik muncul, jangan jadikan rules.
- Jika AI perlu memuat panduan ketika mengerjakan topik tertentu, pilih **skill**.
- Jika informasi menjelaskan keadaan atau keputusan yang perlu diingat antar sesi, pilih **MEMORI.md**.
- Jika informasi terutama untuk dibaca sebagai penjelasan atau sumber rujukan, pilih **dokumentasi/referensi**.
- Jika pengguna perlu memanggil prosedur berulang secara eksplisit, pilih **command**.
- Jangan membuat salinan pengetahuan yang sama di beberapa lokasi. Bila satu pengetahuan memiliki bagian berbeda, pecah hanya jika tiap bagian memang memiliki fungsi dan pemilik yang berbeda; hubungkan dengan referensi seperlunya.

### 3. Klasifikasikan cakupan pengetahuan

Tentukan salah satu cakupan berikut sebelum memilih file tujuan:

- **Global lintas repository:** pengetahuan berlaku tanpa bergantung pada framework atau teknologi tertentu. Aturan yang wajib dipatuhi pada setiap pekerjaan masuk ke Rules global. Pengetahuan teknis yang hanya dibutuhkan saat topik tertentu muncul masuk ke Skill global.
- **Lintas proyek dalam satu teknologi:** pengetahuan berlaku berulang pada semua atau sebagian besar repository yang menggunakan teknologi yang sama, misalnya seluruh proyek React Native Expo atau seluruh proyek Flutter. Pengetahuan teknis, pola implementasi, prosedur, dan temuan yang dapat digunakan ulang wajib dimasukkan ke Skill teknologi terkait, meskipun tidak berlaku untuk repository dengan teknologi lain. Jangan menyimpannya hanya di MEMORI.md atau dokumentasi proyek karena cakupannya melampaui satu proyek.
- **Khusus proyek:** pengetahuan hanya berlaku pada satu repository, aplikasi, konfigurasi, atau keputusan proyek tertentu. Simpan pada dokumentasi atau MEMORI.md proyek sesuai sifat informasinya; jangan memperluasnya ke Skill global atau teknologi tanpa bukti.

Jika pengetahuan berlaku untuk Expo dan Flutter, periksa apakah prinsipnya benar-benar sama. Gunakan Skill global bila konsep dan prosedurnya sama lintas teknologi. Jika API, implementasi, atau batasannya berbeda, masukkan versi yang sesuai ke Skill Expo dan Skill Flutter masing-masing. Jangan menyalin instruksi yang tidak cocok antar teknologi.

Pengecualian: kewajiban atau larangan yang harus diketahui dan dipatuhi pada setiap pekerjaan dalam cakupan, tanpa menunggu topik tertentu muncul, tetap ditempatkan pada Rules sesuai cakupan global atau teknologinya. Skill digunakan untuk panduan teknis yang dimuat saat topik terkait dikerjakan.

### 4. Periksa pemilik dan cakupan

1. **Rules:** tentukan apakah kewajiban berlaku global atau khusus teknologi. Perbarui file aturan yang sudah memiliki topik tersebut. Untuk aturan baru, ikuti ketentuan repository tentang pendaftaran pada `AGENTS.md`; jangan membuat lokasi aturan baru tanpa memeriksa konvensi.
2. **Skill:** untuk pengetahuan lintas proyek dalam satu teknologi, cari dan prioritaskan Skill teknologi terkait. Periksa seluruh indeks yang berlaku, lalu perbarui skill pemilik topik. Buat skill baru hanya jika kebutuhan berulang, pemicunya jelas berbeda, dan belum ada skill yang memiliki tanggung jawab tersebut.
3. **MEMORI.md:** baca file target terlebih dahulu. Perbarui bagian yang sesuai dan periksa duplikasi. Gunakan untuk konteks, preferensi, keputusan, atau status proyek/pengguna, bukan sebagai pengganti Skill teknologi untuk pengetahuan teknis yang dapat digunakan ulang lintas proyek.
4. **Dokumentasi/referensi:** pilih direktori dokumentasi yang sesuai dengan struktur repository. Perbarui dokumen yang sudah ada jika topiknya sama. Dokumentasi proyek bukan tempat utama untuk pengetahuan teknis yang terbukti berlaku lintas proyek dalam teknologi yang sama.
5. **Command:** periksa command yang sudah ada dan perbarui command pemilik alur tersebut jika lebih tepat daripada membuat duplikat.
6. Jika teknologi atau pemilik tidak dapat dipastikan dan pilihan akan mengubah cakupan atau perilaku, ajukan satu pertanyaan spesifik kepada pengguna sebelum mengubah file.

### 5. Terapkan perubahan

1. Baca seluruh file target dan aturan/skill pemeliharaan yang relevan sebelum mengedit.
2. Ikuti instruksi repository, skill terkait, format, konvensi penamaan, dan batas izin.
3. Pertahankan informasi lama yang masih benar. Ubah secara minimal, jangan menulis ulang seluruh dokumen tanpa kebutuhan.
4. Tulis pengetahuan secara ringkas, jelas, dapat diterapkan, dan sesuai cakupannya. Sertakan alasan, prasyarat, batasan, serta sumber bukti jika diperlukan.
5. Perbarui referensi silang, indeks skill, atau dokumentasi terkait jika diwajibkan oleh aturan repository.
6. Jangan mengubah file di luar lokasi yang dipilih kecuali sinkronisasi atau referensi terkait memang diwajibkan.

### 6. Verifikasi dan laporkan

1. Baca ulang semua file yang diubah.
2. Pastikan pengetahuan tersimpan pada lokasi yang tepat, tidak duplikat, tidak bertentangan, dan tidak memperluas cakupan tanpa bukti.
3. Periksa format, tautan, path, indeks, dan referensi silang yang terdampak.
4. Jalankan pemeriksaan atau sinkronisasi yang diwajibkan oleh aturan repository. Jangan menyatakan pemeriksaan berhasil jika tool atau lingkungan tidak tersedia.
5. Laporkan ringkas: pengetahuan yang disimpan, alasan pemilihan lokasi, file yang berubah, bukti/verifikasi, serta keterbatasan yang belum diselesaikan.

## Batasan

- Jangan memilih skill hanya karena pengetahuan bersifat teknis; pertimbangkan apakah pengetahuan itu wajib dibaca setiap saat, hanya saat topik muncul, atau sekadar konteks.
- Jangan memasukkan seluruh percakapan atau dump log ke file pengetahuan.
- Jangan menyimpan informasi yang belum diverifikasi sebagai fakta atau aturan.
- Jangan membuat rules, skill, dokumentasi, atau command baru bila pembaruan terhadap pemilik yang sudah ada lebih tepat.
- Jangan melakukan perubahan tanpa izin yang diwajibkan. Jangan commit atau push kecuali pengguna memintanya secara eksplisit.
- Jika lokasi penyimpanan tetap ambigu, berhenti pada bagian yang bergantung pada keputusan pengguna dan tanyakan secara spesifik.

## Keluaran

Sampaikan:
- Klasifikasi pengetahuan dan bukti/verifikasinya.
- Lokasi yang dipilih beserta alasan singkat.
- File yang dibuat atau diperbarui.
- Sinkronisasi dan pemeriksaan yang berhasil, gagal, atau belum dapat dijalankan.
