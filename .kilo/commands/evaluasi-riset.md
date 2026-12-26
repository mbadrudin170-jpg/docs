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

Periksa apakah pertanyaan terjawab langsung, subpertanyaan penting dibahas, temuan memiliki konteks dan batasan, bukti relevan dengan sudut Shorts, serta tidak ada celah yang dapat mengubah kesimpulan.

### 2. Validitas klaim dan bukti

- Pecah jawaban menjadi klaim yang dapat diperiksa.
- Cocokkan setiap klaim penting dengan sumber. Pastikan halaman benar-benar mendukung klaim, bukan sekadar membahas topik yang sama.
- Bedakan fakta langsung, interpretasi, estimasi, dugaan, dan klaim yang belum terbukti.
- Periksa angka, nama, lokasi, kronologi, kutipan, dan hubungan sebab-akibat.
- Temukan klaim tanpa bukti, bukti lemah, generalisasi, atau kesimpulan yang melampaui sumber.

### 3. Kualitas dan independensi sumber

- Buka halaman sumber. Jangan menyatakan tautan valid atau sumber telah dibaca jika fetch gagal.
- Utamakan sumber primer yang sesuai bidang, lalu bandingkan dengan setidaknya dua sumber independen yang kredibel bila tersedia.
- Periksa otoritas penerbit/penulis, dasar bukti, tanggal publikasi/pembaruan, dan relevansi sumber.
- Identifikasi sumber yang saling menyalin atau mengulang satu klaim tanpa bukti mandiri.
- Jika bukti primer terbatas, nilai sumber sekunder terbaik yang tersedia dan jelaskan keterbatasannya.
- Bedakan tanggal publikasi sumber, tanggal pembaruan, dan tanggal peristiwa.

### 4. Konsistensi dan kepastian

Bandingkan sumber pendukung dan sumber yang bertentangan. Catat perbedaan versi, ketidakpastian kronologi, estimasi, dan perdebatan ilmiah. Periksa apakah label kepastian sesuai kekuatan bukti. Jangan mengubah klaim yang belum terverifikasi menjadi fakta hanya karena berulang kali disebut.

### 5. Kelayakan untuk konten

Nilai kejelasan fakta utama, kekuatan detail spesifik, kebutuhan konteks, kemungkinan sudut Shorts, dan apakah cerita bergantung pada klaim utama yang lemah. Cerita menarik dengan bukti utama lemah tidak boleh dinyatakan layak.

## Verifikasi web

Gunakan pencarian web dan pembaca halaman untuk mengecek ulang sumber serta mencari konfirmasi independen atau sumber yang lebih kuat. Jika tool tidak tersedia atau gagal, lakukan hanya pemeriksaan internal yang dapat dibuktikan, tandai evaluasi sebagai terbatas, jangan memberi status "Layak", dan jelaskan bagian yang belum diverifikasi.

## Status akhir

Gunakan satu status untuk setiap ID riset:

- **Layak** — pertanyaan terjawab, klaim utama didukung bukti kuat, sumber relevan dan cukup independen, tanpa celah kritis.
- **Layak dengan catatan** — inti riset cukup kuat, tetapi ada keterbatasan atau bagian yang perlu diberi konteks.
- **Belum layak** — klaim utama tidak didukung, sumber tidak memadai/bertentangan secara material, atau pertanyaan belum terjawab.
- **Evaluasi terbatas** — verifikasi sumber eksternal tidak dapat dilakukan; kelayakan belum dapat dipastikan.

Jangan membuat skor angka tanpa metodologi. Sertakan alasan spesifik.

## Mencatat hasil evaluasi

Simpan hasil pada bagian `## Evaluasi Riset` di `gudang-riset.md`, dikelompokkan berdasarkan ID riset. Jika bagian sudah ada, perbarui hanya catatan ID yang diperiksa; pertahankan evaluasi ID lain dan seluruh temuan/sumber.

Format:

```md
## Evaluasi Riset

### R-001 — YYYY-MM-DD

- Status: Layak / Layak dengan catatan / Belum layak / Evaluasi terbatas
- Cakupan pemeriksaan: [internal dan/atau verifikasi web]

#### Temuan
- [Klaim/bukti/sumber yang kuat]
- [Klaim tanpa bukti, sumber lemah, konflik, atau kekosongan]

#### Perbaikan riset yang diperlukan
- [Langkah spesifik; "Tidak ada" jika tidak ada]

#### Batas penggunaan konten
- [Klaim aman dan konteks yang wajib dipertahankan]
```

Jangan menulis ulang, menghapus, atau mengubah temuan riset asli. Jika bukti baru dapat mengubah hasil, laporkan sebagai usulan pembaruan; jangan memasukkannya diam-diam.

## Batas tindakan

- Hanya baca kedua file gudang dan perbarui bagian `Evaluasi Riset` pada `gudang-riset.md`.
- Jangan mengubah pertanyaan asli, temuan, daftar sumber, naskah, subtitle, audio, storyboard, prompt video, atau file produksi lain.
- Jangan otomatis memperbaiki riset atau menyesuaikannya dengan naskah.
- Jangan commit, push, atau memicu workflow.

## Verifikasi dan laporan

Baca ulang bagian evaluasi dan pastikan temuan asli tidak berubah. Laporkan path proyek dan ID, status tiap riset beserta alasan, klaim/sumber bermasalah, riset tambahan, batas klaim aman, serta apakah verifikasi web lengkap atau terbatas.