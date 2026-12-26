---
description: Simpan pertanyaan konten dan lakukan riset faktual yang dapat ditelusuri.
agent: code
---

# Riset Pertanyaan Konten

Simpan pertanyaan pengguna secara utuh, verifikasi melalui sumber tepercaya, lalu catat hasilnya pada dua file di folder proyek konten.

## Lokasi dan konteks proyek

1. Tentukan folder proyek aktif dari path workspace dan percakapan saat ini. Contoh: `video_short/kapal-kuno-vietnam/`.
2. Pastikan folder tersebut benar-benar folder satu proyek konten, bukan root `video_short/` atau folder kategori umum.
3. Jika ada lebih dari satu kandidat atau proyek tidak dapat dipastikan, ajukan satu pertanyaan untuk meminta path proyek. Jangan membuat folder baru atau memilih berdasarkan tebakan.
4. Gunakan dua file langsung di dalam folder proyek:
   - `gudang-pertanyaan.md`
   - `gudang-riset.md`
5. Buat file yang belum ada. Jika sudah ada, baca seluruh isinya dan pertahankan catatan lama. Jangan menimpa atau menghapus isi yang sudah tersimpan.

## Menentukan pertanyaan

1. Gunakan pertanyaan yang diberikan secara eksplisit. Jika tidak ada pada argumen atau konteks percakapan, tanyakan pertanyaan yang hendak diteliti.
2. Simpan teks pertanyaan asli tanpa mengubah kata, maksud, batasan, atau sudut pertanyaannya. Boleh menambahkan ID dan metadata di sekelilingnya, tetapi jangan mengganti teks aslinya.
3. Periksa `gudang-pertanyaan.md` dan `gudang-riset.md` untuk menemukan pertanyaan atau riset yang sama secara persis maupun substansial.
4. Jika pertanyaan duplikat, jangan menambahkan entri baru. Gunakan ID dan riset yang sudah ada; lakukan riset tambahan hanya jika ada kekurangan atau informasi yang perlu diperbarui.
5. Jika pertanyaannya berbeda, buat ID unik berurutan, misalnya `Q-001`. Buat ID riset `R-001` untuk hasil riset baru. Periksa ID terakhir sebelum menentukan nomor.
6. Satu hasil riset dapat dihubungkan dengan beberapa ID pertanyaan jika bukti dan ruang lingkupnya memang sama. Catat semua ID penghubung; jangan menggabungkan pertanyaan yang berbeda hanya karena topiknya mirip.

## Menyimpan pertanyaan

Tambahkan entri ke `gudang-pertanyaan.md` dengan format:

```md
## Q-001 — [judul ringkas tanpa mengubah pertanyaan asli]

- Pertanyaan asli: "[salin persis pertanyaan pengguna]"
- Tanggal dicatat: YYYY-MM-DD
- Status: Menunggu riset / Sudah diriset
- ID riset: R-001
```

Judul hanya label pemindai; pertanyaan asli tetap menjadi acuan. Jangan mengubah pertanyaan asli menjadi judul atau ringkasan.

## Melakukan riset dan verifikasi

1. Pecah pertanyaan menjadi subpertanyaan faktual yang diperlukan untuk menjawabnya. Pertahankan ruang lingkup pertanyaan pengguna.
2. Periksa ketersediaan tool pencarian dan pembaca halaman web pada agent aktif. Gunakan pencarian web nyata dan baca halaman sumber, bukan hanya snippet hasil pencarian.
3. Utamakan sumber primer yang relevan: dokumen resmi, arsip, catatan asli, data, publikasi penelitian asli, artefak/katalog museum, atau pernyataan pihak terkait. Pilih sumber primer sesuai bidang dan konteks.
4. Silangkan temuan dengan setidaknya dua sumber independen yang kredibel jika tersedia. Untuk topik sejarah/arkeologi, utamakan publikasi akademik, jurnal, lembaga penelitian, universitas, dan museum. Untuk berita/peristiwa terkini, gunakan sumber primer dan laporan dari media independen.
5. Jangan menganggap dua artikel yang menyalin siaran pers atau satu sumber yang sama sebagai dua konfirmasi independen.
6. Periksa tanggal publikasi/pembaruan sumber, tanggal peristiwa yang dibahas, penulis/penerbit, konteks, dan apakah sumber benar-benar mendukung klaim.
7. Baca sumber yang mendukung fakta penting secara langsung. Jangan mengutip halaman yang hanya menampilkan judul atau snippet seolah-olah sudah diverifikasi.
8. Jika sumber primer tidak tersedia, nyatakan secara eksplisit. Jangan menggantinya dengan sumber sekunder seolah-olah primer.
9. Jika sumber saling bertentangan, catat masing-masing posisi dan bukti. Jangan memilih salah satu tanpa alasan yang dapat dipertanggungjawabkan.
10. Jangan mengisi celah informasi dengan dugaan, narasi dramatis, angka, kutipan, atau detail yang tidak didukung bukti.
11. Jika tool web tidak tersedia, ditolak, atau gagal, hentikan klaim bahwa riset telah diverifikasi. Simpan status keterbatasan dan laporkan kebutuhan riset lanjutan secara jelas.

## Menyimpan hasil riset

Tambahkan hasil pada `gudang-riset.md` dengan format yang konsisten:

```md
## R-001 — [topik riset]

- ID pertanyaan: Q-001
- Pertanyaan yang dijawab: [rujuk pertanyaan asli]
- Tanggal riset: YYYY-MM-DD
- Status riset: Terverifikasi / Sebagian terverifikasi / Diperdebatkan / Belum terverifikasi

### Jawaban ringkas

[Jawaban langsung berdasarkan bukti, beserta batas kepastiannya.]

### Temuan dan bukti

| ID    | Klaim/temuan | Status                                                         | Bukti dan batasan |
| ----- | ------------ | -------------------------------------------------------------- | ----------------- |
| F-001 | ...          | Terverifikasi / Sebagian / Diperdebatkan / Belum terverifikasi | ...               |

### Perbedaan atau kekosongan bukti

[Catat sumber yang bertentangan, hal yang belum diketahui, dan pertanyaan yang belum terjawab. Tulis "Tidak ditemukan" hanya setelah pemeriksaan yang memadai.]

### Sumber

1. [Judul] — [penerbit/penulis], [tanggal publikasi jika tersedia]. Jenis: [primer/sekunder]. Mendukung: [ID klaim]. URL: [tautan].
2. ...

### Batas penggunaan

[Hal yang aman dinyatakan, hal yang harus diberi konteks, dan klaim yang tidak boleh dinyatakan sebagai fakta.]
```

Jangan menulis status "Terverifikasi" jika sumber hanya berupa snippet, sumber tidak dapat dibaca, atau bukti tidak mendukung klaim. Bedakan fakta, interpretasi, estimasi, dan hipotesis.

## Batas tindakan

- Command ini boleh membuat atau memperbarui hanya `gudang-pertanyaan.md` dan `gudang-riset.md` pada folder proyek yang sudah dipastikan.
- Jangan membuat atau mengubah naskah, subtitle, audio, storyboard, prompt video, atau file produksi lain.
- Jangan memaksakan temuan agar sesuai dengan ide atau naskah yang sudah ada.
- Jangan menghapus hasil riset lama. Jika ada pembaruan, tambahkan catatan bertanggal dan jelaskan perubahan bukti.
- Jangan commit, push, atau memicu workflow.

## Verifikasi dan laporan

Sebelum selesai, baca ulang kedua file dan pastikan:

- Pertanyaan asli tersimpan persis dan tidak duplikat.
- ID pertanyaan dan riset saling terhubung.
- Setiap klaim penting memiliki bukti dan sumber yang dapat ditelusuri.
- Tanggal publikasi dibedakan dari tanggal kejadian.
- Temuan yang belum pasti atau bertentangan diberi label.
- Tidak ada file produksi lain yang berubah.

Laporkan path kedua file, ID yang dibuat atau digunakan ulang, ringkasan hasil, status verifikasi, sumber utama, dan keterbatasan riset.
