---
name: penelusuran-sumber-web
description: >-
  Gunakan skill ini saat pekerjaan memerlukan pencarian dan pembacaan langsung sumber web, termasuk artikel berita, dokumen resmi, dokumentasi teknis, atau ketika pengguna meminta membuka lebih banyak artikel, memperluas sumber, maupun menggunakan webfetch alih-alih websearch. Skill ini membedakan penemuan kandidat URL melalui websearch dari pemeriksaan isi halaman melalui webfetch, serta menjaga daftar URL yang sudah dibuka, belum dibuka, dan gagal diakses. Gunakan juga ketika pengguna mengoreksi jenis atau jumlah tindakan web agar respons berikutnya menambah halaman yang benar-benar diperiksa, bukan mengulang pencarian atau ringkasan. Skill ini mengatur prosedur penelusuran lintas topik; penilaian kebenaran klaim tetap mengikuti skill verifikasi fakta yang sesuai.
metadata:
  scope: global
  category: research
---

# Penelusuran Sumber Web

## Tujuan

Memastikan permintaan pencarian dan pembacaan sumber web dilaksanakan dengan tool yang tepat, setiap artikel yang dilaporkan benar-benar dibuka, serta perluasan sumber menghasilkan bukti baru yang dapat ditelusuri.

## Langkah

1. **Tafsirkan tindakan yang diminta.**
   - Mencari artikel atau menemukan URL baru: gunakan websearch bila tersedia dan diizinkan.
   - Membuka URL yang sudah diberikan atau ditemukan: gunakan webfetch.
   - Membuka lebih banyak artikel: lanjutkan dengan URL kandidat yang belum dibuka dari hasil pencarian atau konteks sebelumnya; cari kandidat baru hanya bila diperlukan dan tidak dilarang pengguna.
   - Jika pengguna secara eksplisit meminta webfetch, bukan websearch, jangan jalankan websearch. Gunakan URL yang sudah tersedia. Jika tidak ada URL kandidat yang tersisa, jelaskan bahwa URL baru perlu diberikan atau pencarian perlu diizinkan.
2. **Buat daftar penelusuran.** Catat URL unik, judul/penerbit/tanggal jika tersedia, klaim atau aspek yang hendak diperiksa, dan status: belum dibuka, dibaca penuh, dibaca sebagian, gagal, atau duplikat.
3. **Buka sumber satu per satu.** Panggil webfetch untuk setiap URL yang dipilih. Periksa isi utama halaman dan bagian yang relevan; jangan menyimpulkan isi artikel dari judul, cuplikan, URL, atau hasil pencarian.
4. **Perluas pembacaan saat diminta.** Jangan menjawab permintaan memperbanyak pembacaan hanya dengan menambah query websearch, mengulang daftar sumber lama, atau merangkum kembali hasil sebelumnya. Buka URL relevan yang belum diperiksa. Pilih artikel independen dan aspek yang saling melengkapi; hindari salinan, sindikasi, serta artikel yang hanya mengulang sumber sama.
5. **Periksa kelengkapan hasil.** Bedakan pembacaan penuh dari sebagian. Jika halaman gagal, terpotong, paywall, atau hanya mengembalikan metadata, catat keterbatasannya dan jangan mengklaim sumber telah dibaca penuh.
6. **Bandingkan sumber.** Catat tanggal publikasi dan pembaruan, penerbit, sumber asal yang dikutip, bukti spesifik, serta perbedaan konteks. Banyak artikel bukan otomatis banyak bukti independen.
7. **Jawab berdasarkan hasil aktual.** Sebutkan halaman baru yang benar-benar berhasil dibuka dan kontribusi informasinya. Jangan mengulang kesimpulan lama seolah-olah merupakan hasil pembacaan tambahan.

## Pemicu penggunaan

- Pengguna meminta mencari, membuka, membaca, atau memeriksa artikel maupun halaman web.
- Pengguna meminta memperbanyak artikel yang dibuka atau menambah sumber yang diperiksa.
- Pengguna membedakan instruksi webfetch dari websearch, atau mengoreksi tindakan web yang dilakukan.
- Riset memerlukan pelacakan sumber, tanggal publikasi, isi artikel, atau status akses.

## Yang tidak dilakukan

- Jangan menganggap hasil websearch sebagai bukti isi artikel.
- Jangan menyebut URL sebagai halaman yang sudah dibaca sebelum webfetch berhasil mengembalikan isi yang relevan.
- Jangan menghitung query pencarian, URL duplikat, atau pengulangan ringkasan sebagai penambahan artikel yang dibaca.
- Jangan menjalankan websearch setelah pengguna secara eksplisit melarangnya.
- Jangan menganggap banyaknya artikel sebagai pengganti kualitas, independensi, atau kecocokan bukti.
- Jangan mengambil keputusan faktual hanya dari skill ini; gunakan skill verifikasi domain yang sesuai.

## Aturan wajib

1. Pilih tool sesuai tindakan: websearch menemukan URL, webfetch membaca URL.
2. Permintaan eksplisit pengguna untuk membuka lebih banyak artikel mengesampingkan kebiasaan membatasi pembacaan hanya pada satu atau beberapa sumber terbaru, selama halaman tetap relevan.
3. Ketika pengguna menyebut webfetch bukan websearch, gunakan hanya URL yang tersedia dan jangan mencari URL baru sampai pengguna mengizinkannya.
4. Pertahankan daftar URL agar artikel yang sama tidak dibuka atau dihitung berulang tanpa alasan.
5. Laporkan kegagalan tool dan batas akses yang sebenarnya; jangan mengarang jumlah, isi, tanggal, atau status pembacaan.
6. Gunakan Bahasa Indonesia dan tempatkan tautan sumber dekat dengan klaim yang didukung.
