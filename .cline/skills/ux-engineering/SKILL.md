---
name: ux-engineering
description: Gunakan saat merancang, membuat, meninjau, atau memperbaiki pengalaman pengguna lintas framework, termasuk hierarki layar, area sentuh, label aksesibilitas, formulir, umpan balik, dan pencegahan kesalahan pengguna.
---

# UX Engineering

## Tujuan

Menstandarkan keputusan pengalaman pengguna yang berlaku untuk semua framework dan platform, agar setiap layar mudah dipahami, nyaman dioperasikan, dan memberi umpan balik yang jelas. Skill ini berlaku untuk semua repository tanpa memandang framework, platform, domain, atau nama komponennya; contoh tampilan dari satu repository tidak membatasi penerapan prinsip yang sama pada repository lain yang tujuannya sama (mis. menampilkan daftar musik, produk, atau artikel). Skill ini hanya memiliki prinsip dan kriteria penerimaan; cara menerapkan prinsip pada teknologi tertentu dimiliki skill teknologi pendampingnya (mis. `ux-engineering-expo` untuk React Native Expo). Skill ini tidak menggantikan skill tema, navigasi/tab, daftar/gulir, keadaan data, atau konstruksi komponen yang sudah ada.

## Prinsip

1. **Satu hierarki yang jelas.** Setiap layar mempunyai satu tujuan utama dan satu aksi utama untuk tujuan itu. Informasi disusun menurut tugas pengguna, bukan menurut struktur data atau urutan penyimpanan.
2. **Semua kontrol mudah dijangkau.** Area sentuh setiap tombol dan baris yang dapat ditekan minimal 44 unit layar pada dimensi yang lebih kecil; 48 unit dianjurkan bila ruang memungkinkan. Kontrol yang berdekatan tidak boleh sampai mudah salah tekan. Angka ini adalah patokan kenyamanan platform dan secara sengaja lebih ketat daripada batas minimum hukum WCAG tingkat AA (kriteria 2.5.8: 24×24 CSS px, dengan pengecualian jarak dan kontrol setara); bila suatu pekerjaan mengklaim kepatuhan WCAG, kedua angka itu wajib dibedakan dan tidak saling menggantikan.
3. **Kontrol tanpa teks tetap dapat dikenali.** Tombol yang hanya memakai ikon wajib mempunyai nama aksesibilitas yang menjelaskan tindakan pengguna, bukan penampilan ikon (mis. "Hapus sandi", bukan "ikon tempat sampah").
4. **Formulir dapat diisi tanpa menebak.** Setiap kolom wajib mempunyai label yang tetap terlihat. Placeholder hanya membantu pengisian dan tidak pernah menjadi pengganti label. Pesan galat ditempatkan dekat kolomnya, memakai bahasa pengguna, dan menjelaskan cara memperbaikinya.
5. **Keadaan tampil apa adanya.** Keadaan sedang memuat, kosong, tidak ditemukan, gagal, dan berhasil adalah lima keadaan berbeda; tidak ada satu keadaan pun yang disamarkan sebagai keadaan lain.
6. **Aksi berisiko tidak terjadi sekali sentuh.** Aksi yang merusak data atau sulit dibatalkan wajib meminta konfirmasi atau menyediakan cara membatalkan. Aksi destruktif harus dapat dibedakan dari aksi aman tanpa hanya mengandalkan warna.
7. **Tahan terhadap isi ekstrem.** Tampilan tetap terbaca dan tidak terpotong ketika teks sistem diperbesar, judul menjadi panjang, atau layar menjadi sempit. Isi penting tidak disembunyikan hanya demi kerapian visual.
8. **Konsisten di seluruh aplikasi.** Pola yang sama memakai label, posisi, dan umpan balik yang sama di semua layar. Pengguna tidak perlu mempelajari ulang cara kerja yang sama di tempat berbeda.
9. **Umpan balik mengikuti sebab.** Pesan umpan balik menyebut keadaan yang benar-benar terjadi dan langkah berikutnya bagi pengguna, bukan sekadar "berhasil" atau "gagal".

## Langkah

1. Baca layar, komponen yang dipakai, dan skill teknologi pendamping yang berlaku sebelum mengubah apa pun.
2. Tentukan satu tujuan utama layar, satu aksi utama, dan urutan informasi menurut tugas pengguna.
3. Terapkan prinsip 1 sampai 9 pada setiap elemen interaktif layar; catat prinsip mana yang tidak berlaku dan alasannya.
4. Serahkan penerapan teknis (token, properti komponen, pola kode) kepada skill teknologi pendamping; jangan menulis nama API atau nilai teknologi tertentu di lapis global ini.
5. Periksa ulang kode hasil perubahan terhadap prinsip: hierarki, area sentuh, nama aksesibilitas, label formulir, keadaan, dan pengaman aksi berisiko.
6. Laporkan pemeriksaan yang benar-benar dijalankan; perilaku di perangkat yang belum dibuktikan dinyatakan belum terverifikasi.

## Pemicu penggunaan

- Pengguna meminta membuat, meninjau, atau memperbaiki pengalaman pengguna pada layar, komponen, atau alur aplikasi.
- Keluhan pengguna menyangkut UI/UX: tampilan membingungkan, tombol sulit ditekan, formulir sulit diisi, atau umpan balik tidak jelas.
- Menambah layar, komponen interaktif, formulir, atau dialog baru pada framework apa pun.

## Yang tidak dilakukan

- Jangan membuat sistem desain baru, token warna/jarak baru, atau pustaka komponen baru di dalam skill ini; keputusan tersebut mengikuti skill dan konvensi proyek yang sudah ada.
- Jangan menulis properti, nama komponen, atau pola kode khusus satu framework di lapis global ini.
- Jangan melonggarkan prinsip di sini demi mengikuti pola teknologi tertentu; bila pola pendamping bertentangan dengan prinsip ini, laporkan konfliknya kepada pengguna.
- Jangan mengganti tanggung jawab skill tema, navigasi/tab, daftar/gulir, keadaan data, atau konstruksi komponen.
- Jangan mengklaim pengalaman di perangkat sudah nyaman hanya dari pemeriksaan kode atau pemeriksaan statis bila perangkat belum membuktikannya.
- Jangan mengunci prinsip pada satu repository, satu domain, atau satu nama komponen; pola dari satu repo hanya contoh penerapan untuk repo lain dengan tujuan pengguna yang sama.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill ini.
2. Lapis global ini adalah pemilik tunggal prinsip pengalaman pengguna lintas framework; skill teknologi pendamping hanya menerapkan, tidak menerbitkan ulang atau melonggarkan prinsip ini.
3. Setiap layar baru atau yang diubah wajib mempunyai satu tujuan utama dan satu aksi utama yang dapat disebutkan alasannya.
4. Setiap kontrol interaktif wajib memenuhi area sentuh minimum 44 unit layar dan mempunyai nama aksesibilitas yang menjelaskan tindakan pengguna.
5. Setiap kolom formulir yang penting wajib mempunyai label yang tetap terlihat; placeholder tidak boleh menjadi satu-satunya petunjuk.
6. Keadaan memuat, kosong, tidak ditemukan, gagal, dan berhasil wajib dibedakan dalam penilaian UX; kegagalan proses tidak boleh disamarkan sebagai data kosong.
7. Aksi yang merusak data atau sulit dibatalkan wajib melewati konfirmasi atau pembatalan, dan dapat dibedakan tanpa warna semata.
8. Bila pekerjaan menyentuh teknologi tertentu, muat skill teknologi pendampingnya di folder teknologinya (untuk Expo: `ux-engineering-expo` di folder `react_expo`) dan terapkan kedua skill bersamaan.
9. Jalankan pemeriksaan yang diwajibkan skill pendamping dan aturan repository; laporkan hal yang belum terverifikasi secara jujur.
10. Cakupan skill ini adalah semua repository lintas framework; contoh dari satu repository tidak membatasi kewajiban prinsip pada repository lain yang mempunyai tujuan pengguna yang sama.
