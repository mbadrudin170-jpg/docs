# Aturan Fallback Pemuatan Skill

## Tujuan

Memastikan agent tetap membaca dan menerapkan instruksi skill ketika mekanisme pemuatan skill gagal, selama file `SKILL.md` dan bahan pendukung yang diwajibkan masih dapat diakses.

## Cakupan

Berlaku global untuk semua skill, repository, framework, bahasa, dan kategori proyek yang menggunakan konfigurasi Kilo ini.

## Aturan wajib

1. **Bedakan kegagalan loader dari kegagalan akses file.** Error dari tool `skill`—misalnya binary `rg` tidak ditemukan, timeout, atau kegagalan internal loader—bukan bukti bahwa file `SKILL.md` tidak ada atau tidak dapat dibaca.
2. Setelah tool `skill` gagal, jangan berhenti, jangan langsung melaporkan skill tidak dapat dimuat, dan jangan mengulang pemanggilan loader yang sama tanpa mengatasi penyebab kegagalannya.
3. Ambil path persis dari metadata skill, daftar skill, indeks, atau konfigurasi. Gunakan tool `Read` untuk membaca seluruh file `SKILL.md` secara langsung. Jika path file sudah diketahui, jangan gunakan `rg` hanya untuk menemukan atau membaca ulang file tersebut.
4. Jika tool `Read` tidak tersedia atau gagal, gunakan metode pembacaan file lain yang tersedia. Melalui terminal, gunakan `cat` atau `sed` pada path yang sama. Pastikan seluruh isi terbaca; lanjutkan pembacaan jika output terpotong.
5. Jika path skill belum diketahui, cari melalui indeks, metadata, atau daftar skill. Bila pencarian berbasis `rg` gagal, gunakan metode pencarian alternatif seperti `find`, `grep`, atau `grep -r`.
6. **Kasus bootstrap skill ripgrep:** jika tool `skill` gagal saat memuat skill `ripgrep` karena binary `rg` hilang atau masalah loader sejenis, baca langsung file `SKILL.md` pada path yang tercantum di indeks menggunakan `Read` (atau `cat`/`sed`). Jangan meminta loader yang sama memuat skill ripgrep untuk memperbaiki loader yang sedang gagal. Setelah file terbaca, ikuti fallback pencarian yang dijelaskan oleh skill tersebut.
7. **Inventarisasi seluruh rujukan pendukung dalam skill.** Setelah membaca `SKILL.md` sampai selesai, telusuri seluruh isi file untuk menemukan path file lokal, tautan Markdown, URL, nama dokumen, dan rujukan lain yang disebut sebagai referensi, dokumentasi, panduan, prasyarat, sumber, atau bahan pendukung pada langkah prosedurnya. Jangan hanya membaca `SKILL.md`, dan jangan mengabaikan rujukan hanya karena tidak secara eksplisit diberi kata "wajib". Bedakan dokumen pendukung dari URL endpoint, contoh string, potongan kode, atau nilai data yang hanya menjadi ilustrasi.
8. **Baca semua rujukan pendukung yang berlaku.** Baca isi lengkap setiap dokumen atau file yang menjadi dasar instruksi, prosedur, persyaratan, atau keputusan dalam skill. Untuk path lokal, selesaikan path relatif terhadap file yang menyebutkannya (kecuali path tersebut secara eksplisit berakar pada root repository), lalu baca dari awal sampai akhir. Untuk URL dokumentasi atau referensi eksternal, ambil dan baca isi halaman dengan `webfetch` atau alat pembaca halaman lain yang tersedia; cuplikan hasil pencarian, judul halaman, metadata, atau sekadar membuka tautan tidak dihitung sebagai pembacaan. Jika skill mencantumkan rujukan bersyarat, baca saat kondisi yang disebutkan berlaku. Rujukan yang secara jelas hanya contoh atau bacaan opsional di luar pekerjaan aktif tidak perlu diperlakukan sebagai prasyarat.
9. **Telusuri rujukan berantai.** Jika dokumen pendukung yang wajib dan berlaku menunjuk dokumen atau file lain sebagai dasar prosedur atau sebagai bahan yang harus dibaca, tambahkan rujukan tersebut ke daftar pemeriksaan dan baca juga. Ulangi sampai tidak ada rujukan pendukung wajib atau bersyarat yang berlaku dan belum diperiksa. Catat rujukan yang sudah dibaca agar tidak terjadi pembacaan berulang atau siklus. Jika rujukan menunjuk `SKILL.md` lain, evaluasi sebagai skill relevan melalui indeks dan ikuti aturan Skills-First serta batas satu kali pemuatan.
10. **Gunakan fallback untuk setiap rujukan yang gagal dibaca.** Jika file pendukung lokal tidak dapat dibaca lewat `Read`, coba metode langsung lain seperti `cat` atau `sed`; jika path belum diketahui, gunakan indeks, daftar file, `find`, atau `grep`. Jika URL eksternal gagal diakses melalui `webfetch`, coba alat pembaca halaman lain yang tersedia. Jangan menganggap loader skill yang gagal berarti rujukan pendukung juga tidak dapat diakses.
11. Jika `SKILL.md` berhasil dibaca tetapi ada rujukan pendukung wajib yang belum dapat diakses setelah semua metode yang tersedia dicoba, catat skill sebagai **SKILL.md terbaca, referensi belum lengkap**. Jangan menyatakan seluruh skill sudah ditinjau atau diterapkan sepenuhnya. Sertakan path/URL dan error nyata, lalu lanjutkan memuat skill relevan lainnya. Kegagalan membaca rujukan tidak boleh membuat agent mengklaim file `SKILL.md` itu sendiri tidak ditemukan.
12. Jika `SKILL.md` dan seluruh rujukan pendukung wajib yang berlaku berhasil dibaca, patuhi seluruh instruksinya. Bila file `SKILL.md` dibaca secara langsung sebagai fallback, catat metode pemuatan sebagai **Fallback Read**, bukan **Gagal**.
13. Nyatakan file skill tidak dapat dimuat hanya jika file `SKILL.md` tidak ditemukan atau seluruh metode pembacaan langsung yang tersedia gagal. Sertakan path dan error nyata dari metode yang sudah dicoba.
14. Kegagalan memuat satu skill tidak boleh menghentikan pemuatan skill relevan lainnya. Lanjutkan proses untuk skill lain yang sudah dipilih.
15. **Pembacaan langsung adalah satu kali pemuatan.** Pembacaan langsung yang berhasil menurut butir 3–4 dihitung sebagai pemuatan penuh file `SKILL.md` tersebut dalam sesi berjalan dan wajib mencakup seluruh isi dari awal hingga akhir; jangan memanggil tool `skill` atau membaca ulang file yang sama dalam sesi yang sama, kecuali pekerjaan saat ini akan mengubah file `SKILL.md` itu sendiri atau pembacaan sebelumnya terpotong. Gunakan hasil pembacaan yang sudah ada untuk rujukan yang telah dibaca penuh. Batas satu kali pemuatan ini mengikuti bagian **Wajib Skills-First** pada `AGENTS.md` dan tidak berlaku bagi skill relevan yang belum pernah dimuat atau dibaca, karena skill seperti itu tetap wajib dimuat penuh sebelum dipakai dan tidak boleh dilewatkan dengan alasan batas satu kali.

## Verifikasi

Sebelum menyatakan sebuah skill telah dimuat dan ditinjau sepenuhnya:

1. Pastikan seluruh isi `SKILL.md` telah dibaca. Jika pembacaan terpotong, lanjutkan dari bagian yang belum terbaca.
2. Buat daftar rujukan pendukung yang ditemukan di dalam `SKILL.md` dan dokumen pendukung turunannya, beserta statusnya: **sudah dibaca penuh**, **bersyarat dan tidak terpicu**, **hanya contoh/opsional**, atau **tidak dapat diakses**.
3. Pastikan seluruh rujukan wajib dan rujukan bersyarat yang relevan dengan pekerjaan sudah dibaca penuh; untuk rujukan yang tidak dapat diakses, catat path/URL dan error nyata.
4. Jangan menyamakan metadata/deskripsi skill, daftar nama referensi, cuplikan pencarian, atau judul halaman dengan isi instruksi dan dokumen yang benar-benar sudah dibaca.

Skill hanya boleh dilaporkan telah dimuat dan ditinjau sepenuhnya bila `SKILL.md` serta seluruh rujukan pendukung wajib yang berlaku sudah dibaca. Jika belum, laporkan statusnya secara terpisah dan jelaskan bagian yang belum dapat diterapkan.
