# Memori Global Pengguna

> Diperbarui: 2026-12-25 23:46 WIB (Asia/Jakarta)

> Memori ini hanya memuat preferensi, batasan, keputusan, dan pengetahuan lintas repository. Konteks teknis khusus proyek disimpan di `memori/repos/<nama-repository>.md`.

### Profil dan Aktivitas Pengguna

Pengguna menjalankan beberapa aktivitas usaha dan pekerjaan: freelance membalas pesan aplikasi kencan, usaha WiFi rumahan, penjualan pulsa, dan ojek kampung. Pengguna juga mengembangkan aplikasi Android serta workflow produksi konten berbantuan AI. Minat kerja utamanya mencakup pemrograman, otomatisasi, AI, kualitas perangkat lunak, dan produksi video sejarah/dokumenter. Jangan menganggap aktivitas atau proyek yang pernah dibahas masih aktif tanpa memeriksa konteks terbaru.

### Komunikasi dan Bantuan Kode

#### Konvensi

Gunakan Bahasa Indonesia sederhana, sampaikan inti lebih dahulu, jelaskan istilah asing, dan utamakan jawaban ringkas tetapi lengkap tanpa catatan proses di belakang layar kecuali diminta (permintaan pengguna; `docs/AGENTS.md:45`). Variabel baru Kilo menggunakan Bahasa Indonesia yang alami dan jelas; gunakan bahasa Inggris bila padanan Indonesia janggal, tidak tepat, terlalu panjang, atau ambigu. Pertahankan nama resmi API, package, properti, tipe, identifier eksternal, gaya penamaan bahasa, dan pola proyek; jangan mengganti nama variabel lama tanpa kebutuhan atau izin. Untuk Expo, setiap pekerjaan yang mengubah kode wajib memformat hanya file yang benar-benar berubah dan didukung Prettier (TypeScript, JavaScript, TSX, JSX, JSON, YAML konfigurasi): jalankan `npx prettier --write`, lalu `npx prettier --check`, kemudian `npx eslint && npx tsc --noEmit`. Ulangi format dan pemeriksaan bila ada edit setelahnya. Jangan memformat seluruh repository; kecualikan file generate, `node_modules`, `referensi_github`, lockfile, dan mirror sinkronisasi. Pekerjaan belum selesai jika Prettier tidak tersedia/gagal atau `--check` belum lolos; laporkan file dan hasilnya. Prettier 3.10.2 telah terpasang sebagai devDependency (riwayat proyek mencatat `package.json:59`). Skill relevan tetap wajib dimuat; pengecualian hanya kewajiban menyebutkannya dalam laporan akhir. Setiap skill harus dibaca penuh dan hanya sekali per sesi berjalan; gunakan hasil yang sudah dibaca untuk permintaan lanjutan. Pengecualian: lanjutkan bagian yang terpotong atau baca ulang skill yang sedang diubah. Batas satu kali baca tidak boleh menjadi alasan melewatkan skill relevan yang belum pernah dimuat. Ketentuan ini berada di `docs/AGENTS.md` dan `docs/.agents/rules/pemuatan_skill.md`.

#### Preferensi Pengembangan dan Pengambilan Keputusan

Pengguna mengutamakan kode yang sederhana, terbaca, terstruktur, mudah dirawat, dan minim boilerplate atau abstraksi yang tidak diperlukan. Jelaskan alasan, dampak, dan risiko perubahan; jangan mengubah bagian di luar ruang lingkup yang disepakati atau mengganti pendekatan yang sudah diputuskan hanya atas inisiatif agent. Periksa repository, dokumentasi, skill, aturan, dan sumber yang relevan sebelum menyimpulkan; utamakan dokumentasi resmi dan versi yang sesuai, serta periksa kode sumber dependensi bila diperlukan. Hindari dependensi yang tidak terawat. Jangan menebak ketika informasi belum cukup: periksa hal yang dapat diverifikasi, lalu ajukan pertanyaan yang spesifik sebelum mengambil keputusan yang bergantung pada informasi tersebut. Jika menemukan masalah tambahan di luar ruang lingkup, laporkan terpisah dan jangan langsung memperbaikinya.

Pengguna mengembangkan aplikasi dengan beberapa teknologi, termasuk React Native/Expo, TypeScript, dan Kotlin. Konteks teknologi atau proyek yang sedang dikerjakan harus dipastikan dari repository aktif; jangan menganggap semua proyek menggunakan stack yang sama.

#### Logging

Untuk TypeScript/JavaScript, logging tidak wajib pada setiap fungsi; tambahkan secara selektif untuk pemantauan operasional atau investigasi. Gunakan `info` untuk kejadian operasional penting, `warn` untuk kondisi tidak normal/fallback yang ditangani, `error` untuk kegagalan, dan `debug`/`trace` untuk investigasi sementara. Gunakan logger proyek, hindari variabel perantara khusus log untuk ekspresi sederhana yang aman, dan lindungi data sensitif. Setiap fungsi Kotlin/Java baru atau diubah pada modul native wajib mencatat titik masuk, sebelum/sesudah operasi native atau I/O, cabang hasil penting, serta exception; teruskan log ke TypeScript/Metro bila diperlukan. Jangan mengubah atau menghapus log lama tanpa persetujuan eksplisit. Aturan aktif dirinci di `docs/AGENTS.md` aturan 19 dan 22, `docs/.agents/skills/global/panduan-log/SKILL.md`, serta `docs/skills/react_expo/expo-modules-native-integration/SKILL.md`.

#### Bertanya Saat Tidak Paham

Jika agent bingung, ragu, atau belum memahami sesuatu, wajib bertanya melalui tool `question` sebelum menebak atau melanjutkan pekerjaan yang bergantung pada jawaban. Periksa dahulu hal yang dapat dipastikan dari file, aturan, skill, dan alat. Jika tool `question` tidak tersedia, ajukan pertanyaan dengan jelas dan tunggu jawaban (`docs/AGENTS.md:53`).

#### Mode Diskusi dan Penerapan

Pengguna membahas kebutuhan melalui percakapan atau command `/mode_diskusi`. Mode diskusi hanya-baca: baca aturan dan skill relevan, analisis konteks, bahas pilihan, lalu susun keputusan dan rencana yang jelas. Semua perubahan repository, tanpa pengecualian ukuran atau tingkat risiko, dilarang sebelum pengguna memanggil `/terapkan` secara eksplisit dalam sesi yang sama. Kata persetujuan biasa seperti "oke", "lanjutkan", atau "implementasikan" tidak menggantikan command tersebut. `/terapkan` hanya mengizinkan keputusan dan file yang disepakati; perubahan di luar rencana memerlukan diskusi dan pemanggilan `/terapkan` baru. Commit, push, merge, build, dan pemicu workflow tetap memerlukan instruksi eksplisit tersendiri.

### Produksi Konten Berbantuan AI

Pengguna mengembangkan workflow produksi video berbantuan AI, termasuk konten sejarah, tokoh, perjalanan, dan dokumenter. Akurasi fakta dan kesesuaian naskah dengan riset merupakan prioritas; storytelling perlu menarik dan membawa penonton mengikuti kisah, bukan sekadar menyajikan kumpulan fakta. Pisahkan naskah utama sebagai sumber kebenaran dan acuan produksi dari naskah TTS sebagai versi lisan. Naskah TTS boleh menyesuaikan susunan kata, kalimat, dan tanda baca agar terdengar alami saat dibacakan, tetapi tidak boleh mengubah fakta, makna, atau urutan sebab-akibat yang penting. Pertimbangkan keterbatasan alat AI yang digunakan, terutama konsistensi visual, kemampuan animasi, dan kualitas audio; jangan mengusulkan teknik visual yang tidak didukung alat produksi tanpa menjelaskan keterbatasannya.

### Batasan Kerja Lintas Repository

Agent tidak menjalankan build aplikasi secara lokal dan tidak memicu workflow GitHub Actions. Build dijalankan pengguna secara manual melalui GitHub Actions, kecuali pengguna secara eksplisit memberi instruksi berbeda.

### Arsitektur Memori Global dan Repository

`MEMORI.md` pada root repository `docs` adalah memori global: hanya preferensi, batasan, keputusan, dan pengetahuan lintas repository. Informasi teknis khusus proyek—arsitektur, konfigurasi, keputusan, masalah, dan status verifikasi—disimpan di `memori/repos/<nama-repository>.md` menggunakan nama repository GitHub sebenarnya. Saat mengerjakan proyek, baca memori global dan hanya memori repository yang aktif, bukan seluruh memori proyek lain. Buat file memori proyek hanya jika ada pengetahuan khusus yang layak disimpan, bukan sebagai file kosong. Catatan proyek lama yang telanjur berada di memori global tidak boleh dipindahkan massal; audit setiap fakta agar alasan, batasan, risiko, dan status verifikasi tetap terjaga.
