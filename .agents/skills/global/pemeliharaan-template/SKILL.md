---
name: pemeliharaan-template
description: >-
  Gunakan skill ini secara otomatis sebelum menyalin atau membuat folder topik dari direktori template, sebelum memulai produksi konten yang memakai template, serta ketika preferensi pengguna, standar konten, prosedur skill produksi, data benchmark, atau pedoman YouTube berubah. Skill ini memeriksa kesesuaian template dengan sumber kanonik yang sudah disetujui, membedakan ketentuan resmi platform, keputusan editorial kanal, hipotesis Analytics, dan placeholder. Skill ini menentukan file yang terdampak, menyelaraskan sumber instruksi dan template tanpa mengubah materi produksi aktif, serta mencatat sumber, hasil pemeriksaan, dan konflik yang menunggu keputusan. Skill ini mengelola pemeliharaan template dan tidak menggantikan skill riset, penulisan naskah, metadata, audio, visual, atau teknis produksi.
metadata:
  scope: global
  category: template-maintenance
---

# Pemeliharaan Template

## Tujuan

Menjaga semua template yang benar-benar digunakan tetap selaras dengan preferensi pengguna yang disetujui, standar kanal, prosedur produksi, dan ketentuan resmi platform yang masih berlaku. Template harus siap dipakai tanpa mengandalkan ingatan pengguna untuk meminta pembaruan atau mengingat nama command.

Skill ini adalah prosedur pemeliharaan yang dipanggil oleh gerbang produksi dan skill pemilik tahap terkait. Skill tidak berjalan sebagai pemantau latar belakang; pemeriksaan harus dilakukan saat salah satu pemicu di bawah terjadi.

## Sumber kebenaran dan urutan kewenangan

Bedakan empat kelas sumber berikut; jangan menyatukannya menjadi satu kumpulan aturan tanpa asal-usul:

1. **Preferensi dan keputusan pengguna yang disetujui:** sumber utama untuk gaya, format editorial, struktur cerita, tone, dan keputusan kanal. Ide atau rekomendasi yang belum disetujui bukan standar aktif.
2. **Ketentuan resmi platform dan alat:** gunakan dokumentasi resmi yang masih berlaku untuk batas teknis, kebijakan, kelayakan, metadata, dan fitur platform. Bila relevan dengan perubahan terkini, buka sumber resmi saat tugas dilakukan; jangan mengandalkan ingatan, cuplikan pencarian, atau artikel pihak ketiga sebagai dasar final.
3. **Standar konten dan data kanal:** gunakan dokumen standar konten per kategori, benchmark, Analytics, dan catatan revisi proyek. Data Analytics adalah bukti untuk evaluasi, bukan otomatis menjadi aturan universal.
4. **Skill dan prosedur produksi:** menjadi pemilik langkah kerja, kriteria mutu, pembagian tanggung jawab, dan validasi. Template mengikuti prosedur pemilik; jangan membuat salinan panjang aturan skill di setiap template.

Jika dua sumber berbeda kelas bertentangan, terapkan sumber yang berwenang untuk jenis keputusan tersebut. Ketentuan resmi platform menentukan fakta platform; preferensi yang disetujui menentukan pilihan editorial selama tidak melanggar ketentuan platform; standar kanal mengarahkan penerapan; skill menjelaskan cara menjalankannya. Konflik pada tingkat kewenangan yang sama atau perubahan yang berdampak pada preferensi pengguna harus dilaporkan dan menunggu keputusan, bukan diselesaikan diam-diam.

## Pemicu wajib

Muat skill ini tanpa menunggu pengguna menyebut namanya ketika:

- Membuat folder konten baru, menyalin template, menyiapkan task dari template, atau memulai produksi yang menggunakan template.
- Menyusun atau merevisi naskah, kerangka, riset, TTS, arahan visual/animasi, metadata, atau task dan template yang menjadi sumber polanya.
- Pengguna menyetujui prinsip, format, istilah, struktur cerita, aturan editorial, atau preferensi produksi baru.
- Standar konten kanal, benchmark, catatan revisi tervalidasi, atau prosedur skill produksi berubah.
- Ada perubahan ketentuan resmi YouTube yang dapat memengaruhi durasi, format, hak cipta, metadata, rekomendasi, publikasi, atau workflow Shorts.
- Audit menemukan ketidaksesuaian template, duplikasi instruksi, placeholder yang mengarahkan hasil keliru, atau path yang sudah tidak berlaku.

Untuk pekerjaan yang hanya menyentuh satu bagian, periksa template terkait dan dependensinya; tidak perlu mengaudit ulang seluruh template yang tidak terdampak. Namun, sebelum membuat folder produksi baru, periksa status kesehatan seluruh template aktif yang menjadi paket folder tersebut.

## Prosedur pemeriksaan

1. **Tentukan konteks dan format.** Baca instruksi repository, README, memori yang relevan, serta indeks dan skill produksi yang berlaku. Tentukan apakah pekerjaan memakai format aktif atau arsip/legacy. Jangan menganggap semua folder template aktif.
2. **Temukan template yang benar.** Inventarisasi struktur folder template secara rekursif. Baca seluruh file template yang relevan, termasuk berkas provider dan subfolder. Catat path yang diperiksa; jangan menyimpulkan isi dari nama file.
3. **Baca sumber kanonik terbaru.** Periksa preferensi/keputusan yang sudah disetujui, standar konten kanal, README, dan seluruh skill pemilik tahap yang terpengaruh. Ambil versi repository saat ini, bukan cuplikan atau ingatan sesi sebelumnya.
4. **Verifikasi ketentuan eksternal.** Bila perubahan platform, batas teknis, kebijakan, fitur, atau rekomendasi terkini berpengaruh pada template, cari dan buka dokumentasi resmi YouTube atau penyedia terkait. Catat URL, tanggal pemeriksaan, bagian relevan, dan batas penerapannya. Jika sumber resmi tidak dapat diakses atau saling bertentangan, tandai belum terverifikasi; jangan mengarang ketentuan.
5. **Buat peta keterlacakan.** Untuk setiap ketentuan yang relevan, catat sumber pemilik, template/heading terdampak, kondisi saat ini, dan tindakan yang diperlukan. Periksa apakah instruksi sudah berada di skill pemilik dan cukup dirujuk oleh template.
6. **Klasifikasikan temuan.** Gunakan status:
   - **Perlu disinkronkan:** template bertentangan dengan preferensi disetujui, ketentuan platform terverifikasi, atau standar aktif.
   - **Perlu dilengkapi:** field atau langkah penting belum tersedia.
   - **Perlu keputusan:** sumber setara bertentangan, preferensi belum jelas, atau usulan akan mengubah pilihan editorial.
   - **Sudah sesuai:** template sudah selaras; jangan mengubahnya.
   - **Legacy/tidak aktif:** dipertahankan untuk kebutuhan arsip atau permintaan eksplisit, bukan jalur produksi default.
7. **Tentukan perubahan minimal.** Perbaiki lebih dahulu sumber kanonik yang salah jika masalah berasal dari skill atau standar. Setelah itu selaraskan template yang terdampak. Jangan menyebarkan aturan yang sama ke banyak file; template cukup memuat struktur, placeholder, batasan khusus tahap, dan rujukan ke sumber instruksi.
8. **Terapkan sesuai kewenangan.** Perubahan deterministik berdasarkan keputusan pengguna yang sudah disetujui atau ketentuan resmi yang terverifikasi boleh diterapkan dalam cakupan tugas. Usulan prinsip editorial baru, perubahan gaya yang ambigu, atau hipotesis Analytics harus disampaikan sebagai usulan dan menunggu persetujuan.
9. **Cegah dampak ke materi lama.** Jangan menimpa atau menyelaraskan massal folder produksi yang telah dibuat dari template. Perubahan template berlaku untuk penggunaan berikutnya; materi aktif hanya diperbarui bila diminta atau memang termasuk cakupan revisi.
10. **Catat pemeliharaan.** Perbarui indeks template di template/README.md bila ada, atau buat saat direktori belum memiliki indeks dan pekerjaan memang mencakup pemeliharaan template. Catat jalur template aktif/legacy, sumber kanonik, tanggal audit Asia/Jakarta, status, temuan yang ditunda, dan perubahan bermakna. Jangan mengubah tanggal atau membuat commit hanya untuk menghasilkan aktivitas semu ketika tidak ada perubahan.
11. **Verifikasi ulang.** Baca kembali file yang diubah, periksa path/tautan, kesesuaian placeholder, sinkronisasi dengan skill pemilik, dan diff. Pastikan template yang tidak terdampak tidak ikut berubah. Laporkan file yang dibaca, diubah, dibiarkan, sumber, status, dan keterbatasan.

## Aturan pemakaian template

- Sebelum template disalin untuk folder konten baru, pastikan pemeriksaan template aktif pada sesi tersebut sudah selesai. Jika template perlu disinkronkan, lakukan terlebih dahulu agar folder baru tidak mewarisi instruksi usang.
- Gunakan hanya template yang sesuai format dan kategori. Shorts mandiri adalah jalur aktif bila standar proyek menyatakannya; template video panjang atau format lama tetap legacy kecuali diminta.
- Jangan mengisi placeholder template dengan fakta, sumber, tanggal, status, atau keputusan yang belum diverifikasi.
- Jangan mengubah template menjadi formula cerita kaku. Struktur dan label harus mengikuti prinsip editorial yang disetujui dan kebutuhan cerita.
- Jangan menaruh semua aturan lengkap pada template. Pertahankan satu pemilik prinsip di skill atau standar kanonik dan rujuk dari template.
- Setiap perubahan format template harus ditelusuri dampaknya pada command, skill, indeks, README, dan prosedur yang membuat atau memakai file tersebut.

## Pembelajaran dari Analytics

1. Evaluasi performa berdasarkan format, kategori, usia publikasi, skala penayangan, sumber traffic, dan jendela pengukuran yang sebanding.
2. Bedakan fakta, pola berulang, interpretasi, dan hipotesis. Jangan menaikkan satu video atau satu metrik menjadi aturan wajib.
3. Masukkan pelajaran sebagai standar hanya setelah bukti cukup dan pengguna menyetujui perubahan editorial bila menyangkut preferensi.
4. Setelah standar atau skill pemilik diperbarui, audit template yang menerapkan prinsip tersebut dan selaraskan bila diperlukan.

## Rekomendasi editorial dan pemeriksaan media

- Pisahkan keputusan editorial tentang perlu/tidaknya foto, ilustrasi, diagram, atau visual lain dari pemeriksaan teknis terhadap berkas media.
- Jika pengguna bertanya apakah suatu visual perlu disertakan, nilai fungsi visual itu terhadap alur cerita, konteks, bukti, kejelasan, dan kebutuhan audiens; jawab pertanyaan editorial secara langsung.
- Jika berkas atau halaman media belum dapat dibuka/diperiksa, nyatakan keterbatasan pemeriksaannya secara terpisah. Jangan menyimpulkan visual tidak diperlukan hanya karena asetnya belum dapat diperiksa.
- Bedakan foto dokumenter, ilustrasi AI, rekonstruksi, dan visual pendukung. Jangan menyajikan ilustrasi atau rekonstruksi sebagai dokumentasi autentik; kebutuhan label/keterangan harus mengikuti konteks dan sumber.

## Batas tindakan

- Jangan mengubah preferensi pengguna, identitas kanal, susunan editorial, nama istilah, atau format yang berdampak pada gaya tanpa persetujuan.
- Jangan menjadikan tren, artikel opini, hasil satu video, atau saran model sebagai standar wajib.
- Jangan menyatakan telah memantau atau memperbarui template secara berkala di latar belakang.
- Jangan mengaudit atau mengubah media hasil render bila alat yang digunakan tidak mampu memeriksanya; prosedur ini hanya untuk dokumen dan data yang dapat dibaca.
- Jangan mengubah materi produksi lama, arsip, atau file di luar cakupan.
- Jangan commit/push kecuali pengguna secara eksplisit mengizinkan tindakan tersebut.

## Aturan wajib

1. Muat skill ini otomatis sebelum pemakaian template dan setiap perubahan sumber prinsip yang dapat memengaruhi template.
2. Periksa sumber kanonik terbaru dan file template aktual; jangan menggunakan ingatan sebagai pengganti.
3. Bedakan standar resmi, keputusan pengguna, standar kanal, hipotesis, dan placeholder.
4. Sinkronkan sumber pemilik sebelum template dan hindari duplikasi aturan.
5. Minta persetujuan untuk prinsip editorial baru atau konflik yang mengubah preferensi.
6. Jangan mengubah folder produksi lama sebagai efek samping pemeliharaan template.
7. Catat sumber, waktu pemeriksaan, file terdampak, hasil, dan konflik yang belum selesai.
8. Verifikasi ulang semua perubahan dan laporkan keterbatasan secara jujur.
