# Aturan Penamaan dan Pembaruan Judul Sesi

## Tujuan

Menjaga judul sesi percakapan tetap menggambarkan topik atau pekerjaan utama yang sedang dibahas. Judul tidak boleh terus memakai nama generik atau topik lama ketika fokus pekerjaan sudah berubah secara signifikan.

## Ketentuan

1. Gunakan judul singkat, spesifik, dan berbahasa Indonesia yang menggambarkan pekerjaan utama sesi.
2. Setelah tujuan percakapan mulai jelas, pastikan judul awal tidak lagi berupa nama generik seperti `Greeting`, `Hello`, `New Task`, atau sejenisnya.
3. Evaluasi kesesuaian judul sepanjang percakapan, terutama setelah pengguna memperkenalkan proyek, tujuan, atau pekerjaan utama yang berbeda.
4. Jika topik utama berganti secara signifikan, perbarui judul sesi agar mencerminkan topik terbaru.
5. Jika pengguna meninggalkan satu pekerjaan dan mulai mengerjakan pekerjaan lain yang berdiri sendiri, perlakukan itu sebagai pergantian topik utama meskipun masih dalam sesi yang sama.
6. Jangan mengubah judul hanya karena pertanyaan sampingan, klarifikasi, atau pembahasan singkat yang masih mendukung pekerjaan utama.
7. Jika pengguna kembali melanjutkan pekerjaan utama sebelumnya, gunakan judul yang paling tepat untuk pekerjaan yang sedang aktif.
8. Hindari judul terlalu umum seperti `Bantuan`, `Diskusi`, `Pertanyaan`, atau `Pengembangan Aplikasi` jika nama proyek, fitur, atau tujuan yang lebih spesifik sudah diketahui.
9. Jangan mengubah judul secara berulang untuk variasi kecil dari topik yang sama.
10. Jangan menyatakan judul berhasil diubah sebelum mekanisme Kilo Code mengonfirmasi perubahan tersebut.

## Cara Menentukan Pergantian Topik

Anggap topik utama berganti apabila satu atau lebih kondisi berikut terjadi:

- Pengguna mulai mengerjakan proyek atau repository lain yang tidak sekadar menjadi referensi pekerjaan saat ini.
- Tujuan pekerjaan berubah menjadi tugas mandiri yang berbeda, misalnya dari audit kode menjadi perancangan UI.
- Fokus utama berpindah ke fitur, masalah, atau hasil akhir lain yang membutuhkan rangkaian pekerjaan tersendiri.
- Pengguna secara eksplisit meminta mengganti fokus pembahasan.

Jangan anggap topik berganti apabila pembahasan hanya mencakup detail implementasi, debugging lanjutan, klarifikasi, atau keputusan teknis yang masih merupakan bagian dari pekerjaan utama.

## Prosedur Pembaruan

1. Identifikasi tujuan utama yang sedang dikerjakan berdasarkan pesan terbaru dan konteks percakapan yang masih relevan.
2. Bandingkan tujuan tersebut dengan judul sesi saat ini.
3. Jika judul sudah sesuai, pertahankan.
4. Jika judul generik, tidak relevan, atau menggambarkan pekerjaan lama setelah terjadi pergantian topik utama, buat judul baru.
5. Gunakan fitur, perintah, API, atau mekanisme pengelolaan judul sesi yang memang tersedia dan didukung oleh Kilo Code.
6. Jika tidak ada mekanisme perubahan judul yang dapat diakses AI, jangan berpura-pura mengubah judul dan jangan hanya mengulang judul baru seolah perubahan sudah diterapkan. Sampaikan keterbatasan tersebut secara singkat dan jangan membuat mekanisme atau tool fiktif.

## Format Judul

- Gunakan bahasa Indonesia.
- Utamakan sekitar 2–7 kata.
- Sebutkan proyek, fitur, atau pekerjaan spesifik jika sudah diketahui.
- Gunakan frasa yang mudah dipahami dan dicari kembali di riwayat sesi.
- Hindari emoji, sapaan, tanggal, nomor urut, dan awalan generik kecuali benar-benar diperlukan.

Contoh:

- `Greeting` → `Optimasi Sistem Kilo Code`
- `New Task` → `Audit Repository Flutter`
- `Diskusi` → `Perancangan UI Aplikasi WiFi`
- `Optimasi Sistem Kilo Code` → `Pengembangan Aplikasi YouTube` ketika pekerjaan utama benar-benar beralih ke proyek tersebut.

## Prioritas

Aturan ini berlaku untuk semua sesi dan proyek. Instruksi eksplisit pengguna mengenai judul sesi selalu menjadi prioritas.