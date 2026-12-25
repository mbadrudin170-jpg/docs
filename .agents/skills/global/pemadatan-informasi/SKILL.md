---
name: pemadatan-informasi
description: >-
  Gunakan skill ini saat memadatkan, meringkas, atau mengefisienkan dokumentasi, instruksi agent, prompt, skill, command, laporan, catatan, dan teks teknis. Skill ini memandu pengurangan pengulangan dan kata tanpa menghilangkan maksud, fakta, syarat, batasan, pengecualian, urutan proses, contoh penting, atau referensi yang masih diperlukan. Muat juga ketika pengguna meminta teks dibuat lebih singkat, lebih hemat token, lebih mudah dipindai, atau lebih efisien. Skill ini mencakup evaluasi kepadatan, penataan ulang, dan pemeriksaan kesetiaan hasil terhadap sumber; bukan panduan untuk mengubah keputusan atau menulis ulang substansi tanpa dasar.
metadata:
  scope: global
  category: documentation
---

# Pemadatan Informasi

## Tujuan

Memadatkan teks agar lebih ringkas, jelas, mudah dipindai, dan efisien tanpa menghilangkan informasi yang diperlukan untuk memahami atau menjalankan maksud aslinya.

## Langkah

1. **Pahami fungsi dan konteks sumber.** Baca bagian yang akan dipadatkan beserta konteks yang memengaruhi maknanya. Tentukan siapa pembaca atau agent yang akan menggunakan teks, tujuan teks, dan tindakan yang harus tetap dapat dilakukan setelah pemadatan.
2. **Petakan informasi penting.** Identifikasi maksud utama, fakta, istilah, definisi, prasyarat, batasan, larangan, pengecualian, urutan, kondisi, contoh yang diperlukan, path, perintah, tautan, dan kriteria verifikasi. Pertahankan hubungan sebab-akibat dan hubungan antarbagian.
3. **Temukan bagian yang dapat dipadatkan.** Hapus pengulangan, pembukaan yang tidak fungsional, frasa bertele-tele, kata pengisi, dan penjelasan yang sudah disampaikan dengan jelas di tempat lain. Gabungkan kalimat atau butir yang benar-benar memiliki maksud sama.
4. **Susun ulang bila membantu.** Kelompokkan informasi yang saling berkaitan, gunakan istilah konsisten, dan ubah paragraf panjang menjadi struktur yang lebih mudah dipindai bila sesuai. Jangan mengubah urutan langkah yang memiliki ketergantungan.
5. **Pertahankan tingkat ketegasan.** Jangan melemahkan atau memperkuat kata seperti wajib, harus, hanya, dilarang, boleh, dan dapat. Pertahankan subjek, cakupan, pemicu, kondisi, pengecualian, serta konsekuensi dari setiap aturan.
6. **Periksa ambiguitas.** Pastikan hasil tidak membuat instruksi memiliki lebih dari satu tafsir, menghapus rujukan yang diperlukan, atau menggabungkan aturan yang sebenarnya berlaku pada kondisi berbeda.
7. **Bandingkan dengan sumber.** Lakukan pemeriksaan isi per bagian: setiap informasi penting pada sumber harus tetap ada secara eksplisit atau terwakili tanpa mengubah maknanya. Periksa juga apakah hasil menambahkan klaim, kewajiban, asumsi, atau keputusan baru.
8. **Laporkan hasil.** Jelaskan secara singkat bagian yang dipadatkan, informasi yang sengaja dipertahankan, dan hal yang tidak dapat dipadatkan dengan aman. Jika target panjang tidak diberikan, utamakan versi paling ringkas yang tetap lengkap dan dapat digunakan.

## Pemicu penggunaan

- Pengguna meminta memadatkan, meringkas, mengefisienkan, atau mengurangi panjang teks.
- Pengguna ingin menghemat token pada prompt, skill, command, atau instruksi agent.
- Dokumentasi atau laporan terlalu berulang, panjang, atau sulit dipindai.
- Perlu membandingkan versi ringkas dengan sumber untuk memastikan tidak ada informasi penting yang hilang.

## Yang tidak dilakukan

- Jangan mengubah substansi, maksud, keputusan, fakta, atau kebijakan hanya agar teks lebih pendek.
- Jangan menghapus syarat, pengecualian, batasan, larangan, peringatan, langkah verifikasi, atau konteks yang menentukan perilaku.
- Jangan menghapus contoh, tabel, path, nama API, perintah, tautan, maupun referensi jika masih dibutuhkan untuk penerapan atau penelusuran.
- Jangan mengganti istilah teknis dengan istilah umum yang mengurangi ketepatan.
- Jangan mengarang target panjang atau mengklaim penghematan token yang tidak diukur.
- Jangan memadatkan bagian yang maknanya belum dipahami; minta klarifikasi jika ketidakjelasan dapat mengubah hasil.
- Jangan mengubah file atau melakukan tindakan di luar izin dan ruang lingkup yang berlaku.

## Aturan wajib

1. Utamakan kelengkapan makna dan kegunaan, bukan jumlah kata paling sedikit.
2. Pertahankan seluruh informasi yang memengaruhi keputusan, perilaku, keamanan, kompatibilitas, dan pelaksanaan instruksi.
3. Jangan menggabungkan ketentuan yang memiliki pemicu, cakupan, atau konsekuensi berbeda.
4. Pertahankan format yang membawa makna, termasuk hierarki heading, daftar berurutan, tabel perbandingan, blok kode, dan kutipan.
5. Jangan mengubah contoh konkret menjadi aturan umum, atau sebaliknya, tanpa dasar dari sumber.
6. Jika dua bagian tampak berulang tetapi memiliki fungsi atau konteks berbeda, pertahankan pembedanya.
7. Validasi hasil dengan membandingkan sumber dan versi ringkas; jangan hanya mengandalkan kelancaran bacaan.
8. Jika pengguna menentukan batas karakter, kata, atau token, penuhi sejauh mungkin tanpa mengorbankan informasi kritis. Jika tidak mungkin, jelaskan bagian yang tidak dapat dipangkas dengan aman.
9. Gunakan Bahasa Indonesia untuk penjelasan, tetapi pertahankan istilah, identifier, sintaks, dan kutipan sumber sesuai bentuk aslinya.
10. Untuk konsistensi instruksi, cek juga duplikasi dengan file lain dalam cakupan yang diizinkan (misalnya `docs/AGENTS.md`, `.agents/rules/`, `.agents/skills/`, dan `.kilo2/commands/`): identifikasi aturan, definisi, atau perintah yang berulang lintas file; pertahankan satu sumber kanonik dan sinkronkan referensi. Manfaatnya: menjaga konsistensi, mencegah instruksi bertentangan, menghemat token konteks, memudahkan pemeliharaan, dan memastikan perubahan tidak tertinggal di salinan lain. Jangan memperluas cek ke file di luar cakupan yang diizinkan.
