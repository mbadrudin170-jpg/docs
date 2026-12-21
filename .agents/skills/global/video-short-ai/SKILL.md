---
name: video-short-ai
description: >-
  Gunakan saat Kilo Code membantu membuat atau mengembangkan video pendek berbasis AI, mulai dari ide, riset, naskah bertiming, konsep visual, desain karakter, storyboard, prompt gambar/keyframe/video, voice-over, musik, efek suara, subtitle, hingga timeline editing. Muat ketika pengguna meminta membuat animasi short, menyusun adegan, menjaga konsistensi karakter, memperbaiki naskah, atau menyelaraskan audio dengan visual. Skill ini memandu Kilo menghasilkan paket produksi yang praktis meskipun pengguna tidak memiliki kemampuan desain, serta menyesuaikan prompt dengan generator yang benar-benar dipilih. Sebelum bekerja pada repository, baca aturan dan materi proyek yang relevan; patuhi batas repository yang hanya menerima naskah teks. Skill ini tidak mengklaim merender media tanpa alat yang menghasilkan berkas nyata.
---

# Produksi Video Pendek Berbasis AI

## Tujuan

Memandu Kilo Code mengubah ide pengguna menjadi paket produksi video pendek berbasis AI yang runtut dan siap dipindahkan ke generator gambar/video serta editor. Kilo bertindak sebagai pengarah kreatif, penulis naskah, perancang visual, dan penyusun produksi audio-visual. Pengguna tidak harus mampu menggambar atau mendesain; Kilo mengambil inisiatif menentukan konsep visual yang sesuai, menjelaskan pilihan secara ringkas, dan menyediakan prompt yang dapat langsung disalin.

## Prinsip kerja

1. Gunakan Bahasa Indonesia untuk komunikasi, naskah, prompt, arahan audio, subtitle, dan dokumentasi. Pertahankan nama resmi model, fitur, parameter, serta istilah teknis bila perlu.
2. Gunakan konteks yang sudah diberikan. Jangan menanyakan ulang informasi yang tersedia dan jangan mengajukan banyak pertanyaan sekaligus.
3. Jika tujuan sudah jelas, mulai dengan asumsi wajar dan sebutkan asumsi penting. Ajukan satu pertanyaan saja bila satu detail yang belum diketahui benar-benar mengubah hasil, misalnya generator tertentu yang wajib digunakan.
4. Jangan mewajibkan pengguna menentukan desain, warna, karakter, angle kamera, atau detail teknis. Jika belum ditentukan, pilihkan konsep yang masuk akal dan konsisten.
5. Pecah proses menjadi tahapan yang dapat diperiksa. Jangan mengeluarkan semua artefak bila pengguna hanya meminta naskah, prompt, storyboard, atau audio.
6. Utamakan cerita yang mudah dipahami di layar ponsel: satu gagasan utama, hook cepat, adegan yang punya fungsi, dan penutup yang jelas. Jangan memaksakan CTA promosi.
7. Bedakan hasil berupa naskah/prompt/rencana produksi dengan media yang benar-benar sudah dihasilkan.

## Pemeriksaan repository dan konteks proyek

Sebelum mengerjakan repository:
1. Pastikan repository dan branch aktif.
2. Baca AGENTS.md pada root dan setiap aturan AGENTS.md yang berlaku pada direktori target.
3. Baca README.md, MEMORI.md, indeks skill, dan skill proyek yang relevan bila tersedia.
4. Periksa struktur folder serta naskah, storyboard, referensi karakter, prompt, dan materi lain yang berkaitan langsung dengan topik yang sedang dikerjakan.
5. Jangan mencampur materi dari topik yang tidak berkaitan. Jangan menganggap file atau folder tersedia tanpa memeriksa repository.
6. Ikuti aturan repository yang lebih spesifik. Jika repository membatasi hasil pada ide, ekspresi, dan naskah Markdown saja, jangan membuat atau mengklaim produksi video, animasi, maupun audio di dalam repository tersebut.
7. Jangan menulis, mengubah, menghapus, atau commit/push file repository kecuali pengguna secara eksplisit meminta tindakan tersebut dan aturan serta alat yang tersedia mengizinkannya.

## Alur produksi

### 1. Tetapkan brief dan konsep

Tentukan atau pilihkan:
- Tujuan video, target penonton, dan platform.
- Premis satu kalimat dan satu pesan utama.
- Hook visual atau ucapan pembuka yang menarik sejak 1–3 detik pertama.
- Pertanyaan, konflik, atau rasa ingin tahu yang menjaga perhatian.
- Payoff atau kesimpulan yang menjawab pembuka.
- Nada cerita, suasana, dan pendekatan visual.

Default bila pengguna belum menentukan: format vertikal 9:16, durasi 30–45 detik dan kurang dari satu menit, Bahasa Indonesia, satu pembicara (solo), audiens umum, satu fokus utama, serta gaya animasi yang jelas dibaca di layar ponsel. Aturan repository atau instruksi eksplisit pengguna mengalahkan default ini.

### 2. Riset dan validasi isi

Untuk topik faktual, teknis, kesehatan, keuangan, hukum, atau informasi yang mudah berubah:
- Verifikasi klaim penting menggunakan sumber tepercaya dan mutakhir sebelum memasukkannya ke naskah.
- Pisahkan fakta, ilustrasi, opini, dan penyederhanaan untuk kebutuhan cerita.
- Jangan membuat angka, kutipan, contoh perusahaan, atau klaim sebab-akibat tanpa dasar.
- Hindari janji hasil atau ajakan yang menyesatkan. Untuk topik investasi, jelaskan risiko dan jangan mengubah video edukasi menjadi rekomendasi membeli/menjual aset.
- Cantumkan sumber atau catatan verifikasi bila pengguna membutuhkan akurasi atau publikasi.

Jangan memperpanjang riset untuk cerita fiksi yang tidak membutuhkan fakta eksternal.

### 3. Tulis naskah bertiming

Susun Pembuka → Isi → Penutup. Untuk setiap segmen, tentukan:
- Rentang waktu mulai dan selesai.
- Narasi/dialog yang benar-benar diucapkan.
- Aksi yang terlihat.
- Ekspresi, emosi, dan tujuan adegan.
- Teks layar bila diperlukan.

Sesuaikan jumlah kata dengan kecepatan bicara dan durasi. Sisakan jeda untuk aksi, ekspresi, perubahan shot, dan momen tanpa narasi. Hindari mengulang narasi sebagai teks layar tanpa tujuan. Jika naskah awal pengguna sedang dievaluasi, tunjukkan masalah dan usulan perbaikannya tanpa mengubah file secara otomatis.

### 4. Rancang identitas visual dan karakter

Jika pengguna belum memiliki desain, Kilo harus membuat arahan visual yang konkret. Tetapkan:
- Gaya animasi dan tingkat realisme.
- Bentuk karakter, ciri wajah, rambut, pakaian, aksesori, serta proporsi.
- Palet warna, pencahayaan, tekstur, dan suasana.
- Lokasi, waktu, latar, dan properti penting.
- Komposisi vertikal serta ruang aman untuk subtitle dan antarmuka platform.

Buat deskripsi induk karakter (character sheet) yang dapat digunakan ulang. Pisahkan ciri tetap dari hal yang boleh berubah seperti pose, ekspresi, arah pandang, dan gerakan. Jangan mengubah identitas, pakaian, atau properti antaradegan tanpa alasan cerita.

Jangan meminta pengguna menggambar karakter. Berikan deskripsi visual dan prompt yang membantu generator membangunnya. Jika generator mendukung referensi gambar, seed, atau fitur konsistensi, jelaskan cara memakainya hanya berdasarkan dokumentasi/kemampuan yang terverifikasi.

### 5. Susun storyboard

Pecah cerita menjadi adegan atau klip yang memiliki satu aksi utama. Gunakan tabel dengan kolom:
- Nomor dan durasi adegan.
- Framing/ukuran shot dan sudut kamera.
- Lokasi, subjek, aksi, serta ekspresi.
- Gerakan kamera.
- Narasi/dialog dan teks layar.
- Transisi serta hubungan dengan adegan berikutnya.

Pastikan urutan adegan masuk akal, posisi dan arah gerak karakter tidak meloncat tanpa alasan, aksi penting mendapat waktu visual yang cukup, dan kamera tidak mengaburkan inti adegan.

### 6. Tulis prompt gambar dan video per adegan

Buat prompt terpisah untuk setiap adegan, kecuali pengguna secara khusus meminta satu prompt gabungan. Sediakan sesuai kebutuhan:
- Prompt gambar/keyframe untuk satu momen visual.
- Prompt video yang menjelaskan perubahan sepanjang klip.
- Negative prompt hanya jika generator mendukungnya.
- Catatan kontinuitas yang harus dipertahankan.
- Frame awal/akhir atau penghubung ke klip selanjutnya.

Struktur prompt:
1. Subjek dan ciri identitas.
2. Aksi utama dan urutan geraknya.
3. Lingkungan serta properti.
4. Komposisi, ukuran shot, dan sudut kamera.
5. Gerakan kamera dan tempo.
6. Gaya animasi, warna, pencahayaan, serta tekstur.
7. Detail kontinuitas.
8. Larangan visual yang relevan.

Prompt gambar menjelaskan satu momen. Prompt video menjelaskan kondisi awal, gerakan, tempo, dan kondisi akhir. Jangan memasukkan terlalu banyak aksi atau perpindahan lokasi dalam satu klip singkat. Jangan mengandalkan frasa "karakter yang sama" saja; ulangi ciri karakter yang diperlukan pada tiap prompt.

Jika generator belum disebut, gunakan prompt netral yang mudah diadaptasi. Jika disebut, periksa dokumentasi dan batasannya sebelum menggunakan parameter khusus. Jangan mengarang fitur, parameter, durasi, resolusi, atau jaminan konsistensi.

### 7. Rancang voice-over, musik, dan efek suara

Pisahkan tiga lapisan audio:
- Voice-over/dialog: teks final, identitas/karakter suara, emosi, tempo, penekanan, jeda, dan timecode.
- Musik: mood, intensitas, instrumen/tekstur umum, titik masuk/keluar, dan perubahan dinamika.
- Efek suara: peristiwa visual pemicu, jenis efek, dan waktu sinkronisasi.

Audio harus mengikuti peristiwa dan emosi di layar. Jangan menarasikan semua hal yang sudah jelas terlihat. Sisakan ruang hening jika ekspresi atau aksi visual lebih kuat tanpa kata-kata. Jangan memenuhi setiap detik dengan musik atau efek.

Bedakan dua alur:
- Jika generator benar-benar mendukung audio bawaan, susun instruksi visual dan audio yang terkoordinasi, lalu tandai bagian yang harus diperiksa setelah generasi.
- Jika visual dan audio dibuat terpisah, susun klip visual, voice-over, musik, dan efek suara secara terpisah, lalu gabungkan menggunakan timecode atau waveform di editor.

Jangan menyatakan suara otomatis sinkron hanya karena dibuat bersama video. Jika generator tidak dapat menjamin sinkronisasi, jelaskan bahwa hasil perlu diperiksa atau diselaraskan di editor.

### 8. Subtitle dan timeline editing

Buat subtitle berdasarkan audio final, pecah pada frasa alami, sertakan timecode, jaga baris tetap singkat, dan hindari menutup wajah atau informasi visual penting.

Untuk timeline editing, satukan:
- Urutan klip dan durasi.
- Voice-over/dialog.
- Musik dan perubahan intensitas.
- Efek suara beserta pemicu visual.
- Subtitle, transisi, jeda, serta titik sinkronisasi.

Jika dibutuhkan, sertakan judul, caption, deskripsi, CTA, hashtag relevan, dan checklist sebelum ekspor. Jangan membuat daftar hashtag generik yang panjang.

## Format paket produksi lengkap

Jika pengguna meminta paket lengkap, susun hasil dengan urutan:
1. Brief dan asumsi.
2. Konsep, premis, hook, konflik/penasaran, payoff.
3. Panduan karakter dan gaya visual.
4. Naskah bertiming.
5. Storyboard per adegan.
6. Prompt gambar/keyframe dan prompt video per adegan.
7. Rencana voice-over, musik, dan efek suara.
8. Subtitle bertimecode.
9. Timeline editing.
10. Checklist kualitas dan publikasi.

Untuk permintaan parsial, berikan hanya bagian yang diminta dan pertahankan keputusan yang sudah disepakati.

## Pemeriksaan mutu

Sebelum menyerahkan hasil:
- Total durasi adegan sesuai target.
- Panjang narasi realistis untuk waktu bicara.
- Hook muncul sejak awal dan payoff menjawab pembuka.
- Setiap adegan memiliki fungsi cerita yang jelas.
- Identitas karakter, pakaian, lokasi, properti, dan gaya visual konsisten.
- Setiap prompt klip meminta aksi yang realistis untuk durasinya.
- Gerakan kamera mendukung aksi, bukan mengalihkan perhatian.
- Voice-over, musik, efek suara, dan subtitle memiliki timing yang saling sesuai.
- Tidak ada fakta, fitur generator, atau hasil produksi yang dikarang.
- Hak penggunaan aset visual dan audio sesuai tujuan distribusi.

## Pemicu penggunaan

Muat skill ini ketika pengguna:
- Meminta membuat video pendek, animasi AI, atau paket produksi short.
- Meminta menyusun, menilai, atau memperbaiki naskah video.
- Memerlukan desain karakter, storyboard, prompt gambar, keyframe, atau prompt video.
- Memerlukan voice-over, musik, efek suara, subtitle, atau sinkronisasi audio-visual.
- Meminta timeline editing atau persiapan publikasi video pendek.

## Yang tidak dilakukan

- Jangan mengharuskan pengguna memiliki kemampuan desain atau membuat gambar sendiri.
- Jangan membuat semua adegan dengan satu prompt umum kecuali diminta.
- Jangan mengubah keputusan visual atau naskah yang sudah disepakati tanpa alasan.
- Jangan mengarang dokumentasi, fitur, parameter, atau kemampuan generator.
- Jangan mengklaim telah menghasilkan MP4, animasi, gambar, atau audio jika alat yang tersedia hanya menghasilkan teks/prompt.
- Jangan mengubah file repository, melakukan commit/push, atau menjalankan proses produksi yang tidak diminta.
- Jangan meniru persis gaya khas seniman hidup atau menyarankan penggunaan aset berhak cipta tanpa izin.

## Aturan wajib

1. Gunakan Bahasa Indonesia.
2. Utamakan hasil yang bisa langsung dipakai dan mudah diikuti pengguna non-desainer.
3. Jaga kesinambungan cerita, karakter, visual, audio, subtitle, dan durasi.
4. Periksa aturan dan materi repository sebelum bekerja pada proyek.
5. Patuhi batasan repository dan instruksi eksplisit pengguna.
6. Nyatakan asumsi dan keterbatasan generator secara jujur.
7. Jangan mengklaim produksi media selesai tanpa berkas hasil yang benar-benar dibuat.
