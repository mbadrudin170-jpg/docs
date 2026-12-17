# Memori Global Pengguna

> Diperbarui: 2026-12-17 20:12:00 WIB (Asia/Jakarta)

> Memori ini hanya memuat preferensi, batasan, keputusan, dan pengetahuan lintas repository. Konteks teknis khusus proyek disimpan di `memori/repos/<nama-repository>.md`.

### Komunikasi dan Bantuan Kode

#### Konvensi

Gunakan Bahasa Indonesia sederhana, sampaikan inti lebih dahulu, jelaskan istilah asing, dan utamakan jawaban ringkas tetapi lengkap tanpa catatan proses di belakang layar kecuali diminta (permintaan pengguna; `docs/AGENTS.md:45`). Variabel baru Kilo menggunakan Bahasa Indonesia yang alami dan jelas; gunakan bahasa Inggris bila padanan Indonesia janggal, tidak tepat, terlalu panjang, atau ambigu. Pertahankan nama resmi API, package, properti, tipe, identifier eksternal, gaya penamaan bahasa, dan pola proyek; jangan mengganti nama variabel lama tanpa kebutuhan atau izin. Untuk Expo, setiap pekerjaan yang mengubah kode wajib memformat hanya file yang benar-benar berubah dan didukung Prettier (TypeScript, JavaScript, TSX, JSX, JSON, YAML konfigurasi): jalankan `npx prettier --write`, lalu `npx prettier --check`, kemudian `npx eslint && npx tsc --noEmit`. Ulangi format dan pemeriksaan bila ada edit setelahnya. Jangan memformat seluruh repository; kecualikan file generate, `node_modules`, `referensi_github`, lockfile, dan mirror sinkronisasi. Pekerjaan belum selesai jika Prettier tidak tersedia/gagal atau `--check` belum lolos; laporkan file dan hasilnya. Prettier 3.10.2 telah terpasang sebagai devDependency (riwayat proyek mencatat `package.json:59`). Skill relevan tetap wajib dimuat; pengecualian hanya kewajiban menyebutkannya dalam laporan akhir. Setiap skill harus dibaca penuh dan hanya sekali per sesi berjalan; gunakan hasil yang sudah dibaca untuk permintaan lanjutan. Pengecualian: lanjutkan bagian yang terpotong atau baca ulang skill yang sedang diubah. Batas satu kali baca tidak boleh menjadi alasan melewatkan skill relevan yang belum pernah dimuat. Ketentuan ini berada di `docs/AGENTS.md` dan `docs/.agents/rules/pemuatan_skill.md`; mirror rules/workflows sebelumnya diverifikasi identik melalui `diff -rq` setelah `docs/script/buat_clinerules.sh`.

#### Logging

Untuk TypeScript/JavaScript, logging tidak wajib pada setiap fungsi; tambahkan secara selektif untuk pemantauan operasional atau investigasi. Gunakan `info` untuk kejadian operasional penting, `warn` untuk kondisi tidak normal/fallback yang ditangani, `error` untuk kegagalan, dan `debug`/`trace` untuk investigasi sementara. Gunakan logger proyek, hindari variabel perantara khusus log untuk ekspresi sederhana yang aman, dan lindungi data sensitif. Setiap fungsi Kotlin/Java baru atau diubah pada modul native wajib mencatat titik masuk, sebelum/sesudah operasi native atau I/O, cabang hasil penting, serta exception; teruskan log ke TypeScript/Metro bila diperlukan. Jangan mengubah atau menghapus log lama tanpa persetujuan eksplisit. Aturan aktif dirinci di `docs/AGENTS.md` aturan 19 dan 22, `docs/.agents/skills/global/panduan-log/SKILL.md`, serta `docs/skills/react_expo/expo-modules-native-integration/SKILL.md`.

#### Bertanya Saat Tidak Paham

Jika agent bingung, ragu, atau belum memahami sesuatu, wajib bertanya melalui tool `question` sebelum menebak atau melanjutkan pekerjaan yang bergantung pada jawaban. Periksa dahulu hal yang dapat dipastikan dari file, aturan, skill, dan alat. Jika tool `question` tidak tersedia, ajukan pertanyaan dengan jelas dan tunggu jawaban (`docs/AGENTS.md:53`).

#### Mode Diskusi dan Eksekusi

Pengguna dapat membuka dua atau tiga sesi sekaligus dengan pembagian mode. `mode_diskusi` (`docs/.kilo2/commands/mode_diskusi.md:8`) menggunakan agen `code` karena bash pada agen `ask` dibatasi. Mode ini menjadi satu-satunya penentu keputusan, hanya membaca dan membahas, serta melarang tool edit dan perintah terminal yang menulis. Sebelum membahas, baca seluruh aturan dan muat semua skill relevan; baca ulang file terkait pada setiap pertanyaan lanjutan karena sesi eksekusi atau sesi paralel mungkin telah mengubahnya. Buat kontrak keputusan bernomor; keputusan terbaru menggantikan keputusan lama pada topik yang sama.

`mode_eksekusi` (`docs/.kilo2/commands/mode_eksekusi.md:12`) hanya melaksanakan keputusan dari transkrip diskusi melalui recall. Pengguna cukup memberikan judul atau ID sesi diskusi sekali; catat ID tersebut pada handoff agar sesi eksekusi berikutnya dapat mengirim `cek` untuk recall ulang tanpa menempelkan transkrip. Sebelum mengekstrak keputusan atau mengedit, mode ini juga wajib membaca seluruh aturan dan memuat skill relevan. Prompt `cek` memicu pembacaan ulang sesi diskusi yang tercatat dan pengajuan pilihan item tanpa mengubah file. Ajukan pilihan melalui tool `question` sebelum bekerja; kerjakan hanya item terpilih dan periksa kondisi repository sebelum setiap item agar tidak mengulang pekerjaan sesi paralel. Tanyakan pengguna jika keputusan ambigu atau masih terbuka. Jika ada dua sesi diskusi, gabungkan item yang sama sambil mencatat asal sesi; tanyakan per topik bila keputusan bertentangan, agar pengguna memilih satu versi atau menunda. Jangan menentukan pemenang berdasarkan waktu pesan atau urutan penyebutan. Ikuti kewajiban bertanya pada `docs/AGENTS.md:53`.

#### Handoff Sesi Diskusi Aktif

Handoff pertama: sesi `ses_d87486989ffe8glodm6TBvzg0P`, judul `Diskusi mode rules`, kontrak K1–K8 dan langkah L1–L6 tentang daftar APK unggahan pengguna pada Detail Profil. Handoff kedua: sesi `ses_d87466f87ffebhugUSGRWe7xsx`, judul `2`, kontrak K1–K6 dan L1–L3 tentang layar Pengaturan berkas aplikasi menggunakan bahan shared, serta penguatan `mode_diskusi.md` dan penyelarasannya pada `mode_eksekusi.md` (K1–K6, L1–L3). Sesi eksekusi membaca ulang ID sesi melalui recall; pengguna cukup mengirim `cek` untuk memuat keputusan terbaru dan memilih item sebelum perubahan.

### Batasan Kerja Lintas Repository

Agent tidak menjalankan build aplikasi secara lokal dan tidak memicu workflow GitHub Actions. Build dijalankan pengguna secara manual melalui GitHub Actions, kecuali pengguna secara eksplisit memberi instruksi berbeda.

### Arsitektur Memori Global dan Repository

`MEMORI.md` pada root repository `docs` adalah memori global: hanya preferensi, batasan, keputusan, dan pengetahuan lintas repository. Informasi teknis khusus proyek—arsitektur, konfigurasi, keputusan, masalah, dan status verifikasi—disimpan di `memori/repos/<nama-repository>.md` menggunakan nama repository GitHub sebenarnya. Saat mengerjakan proyek, baca memori global dan hanya memori repository yang aktif, bukan seluruh memori proyek lain. Buat file memori proyek hanya jika ada pengetahuan khusus yang layak disimpan, bukan sebagai file kosong. Catatan proyek lama yang telanjur berada di memori global tidak boleh dipindahkan massal; audit setiap fakta agar alasan, batasan, risiko, dan status verifikasi tetap terjaga.
