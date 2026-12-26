---
description: Audit kualitas, bukti, dan kelayakan gudang riset sebelum produksi konten.
agent: code
---

# Evaluasi Gudang Riset

Evaluasi apakah hasil riset di folder proyek sudah cukup kuat, akurat, dan relevan untuk menjadi landasan produksi YouTube Shorts.

## Lokasi dan prasyarat

1. Tentukan folder proyek aktif dari workspace dan konteks percakapan. Contoh: `video_short/kapal-kuno-vietnam/`.
2. Pastikan folder yang dipilih adalah folder satu proyek, bukan root `video_short/` atau folder kategori.
3. Jika path proyek tidak jelas atau ada beberapa kandidat, tanyakan satu klarifikasi. Jangan menebak atau membuat folder.
4. Baca seluruh isi `gudang-pertanyaan.md` dan `gudang-riset.md`. Jika salah satu tidak ada, laporkan file yang hilang dan hentikan evaluasi terkait; jangan membuat data pengganti.
5. Cocokkan ID pertanyaan dan ID riset. Jika ada beberapa entri, evaluasi masing-masing dan jangan mencampur bukti antarpertanyaan.

## Prosedur evaluasi

### 1. Kelengkapan dan relevansi

- Apakah pertanyaan asli telah dijawab secara langsung?
- Apakah semua subpertanyaan penting telah dibahas?
- Apakah temuan memiliki konteks, batasan, dan detail yang cukup?
- Apakah bukti relevan dengan sudut cerita yang mungkin dikembangkan menjadi Shorts?
- Apakah ada celah informasi yang dapat mengubah kesimpulan?

### 2. Validitas klaim dan bukti

- Pecah jawaban menjadi klaim yang dapat diperiksa.
- Cocokkan setiap klaim penting dengan sumber yang dicantumkan.
- Pastikan isi halaman benar-benar mendukung klaim, bukan sekadar membahas topik yang sama.
- Bedakan fakta langsung, interpretasi, estimasi, dugaan, dan klaim yang belum terbukti.
- Periksa konsistensi angka, nama, lokasi, kronologi, kutipan, dan hubungan sebab-akibat.
- Temukan klaim tanpa bukti, bukti yang terlalu lemah, generalisasi, atau kesimpulan yang melampaui sumber.

### 3. Kualitas dan independensi sumber

- Verifikasi tautan sumber dengan membuka halaman aslinya. Jangan menyatakan tautan valid atau sumber telah dibaca jika fetch gagal.
- Utamakan sumber primer yang sesuai bidang, lalu bandingkan dengan setidaknya dua sumber independen yang kredibel bila tersedia.
- Periksa otoritas penerbit/penulis, metode atau dasar bukti, tanggal publikasi/pembaruan, serta relevansi sumber terhadap periode yang dibahas.
- Identifikasi sumber saling menyalin, mengutip sumber yang sama, atau mengulang satu klaim tanpa bukti mandiri.
- Untuk topik yang bukti primernya terbatas, nilai sumber sekunder terbaik yang tersedia dan jelaskan keterbatasannya.
- Bedakan tanggal publikasi sumber, tanggal pembaruan, dan tanggal peristiwa.

### 4. Konsistensi dan kepastian

- Bandingkan sumber yang mendukung maupun yang bertentangan.
- Catat perbedaan versi, ketidakpastian kronologi, estimasi, dan perdebatan ilmiah.
- Periksa apakah label kepastian pada gudang riset sesuai dengan kekuatan bukti.
- Jangan mengubah klaim yang belum terverifikasi menjadi fakta hanya karena muncul berulang kali.

### 5. Kelayakan untuk konten

Nilai apakah riset:

- memiliki jawaban/fakta utama yang jelas;
- memiliki detail spesifik yang menarik tanpa sensasionalisme;
- menyediakan konteks agar penonton tidak salah memahami fakta;
- cukup kuat untuk dikembangkan menjadi satu atau beberapa sudut Shorts;
- tidak bergantung pada klaim utama yang lemah atau diperdebatkan tanpa penjelasan.

Kelayakan konten bukan pengganti akurasi. Cerita yang menarik tetapi bukti utamanya lemah tidak boleh dinyatakan layak.

## Verifikasi web

Gunakan tool pencarian web dan pembaca halaman yang tersedia untuk mengecek ulang sumber serta mencari konfirmasi independen atau sumber yang lebih kuat. Jika tool tidak tersedia atau gagal:

- lakukan hanya pemeriksaan struktur dan konsistensi internal yang memang dapat dibuktikan;
- tandai evaluasi sebagai terbatas;
- jangan memberi status "Layak" seolah-olah verifikasi sumber sudah dilakukan;
- jelaskan sumber/klaim mana yang belum dapat diverifikasi.

## Status akhir

Gunakan satu status untuk setiap ID riset:

- **Layak** — pertanyaan terjawab, klaim utama ditopang bukti kuat, sumber relevan dan cukup independen, serta tidak ada celah kritis.
- **Layak dengan catatan** — inti riset cukup kuat, tetapi terdapat keterbatasan atau bagian yang perlu diberi konteks sebelum digunakan.
- **Belum layak** — ada klaim utama tanpa dukungan, sumber tidak memadai/bertentangan secara material, atau pertanyaan belum terjawab.
- **Evaluasi terbatas** — pemeriksaan sumber eksternal tidak dapat dilakukan; status kelayakan belum dapat dipastikan.

Jangan membuat skor angka tanpa dasar metodologi. Sertakan alasan spesifik untuk setiap status.

## Mencatat hasil evaluasi

Simpan hasil evaluasi pada bagian `## Evaluasi Riset` di `gudang-riset.md`, dikelompokkan berdasarkan ID riset. Jika bagian tersebut sudah ada, perbarui hanya catatan evaluasi untuk ID yang sedang diperiksa; pertahankan evaluasi ID lain dan seluruh isi temuan/sumber.

Format:

```md
## Evaluasi Riset

### R-001 — YYYY-MM-DD

- Status: Layak / Layak dengan catatan / Belum layak / Evaluasi terbatas
- Cakupan pemeriksaan: [struktur internal dan/atau verifikasi web]

#### Temuan

- [Klaim/bukti/sumber yang kuat]
- [Klaim tanpa bukti, sumber lemah, konflik, atau kekosongan]

#### Perbaikan riset yang diperlukan

- [Langkah riset spesifik; tulis "Tidak ada" jika tidak ada]

#### Batas penggunaan konten

- [Klaim yang aman digunakan dan konteks yang wajib dipertahankan]
```

Jangan menulis ulang, menghapus, atau mengubah kesimpulan dan temuan riset asli. Evaluasi hanya mencatat hasil audit. Jika ditemukan bukti baru yang dapat mengubah hasil, laporkan sebagai usulan pembaruan; jangan memasukkannya diam-diam ke temuan lama.

## Batas tindakan

- Hanya baca kedua file gudang dan perbarui bagian `Evaluasi Riset` pada `gudang-riset.md`.
- Jangan mengubah pertanyaan asli, temuan, daftar sumber, naskah, subtitle, audio, storyboard, prompt video, atau file produksi lain.
- Jangan otomatis memperbaiki riset atau menyesuaikannya dengan naskah.
- Jangan commit, push, atau memicu workflow.

## Verifikasi dan laporan

Baca ulang bagian evaluasi yang ditulis dan pastikan temuan asli tidak berubah. Laporkan:

- path proyek dan ID yang dievaluasi;
- status tiap riset beserta alasan;
- klaim/sumber yang bermasalah;
- riset tambahan yang diperlukan;
- batas klaim yang aman untuk digunakan dalam konten;
- apakah verifikasi web lengkap atau terbatas.
