---
name: pengelolaan-boilerplate
description: Gunakan saat perlu membuat, meninjau, atau mengurangi boilerplate (kode kerangka/template berulang) pada proyek Flutter, Expo, maupun repo lain, termasuk memilih antara snippet, template file, helper bersama, komponen bersama, generator resmi, dan perubahan persisten pada file hasil generate.
---

# Pengelolaan Boilerplate

## Tujuan

Menstandarkan cara mengenali, membuat, memakai, dan mengurangi boilerplate agar kerangka kode konsisten dan mudah dirawat, tanpa menambah abstraksi berlebih, duplikasi template, atau menyembunyikan perilaku penting. Skill ini bersifat global dan berlaku untuk semua tipe repo.

## Pengertian

Boilerplate adalah kode atau template berulang yang diperlukan sebagai kerangka, misalnya deklarasi yang diwajibkan framework, struktur file yang selalu sama, penghubung ke API/protocol, atau hasil generate. Bedakan tiga kategori berikut sebelum mengubah kode:

| Kategori | Ciri | Tindakan |
| --- | --- | --- |
| Boilerplate perlu | Diwajibkan kontrak framework/API/protocol, dihasilkan generator resmi, atau struktur yang memang sama untuk setiap unit baru | Pertahankan; kelola lewat generator/template resmi bila tersedia |
| Boilerplate buatan berlebih | Salin-tempel manual yang perilakunya sama persis dan dapat diganti helper/komponen/template bersama tanpa mengubah perilaku | Kurangi menjadi satu sumber bersama |
| Bukan boilerplate | Logika yang kebetulan mirip, tetapi perilaku, validasi, atau kasusnya berbeda per tempat | Jangan dipaksa disatukan; tulis langsung per kasus |

## Klasifikasi dan bentuk pengelola

| Kelas kebutuhan | Bentuk pengelola yang tepat |
| --- | --- |
| Kerangka proyek baru | Generator resmi framework (mis. `create-expo-app`, `flutter create`), bukan menyalin manual folder proyek lain |
| Kerangka file/fitur yang strukturnya selalu sama | Template file sebagai satu sumber di repo, mengikuti pola file sejenis yang sudah ada |
| Potongan pendek yang sering diketik ulang di editor | Snippet editor; ikuti skill `pembuatan-snippet` |
| Logika yang perilakunya sama persis dan dipakai berulang | Helper/fungsi bersama di modul yang tepat |
| Tampilan/UI yang berulang | Komponen bersama |
| File hasil generate (mis. hasil prebuild/generated) | Ubah sumber persistennya (config, plugin, generator, atau template), jangan andalkan edit manual pada file hasil generate |
| Deklarasi wajib framework/API | Tulis langsung atau lewat snippet; boilerplate jenis ini memang perlu dipertahankan |

## Memilih bentuk

Jawab pertanyaan berikut secara berurutan dan pilih jawaban pertama yang cocok:

1. Apakah bentuk akhirnya dihasilkan generator resmi? Pakai generator tersebut; jangan menulis kerangkanya secara manual.
2. Apakah kebutuhannya hanya potongan pendek saat mengetik di editor? Pakai snippet.
3. Apakah strukturnya selalu sama tetapi isinya berbeda per file? Pakai template file.
4. Apakah perilaku/logikanya sama persis di banyak tempat? Pakai helper atau komponen bersama.
5. Apakah perubahan harus tetap berlaku setelah generate ulang? Ubah sumber persistennya, bukan hanya file hasil generate.
6. Apakah pola ini hanya muncul sekali atau masih sering berubah? Tulis langsung; jangan membuat template atau abstraksi.

## Pola

Contoh penerapan keputusan:

- Layar/file baru dengan struktur yang selalu sama → template file repo, bukan menyalin file lama lalu mengubahnya secara manual setiap kali.
- Penyusunan kunci/nama baku yang sama di banyak tempat → satu helper bersama untuk bagian yang perilakunya sama persis:

```ts
function buatKunciPenyimpanan(nama: string): string {
  return `penyimpanan:${nama}`;
}
```

- Deklarasi method yang diwajibkan framework di setiap class → boilerplate perlu; cukup snippet atau tulis langsung, jangan dibuatkan abstraksi tambahan.
- Perubahan pada folder hasil prebuild → simpan perubahan persistennya di plugin config/generator, agar tidak hilang saat generate ulang.
- Dua blok kode yang mirip tetapi validasi dan penanganan errornya berbeda → bukan boilerplate; biarkan terpisah per kasus.

## Langkah

1. Telusuri pola yang sudah ada terlebih dahulu: cari template, snippet, helper, komponen bersama, dan file sejenis (mis. dengan `rg`) agar tidak membuat mekanisme kedua untuk hal yang sama. Jangan berasumsi tanpa memeriksa data terbaru.
2. Klasifikasikan kebutuhan sebagai boilerplate perlu, boilerplate buatan berlebih, atau bukan boilerplate.
3. Pilih bentuk terkecil yang tepat dari bagian Memilih bentuk; utamakan generator resmi dan mekanisme yang sudah dipakai repo sebagai satu sumber kebenaran.
4. Bila membuat template/helper/komponen bersama baru, tempatkan di lokasi konvensional repo, beri nama identifier baru dalam bahasa Indonesia yang alami sesuai aturan penamaan proyek, dan jangan menyertakan secret/token/kredensial nyata (pakai placeholder aman).
5. Terapkan dulu pada satu contoh kecil, lalu verifikasi perilakunya dan jalankan pemeriksaan statis yang relevan untuk repo (mis. ESLint/TypeScript untuk Expo atau analyzer untuk Flutter).
6. Setelah contoh terverifikasi, terapkan ke pemakaian lain yang benar-benar identik perilakunya. Jangan menyeret kasus yang perilakunya berbeda ke template yang sama.
7. Periksa sisa salin-tempel lama yang setara dengan pencarian ulang, dan perbarui rujukan bila repo memiliki indeks skill, dokumentasi konvensi, atau file memori yang mencatat keputusan tersebut.

## Pemicu penggunaan

- Pengguna meminta membuat boilerplate atau template kerangka file, fitur, layar, modul, atau proyek.
- Pengguna mengeluhkan kode berulang dan ingin mengurangi boilerplate/duplikasi.
- Perlu meninjau apakah pola berulang sebaiknya menjadi snippet, template file, helper bersama, komponen bersama, atau dibiarkan ditulis langsung.
- Perlu menangani perubahan yang harus persisten pada file hasil generate.

## Yang tidak dilakukan

- Jangan menyalin manual kerangka proyek dari repo lain bila generator resmi framework tersedia.
- Jangan membuat template, helper, atau abstraksi untuk pola yang baru muncul sekali atau masih sering berubah.
- Jangan menyatukan logika yang kebetulan mirip tetapi perilaku atau validasinya berbeda.
- Jangan menjadikan file hasil generate sebagai satu-satunya tempat boilerplate persisten yang diedit manual.
- Jangan menumpuk dua mekanisme untuk hal yang sama (mis. snippet, template file, dan helper sekaligus untuk satu potongan yang sama) tanpa alasan yang jelas.
- Jangan menyalin secret, token, atau kredensial nyata ke dalam template; gunakan placeholder.
- Jangan menyembunyikan validasi, penanganan error, atau pemeriksaan tipe demi template yang lebih singkat. Jangan memakai `any`, cast paksa, atau suppression linter untuk menyederhanakan template.
- Jangan mengklaim boilerplate sudah konsisten atau aman tanpa menjalankan pemeriksaan yang relevan pada repo.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill.
2. Telusuri pola, template, dan mekanisme yang sudah ada di repo terlebih dahulu sebelum membuat boilerplate baru.
3. Bedakan boilerplate perlu, boilerplate buatan berlebih, dan bukan boilerplate sebelum mengubah kode.
4. Utamakan generator resmi dan mekanisme yang sudah ada di repo; satu pola hanya mempunyai satu sumber kebenaran.
5. Pilih bentuk terkecil yang tepat: snippet untuk potongan editor pendek, template file untuk kerangka file, helper/komponen bersama untuk perilaku sama persis, dan tulis langsung bila hanya muncul sekali.
6. Perubahan persisten pada file hasil generate disimpan di sumbernya (config, plugin, generator, atau template), bukan hanya pada file hasil generate.
7. Template/helper baru memakai identifier bahasa Indonesia yang alami dan jelas, mempertahankan nama resmi API/framework, serta tidak memuat secret nyata.
8. Terapkan pada satu contoh, verifikasi perilaku dan pemeriksaan statis repo, baru sebarkan ke kasus yang benar-benar identik.
9. Jangan mengorbankan validasi, keamanan tipe, dan integritas linter demi menyingkat template.
10. Bila repo memiliki `skill_index`, dokumentasi konvensi, atau file memori, perbarui rujukannya secara sinkron dengan boilerplate/template yang dibuat.
