---
name: kerapian-kode
description: Gunakan saat menulis, meninjau, atau merapikan kode lintas bahasa/framework agar penamaan, struktur, alur, modularitas, dan keterbacaan terjaga tanpa mengubah perilaku.
---

# Kerapian Kode

## Tujuan dan cakupan

Meningkatkan keterbacaan, kejelasan maksud, kemudahan pengujian, dan pemeliharaan kode lintas bahasa/framework. Kerapian bukan mengejar kode terpendek, jumlah file, atau selera pribadi. Skill ini melengkapi—bukan menggantikan—linter, formatter, tes, code review, dan skill khusus.

## Prinsip

1. **Ikuti proyek.** Baca aturan, dokumentasi, konfigurasi, serta file sejenis. Ikuti arsitektur, idiom bahasa, penamaan, dan pola proyek. Pertahankan nama resmi API, tipe, anotasi, simbol eksternal, dan istilah domain.
2. **Nama bermakna.** Pilih nama yang menjelaskan peran/hasil; hindari nama generik atau singkatan ambigu. Boolean harus terbaca sebagai kondisi; fungsi menjelaskan tindakan/hasil. Jangan memperpanjang nama secara berlebihan. Parameter selector store yang lokal dan jelas boleh memakai s (mis. (s) => s.namaBidang), mengikuti pola pengelolaan-boilerplate; ini bukan aturan umum atau alasan mengganti semua selector.
3. **Tanggung jawab jelas.** Pecah fungsi/kelas/komponen/modul hanya bila tanggung jawab atau alasan perubahannya berbeda. Jangan mengejar batas baris, membuat wrapper tanpa nilai, atau memindah file sekadar mengecilkan ukuran.
4. **Alur sederhana.** Gunakan guard clause/early return bila memperjelas; kurangi nesting tanpa mengaburkan aturan bisnis. Namai kondisi kompleks bila membantu. Jangan menggabungkan ekspresi demi menghemat baris. Pertahankan urutan operasi, validasi, error handling, dan efek samping.
5. **Abstraksi tepat.** Satukan hanya perilaku dengan kontrak, validasi, efek samping, dan kebutuhan perubahan yang sejalan. Pilih abstraksi terkecil yang bermanfaat; jangan membuat helper, generic, hook, service, atau layer hanya untuk menghindari beberapa baris.
6. **Literal sekali pakai.** Nilai statis (label/teks kosong) yang dipakai tepat satu kali dalam satu unit kode ditulis langsung di tempat pakai, bukan konstanta pembungkus. Konstanta bernama tetap tepat bila dipakai minimal dua kali, dihitung, bergantung runtime, perlu konsistensi, atau memiliki makna domain yang tidak jelas dari konteks. Jangan mengubah pola lama di luar cakupan tanpa kebutuhan.
7. **Komentar bernilai.** Jelaskan alasan, batasan, workaround, atau perilaku eksternal yang tidak tampak. Hindari komentar yang mengulang kode; perbarui komentar usang setelah memeriksa faktanya.
8. **Jaga keselamatan.** Jangan mengorbankan type/null safety, validasi, error handling, cleanup, lifecycle, kontrak API, format penyimpanan, atau urutan efek samping. Jangan menambah any, cast paksa, suppression, ignore, atau fallback palsu. Jangan menambah cache/memoization tanpa kebutuhan.
9. **Export TypeScript/JavaScript.** File non-screen/non-route memakai named export berupa deklarasi fungsi; hasil pembungkus seperti memo(...) diekspor sebagai named const. Hanya screen/route boleh export default (mis. file src/app pada Expo Router). Ikuti kontrak khusus modul/config; jangan ubah file lama di luar cakupan demi aturan ini.

## Alur kerja

1. Tentukan file, fitur, kontrak, dan batas permintaan.
2. Baca aturan, struktur, pemanggil, dependensi, tes, dan implementasi sejenis.
3. Pahami perilaku awal: input/output, efek samping, kondisi batas, error, dan lifecycle.
4. Identifikasi masalah konkret; jangan merapikan hanya karena berbeda dari selera.
5. Pilih perubahan terkecil yang meningkatkan kejelasan.
6. Terapkan bertahap dan jaga diff terfokus; pisahkan refactor kosmetik dari perubahan fitur/bug.
7. Periksa pemanggil, kontrak, import, dan dampak lintas alur.
8. Jalankan formatter, linter, typecheck, dan tes relevan sesuai aturan proyek. Jangan build lokal jika dilarang.
9. Laporkan perubahan, alasan, pemeriksaan aktual, dan hal yang belum diverifikasi.

## Pemicu

Gunakan untuk permintaan merapikan/menyederhanakan kode, refactor tanpa perubahan perilaku, review terkait penamaan/kompleksitas/tanggung jawab/duplikasi, atau saat implementasi sulit dipelihara.

## Jangan dilakukan

Jangan refactor massal tanpa alasan; mengubah perilaku/kontrak saat tugas hanya merapikan; mengejar jumlah baris/file; membuat abstraksi tanpa manfaat; menggabungkan logika yang hanya tampak mirip; memaksakan gaya lintas teknologi; menghapus komentar, log, validasi, atau kode tanpa bukti; mengubah konfigurasi/dependensi demi kosmetik; atau mengklaim kode lebih aman/cepat/bebas bug hanya karena dirapikan.

## Aturan wajib

- Gunakan Bahasa Indonesia.
- Setiap perubahan punya alasan konkret dan tetap dalam cakupan.
- Pertahankan perilaku, kontrak, type/null safety, error handling, log, dan lifecycle.
- Patuhi aturan repository dan skill khusus yang relevan.
- Jangan mengklaim verifikasi yang tidak dijalankan.
