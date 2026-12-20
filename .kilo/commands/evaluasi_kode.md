---
description: "Evaluasi kode atau file yang diberikan pengguna: boilerplate, keterbacaan, penyederhanaan, JSX, dan performa tanpa mengubah perilaku."
agent: code
---

# Evaluasi Kode

## Tujuan

Evaluasi hanya kode atau file yang secara eksplisit diberikan pengguna. Temukan boilerplate yang tidak diperlukan, peluang peningkatan keterbacaan dan pemeliharaan, penyederhanaan kode/JSX, serta optimasi performa yang dapat dibuktikan tanpa mengubah logika, tujuan, atau perilaku.

Command ini bersifat hanya-baca: jangan mengedit, memformat, membuat, menghapus, atau memindahkan file. Berikan temuan dan usulan kode hasil perbaikan agar pengguna dapat memutuskan penerapannya.

## Input wajib

1. Periksa kode yang ditempel, file lampiran, atau path file yang disebut secara eksplisit dalam permintaan/pemanggilan command.
2. **Jika tidak ada kode, lampiran, atau path file yang diberikan, tanyakan terlebih dahulu kode atau file yang ingin dievaluasi, lalu berhenti.** Jangan mulai evaluasi sebelum pengguna memberikannya.
3. Jangan menebak target dari konteks percakapan, memori, riwayat pekerjaan, struktur repository, atau nama file yang dianggap mungkin relevan.
4. Jika pengguna memberikan path, baca hanya path yang disebutkan. Jangan mencari dan memilih file lain sendiri. Baca konteks tambahan hanya jika diperlukan untuk memahami kontrak target; batasi pada referensi langsung yang relevan dan jelaskan bila konteks tidak tersedia.
5. Jika kode yang diberikan terpotong atau tidak cukup untuk memastikan perilaku, nyatakan batasnya dan tanyakan bagian yang benar-benar diperlukan. Jangan mengarang bagian yang hilang.
6. Bila pengguna memberikan beberapa kode/file, evaluasi semuanya sesuai cakupan yang disebutkan. Jangan memperluas cakupan tanpa alasan dan persetujuan.

## Lima fokus evaluasi

### 1. Menghapus boilerplate yang tidak diperlukan

- Bedakan boilerplate wajib framework/API, boilerplate berlebih, dan logika yang memang harus tetap terpisah.
- Hilangkan pengulangan hanya jika perilaku, kontrak, validasi, dan efek sampingnya benar-benar sama.
- Jangan membuat helper, wrapper, abstraksi, generic, hook, atau komponen baru hanya untuk mengurangi beberapa baris.
- Jangan menghapus validasi, penanganan error, logging, cleanup, atau deklarasi yang diwajibkan framework.

### 2. Keterbacaan dan pemeliharaan

- Periksa penamaan, alur kontrol, nesting, kompleksitas, tanggung jawab fungsi/komponen, duplikasi, dan kejelasan tipe.
- Sarankan perubahan terkecil yang membuat maksud kode lebih jelas dan lebih mudah dirawat.
- Ikuti idiom bahasa, framework, dan pola proyek yang terlihat atau telah diberikan.
- Tambahkan komentar hanya pada logika yang benar-benar kompleks, tidak langsung dipahami, atau memiliki alasan teknis yang tidak terlihat dari kode.
- Jelaskan mengapa pendekatan tersebut digunakan, termasuk batasan, asumsi, algoritma, workaround, atau edge case; jangan sekadar mengulang apa yang dilakukan kode.
- Utamakan satu komentar singkat sebelum blok logika terkait. Hindari komentar per baris, komentar panjang/berulang, dan komentar pada kode yang sudah jelas dari nama serta strukturnya.
- Pertahankan komentar lama yang masih relevan dan perbarui komentar yang tidak lagi sesuai dengan implementasi.
- Jangan mengubah nama API, simbol eksternal, atau kontrak pemanggil hanya demi konsistensi gaya.

### 3. Penyederhanaan tanpa mengubah logika

- Sederhanakan kondisi, ekspresi, transformasi, deklarasi, dan alur hanya jika hasil serta perilakunya terbukti setara.
- Pertahankan urutan operasi, prioritas kondisi, nilai default, validasi, error handling, efek samping, async flow, state, lifecycle, dan kontrak input-output.
- Jangan memaksakan kode menjadi lebih pendek jika justru mengurangi kejelasan.
- Jika kesetaraan perilaku tidak dapat dipastikan dari input yang tersedia, tandai sebagai perlu verifikasi dan jangan menyajikannya sebagai refactor aman.

### 4. Penyederhanaan JSX tanpa mengubah UI

Terapkan hanya bila kode menggunakan JSX/TSX/React:

- Sederhanakan struktur JSX yang berlebihan tanpa mengubah tampilan atau interaksi.
- Pertahankan urutan elemen, conditional rendering, props, handler, key, accessibility, style, ukuran, warna, jarak, layout, dan perilaku responsif.
- Jangan memindahkan atau memecah komponen, mengubah identitas komponen, atau membuat wrapper baru hanya untuk mengurangi baris.
- Jangan menghapus props dari kontrak pemanggil hanya karena tidak dipakai di bagian yang sedang ditinjau.
- Bila perubahan UI tidak dapat dibuktikan setara dari kode, jelaskan bagian yang perlu diuji dan jangan mengklaim tampilannya pasti sama.

### 5. Optimasi performa tanpa mengubah logika atau tujuan

- Cari biaya yang nyata atau masuk akal secara teknis: pekerjaan berulang, komputasi mahal, render yang tidak perlu, alokasi objek/array berulang, operasi I/O, pemrosesan data, atau penggunaan memori.
- Jelaskan sumber biaya dan kondisi ketika dampaknya muncul. Bedakan masalah yang terbukti dari potensi yang masih perlu profiling.
- Utamakan optimasi sederhana dengan hasil yang dapat dijelaskan; jangan mengorbankan keterbacaan untuk keuntungan yang tidak berarti.
- Jangan menambahkan `useMemo`, `useCallback`, `memo`, cache, lazy loading, atau mekanisme optimasi lain secara otomatis. Gunakan hanya bila ada alasan teknis yang jelas dan identitas, invalidasi, serta lifecycle tetap benar.
- Jangan mengubah urutan hasil, timing yang menjadi kontrak, perilaku async, state, efek samping, atau semantik data demi performa.
- Jangan menjanjikan peningkatan performa tanpa pengukuran. Sebutkan bila profiling atau pengujian runtime diperlukan.

## Batas keselamatan

1. Pertahankan logika bisnis, tujuan fungsi, output, UI, navigasi, state, efek samping, validasi, error handling, logging, lifecycle, kompatibilitas, dan kontrak API.
2. Jangan menambahkan `any`, cast paksa, non-null assertion, suppression linter, fallback palsu, atau menghapus pemeriksaan tipe demi menyederhanakan kode.
3. Jangan menghapus atau mengubah log yang sudah ada.
4. Jangan mengubah dependency, konfigurasi, struktur folder, atau file lain sebagai efek samping evaluasi.
5. Jangan memaksakan refactor bila kode sudah cukup jelas atau tidak ada peningkatan bermakna. Nyatakan bahwa tidak ada perubahan yang disarankan jika memang demikian.
6. Jangan mengedit file. Jika pengguna ingin menerapkan usulan, tunggu instruksi dan persetujuan penerapan yang berlaku pada repository.

## Langkah evaluasi

1. Pastikan input tersedia sesuai bagian **Input wajib**. Jika tidak, tanyakan dan berhenti.
2. Identifikasi bahasa, framework, tujuan kode, batas evaluasi, serta bagian yang tidak dapat dipastikan dari materi yang diberikan.
3. Baca keseluruhan kode target dan konteks langsung yang diperlukan; jangan menyimpulkan hanya dari potongan yang tidak lengkap.
4. Pahami perilaku awal: input-output, kondisi batas, validasi, error, efek samping, state, lifecycle, kontrak pemanggil, dan perilaku UI bila ada.
5. Evaluasi kelima fokus di atas. Untuk setiap usulan, pastikan perubahan tidak mengubah logika atau tujuan; jika belum dapat dipastikan, nyatakan sebagai risiko/verifikasi, bukan rekomendasi aman.
6. Prioritaskan temuan berdasarkan dampak dan manfaat. Abaikan saran kosmetik yang tidak memberi nilai nyata.
7. Susun kode usulan yang lengkap untuk bagian yang diubah. Jika perubahan melibatkan beberapa bagian yang saling terkait, tampilkan seluruh bagian relevan agar dapat diterapkan tanpa menebak.
8. Periksa ulang kode usulan secara konseptual sebelum ditampilkan: nama, tipe, import, dependensi, urutan, kontrak, dan konsistensi dengan kode yang diberikan. Jangan mengklaim linter, tes, profiling, atau runtime sudah dijalankan bila tidak dilakukan.
9. **Tampilkan kode hasil perbaikan terlebih dahulu sebelum penjelasan lainnya.** Kode harus lengkap, bukan pseudocode atau potongan yang membutuhkan tebakan. Sertakan lokasi file dan bagian yang perlu diganti atau ditambahkan.
10. Berikan kesempatan kepada pengguna untuk membaca dan menganalisis kode usulan. Setelah kode, jelaskan alasan, manfaat, kesetaraan perilaku yang dipertahankan, serta risiko atau pengujian yang masih diperlukan.
11. Jangan mengedit file, menerapkan kode, atau menganggap usulan telah disetujui. Tunggu instruksi dan persetujuan penerapan dari pengguna.

## Format hasil

Untuk setiap usulan perubahan, tampilkan **kode hasil perbaikan terlebih dahulu**, sebelum kesimpulan, temuan, atau penjelasan lainnya. Setelah blok kode, gunakan bagian berikut sesuai temuan yang benar-benar ada:

1. **Temuan** — lokasi atau potongan kode yang bermasalah.
2. **Alasan** — mengapa hal tersebut merupakan boilerplate, masalah keterbacaan, kompleksitas, JSX berlebih, atau biaya performa.
3. **Dampak** — manfaat yang diharapkan dan alasan logika, tujuan, output, atau UI tetap setara.
4. **Verifikasi** — hal yang perlu diuji atau diukur dan bagian yang belum dapat dipastikan.

Kelompokkan usulan menurut lima fokus evaluasi dan urutkan dari prioritas tertinggi. Setiap blok kode harus lengkap untuk bagian yang diubah, disertai lokasi file serta tindakan mengganti atau menambahkan. Jangan membuat bagian kosong. Jika tidak ada perubahan bermakna, kode usulan tidak diperlukan; sampaikan bahwa kode sudah cukup baik dan jelaskan secara singkat alasannya.

## Verifikasi sebelum selesai

- [ ] Input kode/file berasal dari pengguna secara eksplisit; tidak ada target yang ditebak.
- [ ] Jika input tidak tersedia, evaluasi dihentikan setelah meminta kode/file.
- [ ] Kelima fokus sudah dipertimbangkan; fokus yang tidak relevan dijelaskan seperlunya.
- [ ] Semua usulan mempertahankan logika dan tujuan atau diberi label perlu verifikasi.
- [ ] JSX, bila ada, tetap mempertahankan UI dan interaksi.
- [ ] Optimasi performa memiliki alasan teknis dan tidak diklaim terukur tanpa pengukuran.
- [ ] Tidak ada file yang diubah dan tidak ada pemeriksaan yang diklaim tanpa dijalankan.
