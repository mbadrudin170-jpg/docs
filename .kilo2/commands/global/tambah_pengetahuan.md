---
description: 'Wajib mencatat setiap pekerjaan AI (hapus, tambah, edit, buat) ke skill yang relevan; identifikasi pekerjaan sesi lalu cari dan perbarui skill agar semua AI tahu tugas yang telah dikerjakan. Tidak ada opsi melewatkan.'
---

# Tambah Pengetahuan (Wajib dan Paksa)

## Tujuan

Menambahkan pengetahuan ke Rules atau Skill untuk **setiap** pekerjaan yang AI lakukan dalam sesi ini, termasuk menghapus, menambah, mengedit, dan membuat file/kode/keterangan. Command ini wajib dijalankan setelah setiap unit pekerjaan selesai agar semua AI mengetahui tugas yang telah dikerjakan pada sesi tersebut.

Pengetahuan diambil dari seluruh tugas AI yang selesaikan dalam sesi, bukan hanya pekerjaan terakhir. Setelah mengidentifikasi pekerjaan, command wajib mencari skill yang relevan dan menambahkan atau memperbarui pengetahuan baru ke skill tersebut, setidaknya memperjelas agar semua AI tahu mengenai tugas yang telah dikerjakan.

## Prinsip Perubahan (Wajib dan Sangat Wajib, Tidak Ada Opsi Melewatkan)

- Setiap pekerjaan AI (hapus, tambah, edit, buat, dll.) wajib ditambahkan pengetahuan tentangnya ke skill yang relevan. Tidak boleh melewatkan pekerjaan apa pun.
- Pekerjaan yang tidak dicatat pengetahuannya dianggap belum selesai secara pengetahuan.
- Jika pekerjaan dilakukan dalam sesi, semua pekerjaan tersebut wajib diidentifikasi dan dicatat ke skill.
- Simpan pengetahuan hanya di **Rules** atau **Skill** sesuai sifat dan cakupan, bukan di `MEMORI.md`.
- Jika tidak ada skill yang cocok untuk pekerjaan yang dilakukan, buat skill baru atau perbarui skill pemilik topik yang sudah ada.
- Laporan akhir wajib menyebutkan pekerjaan apa saja yang dikerjakan, skill yang diperiksa dan diperbarui, serta alasan bukti setiap kandidat yang tidak diubah.

## Larangan: Penulisan ke MEMORI.md

- Command ini tidak boleh menulis ke `MEMORI.md` global maupun `memori/repos/<nama-repository>.md`.
- Simpan pengetahuan hanya di **Rules** atau **Skill** sesuai sifat dan cakupannya.
- Jika informasi tidak cocok dengan Rules atau Skill, jangan dipaksakan ke `MEMORI.md` atau ke Dokumentasi/referensi/Command; hentikan dan tanyakan keputusan pengguna atau cari pemilik topik yang lebih tepat.

## Langkah Kerja (Wajib Dilaksanakan Secara Berurutan)

### 1. Identifikasi semua pekerjaan AI dalam sesi

1. Kumpulkan seluruh tugas yang AI telah lakukan dalam sesi ini dari konteks percakapan, kode, konfigurasi, hasil pengujian, dokumentasi, atau temuan.
2. Identifikasi jenis pekerjaan: menghapus file/folder, menambah file/folder, mengedit file, membuat file/folder, mengubah konfigurasi, dll.
3. Catat path file yang berubah dan nomor baris yang diverifikasi dari file aktual.
4. Rumuskan inti pengetahuan dari setiap pekerjaan: alasan atau bukti pendukung, kondisi penerapan, cakupan, serta manfaatnya untuk pekerjaan berikutnya.
5. Pisahkan fakta terverifikasi, keputusan eksplisit pengguna, rekomendasi, dan hipotesis. Jangan menyimpan hipotesis sebagai fakta atau instruksi.

### 2. Cari skill yang relevan untuk setiap pekerjaan

1. Rumuskan perubahan perilaku yang diharapkan dari setiap pekerjaan: apa yang sebelumnya terlewat/salah, apa yang seharusnya dilakukan AI, dan pada kondisi apa ketentuan itu berlaku.
2. Cari seluruh indeks Skill yang relevan dan evaluasi semua entri yang berpotensi menjadi pemilik topik. Jangan hanya mencari kata yang sama dengan temuan; periksa Skill berdasarkan tanggung jawabnya.
3. Baca penuh `SKILL.md` kandidat yang relevan beserta referensi wajib yang berlaku. Tentukan Skill pemilik berdasarkan tugas yang diatur, bukan hanya nama file atau tempat masalah ditemukan.
4. Telusuri cakupan dampak: semua provider, format keluaran, jenis file, tahap proses, dan variasi alur yang disebut pengguna atau tercakup oleh prosedur Skill. Bedakan ketentuan universal dari ketentuan khusus provider.
5. **Wajib perbarui Skill pemilik topik** jika pengetahuan baru memperbaiki, melengkapi, atau mengoreksi prosedur, standar keluaran, validasi, batasan, atau keputusan yang akan digunakan kembali saat Skill tersebut dijalankan.
6. Tempatkan pengetahuan pada bagian paling tepat di Skill: aturan umum untuk ketentuan lintas provider; bagian provider/format untuk ketentuan khusus; bagian validasi/checklist untuk persyaratan pemeriksaan.
7. Jika tidak ada Skill yang sesuai, baru pertimbangkan membuat Skill baru setelah memastikan kebutuhan berulang, pemicu dan tanggung jawabnya berbeda, serta tidak ada Skill lama yang dapat diperluas.
8. Catat Skill yang diperiksa, Skill yang diperbarui, dan alasan jika kandidat tidak diubah.

### 3. Tentukan lokasi penyimpanan berdasarkan sifat pengetahuan

Gunakan urutan keputusan berikut. Pilih lokasi paling sempit yang tetap memenuhi kebutuhan penggunaan.

Sebelum memilih jenis penyimpanan, klasifikasikan cakupan pengetahuan: global lintas repository, lintas proyek dalam satu teknologi, lintas pelaksanaan dalam satu topik/keahlian, atau khusus satu proyek.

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

### 4. Periksa pemilik dan cakupan

1. **Rules:** tentukan apakah kewajiban berlaku global atau khusus teknologi. Perbarui file aturan yang sudah memiliki topik tersebut. Untuk aturan baru, ikuti ketentuan repository tentang pendaftaran pada `AGENTS.md`; jangan membuat lokasi aturan baru tanpa memeriksa konvensi.
2. **Skill:** perbarui Skill pemilik topik untuk pengetahuan yang dapat digunakan kembali pada pelaksanaan topik tersebut. Periksa seluruh indeks yang berlaku dan baca Skill kandidat penuh. Buat Skill baru hanya jika kebutuhan berulang, pemicu dan tanggung jawabnya berbeda, serta belum ada Skill yang dapat diperluas.
3. Jika teknologi atau pemilik tidak dapat dipastikan dan pilihan akan mengubah cakupan atau perilaku, ajukan satu pertanyaan spesifik kepada pengguna sebelum mengubah file.

### 5. Kepatuhan terhadap persetujuan dan keputusan pengguna

Jika pengguna menyetujui rekomendasi konkret yang diajukan dalam proses ini (misalnya dengan "setuju", "oke kerjakan", atau ungkapan setara yang jelas merujuk pada usulan), lanjutkan pelaksanaan seluruh langkah yang tercakup dalam persetujuan tersebut. Jangan memperlakukan persetujuan sebagai izin untuk menganalisis saja, lalu menolak tindakan yang sebelumnya direkomendasikan dengan alasan batasan yang dibuat oleh command ini.

Sebelum menerapkan, cocokkan tindakan dengan cakupan persetujuan dan aturan berprioritas lebih tinggi. Jika ada konflik nyata, risiko baru, prasyarat yang belum terpenuhi, atau bagian usulan yang ambigu, hentikan hanya bagian yang terdampak, jelaskan konflik/bukti spesifik, dan ajukan satu klarifikasi yang diperlukan.

### 6. Terapkan perubahan

1. Baca seluruh file target dan aturan/skill pemeliharaan yang relevan sebelum mengedit.
2. Ikuti instruksi repository, skill terkait, format, konvensi penamaan, dan batas izin.
3. Pertahankan informasi lama yang masih benar. Ubah secara minimal, jangan menulis ulang seluruh dokumen tanpa kebutuhan.
4. Tulis pengetahuan secara ringkas, jelas, dapat diterapkan, dan sesuai cakupannya. Sertakan alasan, prasyarat, batasan, serta sumber bukti jika diperlukan.
5. Perbarui referensi silang dan indeks skill bila diwajibkan oleh aturan repository.
6. Jangan mengubah file di luar lokasi yang dipilih kecuali sinkronisasi atau referensi terkait memang diwajibkan.

### 7. Verifikasi dan laporkan

1. Baca ulang semua file yang diubah.
2. Pastikan pengetahuan tersimpan pada lokasi yang tepat, tidak duplikat, tidak bertentangan, dan tidak memperluas cakupan tanpa bukti.
3. Jika pengetahuan memengaruhi pelaksanaan suatu topik, pastikan Skill pemilik benar-benar diperbarui. Jangan menyatakan selesai hanya karena command ini sudah diperbarui. Pastikan tidak ada penulisan ke `MEMORI.md`.
4. Pastikan laporan menyebut Rules/Skill yang diperiksa dan diperbarui, serta alasan dan bukti untuk setiap kandidat relevan yang tidak diubah.
5. Periksa format, tautan, path, indeks, dan referensi silang yang terdampak.
6. Jalankan pemeriksaan atau sinkronisasi yang diwajibkan oleh aturan repository. Jangan menyatakan pemeriksaan berhasil jika tool atau lingkungan tidak tersedia.
7. Laporkan ringkas: pekerjaan apa yang dikerjakan dalam sesi, pengetahuan yang disimpan, alasan pemilihan lokasi, Skill yang diperiksa/diperbarui, file yang berubah, bukti/verifikasi, konfirmasi bahwa tidak ada penulisan ke `MEMORI.md`, serta keterbatasan yang belum diselesaikan.

## Kondisi Selesai, Hambatan, dan Pelaporan

Command baru dianggap selesai jika:

- Semua pekerjaan AI dalam sesi telah diidentifikasi dan dicatat;
- Pengetahuan dari setiap pekerjaan telah disimpan di Rules atau Skill;
- Skill yang relevan telah diperiksa dan diperbarui;
- Semua file telah dibaca ulang dan diverifikasi.

Jika perubahan tidak dapat diterapkan karena sumber kanonis tidak dapat diakses, izin tidak tersedia, konflik aturan belum dapat diselesaikan, atau tidak ada cara aman untuk membuktikan perubahan, jangan membuat edit palsu atau mengklaim command selesai. Laporkan penyebab spesifik, path dan sumber yang diperiksa, perubahan yang terhambat, serta satu keputusan yang diperlukan untuk melanjutkan.

Laporan harus membedakan:

- pekerjaan yang dikerjakan AI dalam sesi dan bukti pendukungnya;
- jenis peningkatan yang diterapkan serta dampak perilaku yang diharapkan;
- Rules/Skill pemilik yang diperiksa dan diperbarui;
- Rules/Skill kandidat yang tidak diubah beserta alasannya;
- file yang berubah dan hasil pembacaan ulang/verifikasi;
- konfirmasi tidak ada penulisan ke `MEMORI.md`;
- sinkronisasi/pemeriksaan yang berhasil, gagal, atau belum dapat dijalankan.

Sampaikan:

- Klasifikasi pengetahuan dan bukti/verifikasinya.
- Lokasi yang dipilih (Rules atau Skill) beserta alasan singkat.
- Skill yang diperiksa, diperbarui, atau tidak diubah beserta alasannya.
- File yang dibuat atau diperbarui.
- Konfirmasi bahwa tidak ada penulisan ke `MEMORI.md`.
- Sinkronisasi dan pemeriksaan yang berhasil, gagal, atau belum dapat dijalankan.
