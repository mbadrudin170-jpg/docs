---
name: memori
description: Gunakan saat menemukan informasi berguna yang perlu dipertahankan antar sesi, seperti keputusan arsitektur, konvensi, konfigurasi penting, root cause bug, batasan, konteks proyek yang tidak cukup dijelaskan oleh kode, maupun informasi baru mengenai keperibadian/preferensi pengguna. Skill ini mengatur pembaruan MEMORI.md di root proyek secara aman, ringkas, dan tanpa duplikasi. Sifatnya global: berlaku untuk semua jenis repo (Flutter/Expo dan lain-lain), tidak terkait submodule docs tertentu.
---

# Memori Proyek

## Tujuan

Menjaga `MEMORI.md` di root proyek sebagai memori jangka panjang proyek agar konteks penting tidak hilang antar sesi, termasuk informasi mengenai keperibadian dan preferensi pengguna, tanpa mencatat hal yang sudah jelas dari kode atau riwayat git.

## File target

- Path: `MEMORI.md` (root proyek).
- File ini adalah satu-satunya tempat memori proyek. Jangan membuat file memori lain atau menyebar konteks ke file lain.
- Jika file belum ada, buat dengan struktur minimal yang didefinisikan di bawah sebelum menambah entri.

## Pemicu penggunaan

Gunakan skill ini saat:

- Pengguna meminta mencatat, menyimpan, atau mengingat sesuatu, termasuk informasi mengenai keperibadian atau preferensi pengguna.
- Menemukan keputusan arsitektur, konvensi, atau batasan yang tidak tertulis di kode.
- Menemukan root cause bug, workaround, atau kegagalan yang berharga untuk diingat.
- Menemukan konfigurasi penting (versi, path, env, port, secret location bukan nilainya) yang sering dibutuhkan.
- Menyelesaikan tugas yang mengubah pemahaman proyek.
- Sebelum menutup sesi, jika ada temuan berguna yang belum tercatat.

Jangan gunakan skill ini hanya untuk narasi progres rutin atau ringkasan tugas yang sudah tercakup commit/git log.

## Yang dicatat

- Keputusan arsitektur dan alasannya.
- Konvensi penamaan, struktur, dan workflow yang disepakati.
- Batasan teknis dan keamanan yang harus dihormati.
- Root cause bug penting dan cara memperbaikinya.
- Konfigurasi penting dan lokasinya (tanpa nilai rahasia).
- Dependensi/versi yang kritis dan alasan pemilihannya.
- Informasi mengenai keperibadian dan preferensi pengguna yang relevan untuk interaksi jangka panjang.
- Hal yang sengaja tidak dilakukan dan alasannya.
- Tautan referensi resmi yang sering dipakai.

## Yang tidak dicatat

- Nilai secret, token, password, atau kredensial apa pun.
- Output log, stack trace panjang, atau dump data.
- Informasi yang sudah jelas dari kode, README, atau git history.
- Hipotesis yang belum diverifikasi (catat sebagai "belum terverifikasi" hanya jika bernilai).
- Duplikasi entri yang sudah ada.

## Struktur file

Gunakan struktur berikut. Jaga urutan dan judul konsisten agar mudah dicari.

```markdown
# Memori Proyek

## Ringkasan
Satu paragraf singkat tentang proyek dan status terkini.

## Keputusan
- [YYYY-MM-DD] Keputusan — alasan singkat.

## Konvensi
- [YYYY-MM-DD] Konvensi — konteks.

## Batasan
- [YYYY-MM-DD] Batasan — dampak.

## Bug dan Perbaikan
- [YYYY-MM-DD] Masalah — root cause — perbaikan.

## Konfigurasi
- [YYYY-MM-DD] Item — lokasi/nilai non-rahasia.

## Referensi
- [YYYY-MM-DD] Topik — URL.
```

Jika sebuah bagian kosong, biarkan judulnya dengan catatan "Belum ada." Jangan hapus judul bagian.

## Prosedur pembaruan

1. Baca `MEMORI.md` di root proyek terlebih dahulu. Jika tidak ada, buat dengan struktur minimal.
2. Tentukan bagian yang tepat untuk informasi baru.
3. Periksa duplikasi: jika informasi sudah ada, perbarui entri yang ada (tanggal dan isi) alih-alih menambah duplikat. Gunakan `reply_to`/konteks jika perlu, tetapi cukup edit langsung.
4. Tambahkan entri baru dengan format `- [YYYY-MM-DD] ...`. Gunakan tanggal hari ini dari konteks sistem, bukan tanggal asumsi.
5. Jaga entri ringkas: satu baris per fakta; maksimal ~2 kalimat. Pecah menjadi beberapa entri jika perlu.
6. Pertahankan urutan kronologis terbaru di atas dalam setiap bagian (terbaru dulu).
7. Jangan menulis ulang seluruh file; gunakan edit minimal pada bagian yang relevan.
8. Setelah memperbarui, verifikasi file terbaca dengan benar (tidak rusak format Markdown).

## Aturan wajib

1. Selalu gunakan bahasa Indonesia.
2. Jangan mencatat secret atau nilai sensitif; catat hanya lokasi/kunci, bukan nilainya.
3. Jangan menimpa informasi lama yang masih valid; tambahkan atau perbarui secara selektif.
4. Jangan mengarang tanggal, versi, atau fakta. Gunakan hanya yang terverifikasi dari kode/konfigurasi/eksekusi.
5. Jika informasi kontradiktif dengan memori lama, perbarui entri lama dengan catatan perubahan (mis. "diperbarui: ...") alih-alih menghapus tanpa jejak.
6. Jangan mencatat hal yang bersifat sementara atau hanya relevan untuk satu tugas kecuali diminta pengguna.
7. Perubahan memori tidak memerlukan commit kecuali pengguna memintanya. Jangan commit otomatis.

## Format entri

- Awali dengan tanggal dalam kurung siku: `[YYYY-MM-DD]`.
- Gunakan em dash (`—`) untuk memisahkan fakta dan alasan.
- Gunakan istilah teknis yang konsisten dengan proyek.
- Hindari opini; catat fakta dan keputusan.

Contoh:

```
- [2026-11-27] Backend memakai SQLite dan filesystem — keputusan awal untuk biaya rendah.
- [2026-11-27] `expo-dev-client` wajib ada sebelum Development Build — jangan install diam-diam di CI.
```

## Checklist

- [ ] `MEMORI.md` di root proyek dibaca sebelum edit.
- [ ] Informasi baru terverifikasi dan berguna jangka panjang.
- [ ] Tidak ada duplikasi atau secret.
- [ ] Format dan struktur dipertahankan.
- [ ] Tanggal menggunakan tanggal sistem.
- [ ] File terbaca dengan benar setelah edit.
