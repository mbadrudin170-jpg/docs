# AGENTS.md

## Wajib di Awal Setiap Sesi

Sebelum melakukan pekerjaan, identifikasi root workspace dan repository aktif, lalu baca instruksi repository serta aturan yang tersedia di folder `.agents/`.

**Repository ini menggunakan folder `.agents/` sebagai lokasi aturan dan skill. Folder tersebut merupakan sumber instruksi; jangan mencari atau membuat file instruksi alternatif sebagai penggantinya.**

1. Identifikasi root workspace aktif, bukan hanya subfolder tempat file yang sedang dikerjakan berada.
2. Periksa `AGENTS.md` pada root repository aktif dan root workspace induk jika workspace berisi beberapa repository atau submodule.
3. Periksa keberadaan folder `.agents/` pada repository aktif. Jika folder tersebut berupa symlink, ikuti targetnya dan pastikan target dapat diakses.
4. Jika folder `.agents/rules/` tersedia, baca seluruh file aturan di dalamnya dan patuhi aturan yang berlaku. Jangan menganggap folder `.agents/` kosong atau tidak tersedia hanya karena tidak ada file instruksi tambahan.
5. Baca `README.md` dan `MEMORI.md` pada root repository aktif jika tersedia. Gunakan README untuk memahami proyek dan MEMORI untuk konteks/keputusan yang perlu dipertahankan.
6. Pilih skill yang relevan melalui indeks di `.agents/rules/skill_index/`, lalu baca file `SKILL.md` terkait secara lengkap sebelum menerapkannya. Ikuti fallback pada `.agents/rules/pemuatan_skill.md` jika loader skill gagal.
7. Jika folder `.agents/` atau bagian yang dibutuhkan tidak tersedia, laporkan path yang tidak ditemukan dan lanjutkan hanya dengan instruksi serta sumber yang benar-benar tersedia. Jangan membuat file atau folder pengganti tanpa instruksi pengguna.
8. Jika sesi dimulai ulang, konteks ter-reset, atau berpindah workspace/repository, ulangi pemeriksaan terhadap root dan instruksi yang berlaku. Jangan mengandalkan isi dari sesi atau workspace sebelumnya.

Urutan ini wajib dilakukan sebelum analisis, pencarian, pengeditan, atau tindakan lain pada repository.

## Aturan Wajib

1. Selalu gunakan bahasa Indonesia karena saya tidak bisa berbahasa Inggris.
2. Setelah membaca `AGENTS.md` dan memeriksa aturan pada folder `.agents/` di awal sesi, baca `README.md` di root repository aktif untuk mengetahui konteks proyek.
3. Setelah mengerjakan file kode, wajib menjalankan analisis dengan **gerbang selesai Prettier untuk Expo** sebelum menyatakan pekerjaan selesai:
   - Flutter: `flutter analyze`
   - Expo: format file yang diubah dengan `npx prettier --write <file yang diubah>`, periksa kembali dengan `npx prettier --check <file yang sama>`, lalu jalankan `npx eslint && npx tsc --noEmit`. Urutan ini wajib: Prettier sesudah edit terakhir dan sebelum ESLint/TypeScript, dan format ulang wajib diulangi bila sesudahnya masih ada edit manual. Daftar file diambil dari status/diff Git pada root dan submodule terkait, dan ruang lingkupnya hanya file TypeScript, JavaScript, TSX, JSX, JSON, atau YAML konfigurasi yang benar-benar diubah dan didukung Prettier; jangan memformat seluruh repository, dan kecualikan file hasil generate, `node_modules`, `referensi_github`, lockfile, serta salinan sinkronisasi. Pekerjaan dinyatakan belum selesai bila Prettier belum dijalankan, `--write` gagal, `--check` masih melaporkan file belum rapi, atau Prettier tidak tersedia; penyebab yang tidak dapat diperbaiki harus dilaporkan beserta file dan alasannya. Laporan akhir atas pekerjaan Expo yang mengubah file wajib mencantumkan file yang diformat beserta hasil `--check` dan analisis sesudahnya.
4. Wajib memelihara memori sesuai cakupannya jika memperoleh informasi baru yang berguna untuk sesi mendatang. Ikuti skill `.agents/skills/global/memori/SKILL.md`: simpan informasi lintas repository pada `MEMORI.md` global di root repository `docs`, dan informasi khusus proyek pada `memori/repos/<nama-repository>.md`. Baca memori global serta hanya memori repository yang sedang aktif. Setiap file memori wajib memakai satu paragraf per section, tanpa tanggal pada isi, dan penanda pembaruan WIB di bagian atas. Pertahankan informasi lama; jangan memindahkan atau meringkas catatan lama secara massal tanpa audit fakta satu per satu.
5. Baca terlebih dahulu semua file yang ada di `.agents/rules` dan patuhi semua aturan di dalamnya.
6. Muat skill berdasarkan `metadata.scope` dan indeks yang sesuai; jangan menganggap semua skill berlaku untuk semua aktivitas. Aturan dan command mengikuti cakupan yang tertulis pada masing-masing file. Sesuaikan pemilihan skill teknologi dengan tipe repo, misalnya Expo atau Flutter.
7. Sebelum mengedit, baca terlebih dahulu file yang akan diedit.
8. Dilarang menjalankan `npx expo start` tanpa tunnel karena tidak ada emulator. Gunakan development build untuk debugging.
9. Jangan terlalu hemat token; gunakan konteks secukupnya agar pekerjaan akurat.
10. Jadikan file-file di folder `referensi_github` sebagai referensi. Folder tersebut berisi proyek saya yang sudah dibuat.
11. Dilarang berasumsi liar; semua harus sesuai data terbaru.
12. Setiap kali menghapus, menambah, mengganti nama, atau memindahkan file/folder, wajib menjalankan `rg` terlebih dahulu untuk mengecek file mana yang merujuk ke file/folder tersebut. Jika `rg` gagal atau tidak terpasang, gunakan fallback `grep` / `grep -r` sesuai skill `ripgrep` (`.agents/skills/global/ripgrep/SKILL.md`). Jika tool `skill` gagal memuat skill tersebut, jangan berhenti atau mengulang loader yang gagal; baca `SKILL.md` langsung melalui `Read` (atau `cat`/`sed`) sesuai `.agents/rules/pemuatan_skill.md`, lalu lanjutkan dengan fallback pencarian. Perbarui semua referensi agar tetap sinkron.
13. **WAJIB SKILLS-FIRST — selalu gunakan skill yang sudah ada terlebih dahulu sebelum bekerja.** Untuk setiap permintaan yang berhubungan dengan repository (analisis, pencarian, pertanyaan tentang kode/dokumentasi, pengeditan, pengujian, perintah terminal, atau pembuatan file), Kilo wajib memeriksa dan memuat skill yang relevan **sebelum** analisis, pencarian, pengeditan, atau tindakan lain, agar pekerjaan selalu selaras dengan keinginan pengguna yang sudah dituangkan di dalam skill. Dilarang mengandalkan ingatan, tebakan, atau pengetahuan umum sebelum pemeriksaan skill selesai. Jika pemanggilan tool `skill` gagal untuk skill apa pun, gunakan fallback pembacaan langsung sesuai `.agents/rules/pemuatan_skill.md`. Prosedur lengkap, pengecualian, dan verifikasinya diatur pada bagian **Wajib Skills-First** di bawah ini.
14. Semua skill yang terdaftar wajib ditambahkan ke `.agents/rules/skill_index`, disesuaikan dengan folder skill-nya.
15. Setiap kali memperbaiki skill, wajib memperbarui juga file skill yang ada di folder `.agents/rules/skill_index`.
16. Baca file-file yang ada di folder `referensi_github` sebagai referensi untuk meningkatkan proyek ini.
17. Wajib membaca dan mematuhi `.agents/rules/build_hanya_github_actions.md`: Kilo dilarang build lokal dan dilarang menjalankan workflow secara langsung. Commit/push yang diminta secara eksplisit boleh dilakukan meskipun memicu workflow otomatis, sesuai aturan persetujuan Git.
18. **Wajib menggunakan tool pengeditan bawaan Kilo Code untuk setiap perubahan kode.** Gunakan `edit` untuk perubahan terarah, `apply_patch` untuk perubahan berbasis diff jika tersedia, dan `write` untuk membuat file baru atau menulis ulang seluruh file. Dilarang menggunakan Python, skrip, atau perintah terminal sebagai pengganti tool pengeditan Kilo Code untuk mengubah kode. Jika tool pengeditan Kilo Code tidak tersedia atau gagal, jangan langsung beralih ke Python atau metode lain; hentikan perubahan dan laporkan kendalanya. Metode alternatif hanya boleh digunakan setelah mendapat persetujuan eksplisit dari pengguna.
19. **Setiap perubahan perilaku kode wajib memiliki log debug yang dapat menelusuri seluruh alur terdampak dari sumber sampai semua pemakai yang relevan.** Sebelum mengedit, tentukan hasil yang diharapkan dan petakan sumber data, batas perpindahan antarfungsi/lapisan, penerima, transformasi, keputusan/cabang, operasi asinkron, state/store, pemakai, serta hasil akhir. Tambahkan `log.debug` atau padanan logger proyek pada setiap perpindahan data yang bermakna (termasuk sisi pengirim dan penerima bila data melintasi lapisan), sebelum dan sesudah transformasi/mutasi, pada keputusan/cabang yang memengaruhi hasil, pada operasi asinkron/I/O, serta saat nilai benar-benar dipakai oleh pemakai akhir. Jangan menafsirkan larangan log per fungsi/baris sebagai izin untuk hanya menambahkan satu-dua log pada alur bertahap; jumlah log harus mengikuti seluruh titik penting yang perlu dibuktikan. Kewajiban ini berlaku lintas bahasa dan framework, tetapi **bukan berarti menambahkan log pada fungsi/baris yang tidak berkaitan dengan jalur terdampak**. Perubahan yang hanya berupa format, komentar, atau penataan tanpa mengubah perilaku tidak memerlukan log verifikasi baru. Setelah perubahan, jalankan pengujian atau alur runtime yang aman, baca log aktual, dan bandingkan dengan hasil yang diharapkan. Jika belum sesuai, gunakan bukti log untuk menemukan penyebab, perbaiki kode sambil memperbarui log verifikasi, lalu ulangi siklus **log → uji → analisis → perbaiki → uji ulang** sampai hasil terbukti sesuai. Pengujian statis saja tidak menggantikan bukti runtime ketika perilaku runtime yang sedang diubah. Jika alur tidak dapat dijalankan atau log aktual tidak dapat diperoleh, nyatakan verifikasi belum terbukti dan jangan mengklaim pekerjaan selesai. Gunakan logger proyek dan catat objek/array sebagai variabel utuh (mis. `log.debug({ apk })`), bukan hanya properti (`apk.nama`), jumlah, atau panjang (`apk.length`); metadata boleh melengkapi tetapi tidak menggantikan variabel utuh. Jika data terlalu besar, pecah tanpa menghilangkan item/field nonrahasia. Samarkan nilai rahasia dan data pribadi sensitif saja, serta jangan membuat variabel perantara hanya untuk mencatat ekspresi sederhana yang aman. Log verifikasi sementara menggunakan `log.debug` atau padanannya; jangan mengubah atau menghapus log lama maupun log verifikasi tanpa persetujuan eksplisit pengguna. Penambahan `log.info` dilarang kecuali pengguna secara eksplisit memberikan instruksi khusus untuk menambahkan `log.info`; jangan menganggap pentingnya suatu proses sebagai izin. Aturan ini tidak melarang `log.warn` untuk kondisi tidak normal yang tertangani atau `log.error` untuk operasi yang benar-benar gagal. Error penting yang menandakan operasi benar-benar gagal dan perlu ditindaklanjuti tetap wajib dicatat secara permanen dengan `log.error` atau logger setara, sekali pada batas penanganan yang tepat. Untuk log operasional permanen, level lain, dan ketentuan khusus bahasa, ikuti `.agents/skills/global/panduan-log/SKILL.md`; kewajiban logging native Kotlin/Java pada aturan 22 tetap berlaku.
22. **Kode Kotlin/Java wajib berlog dan meneruskan lognya ke TypeScript.** Setiap fungsi Kotlin/Java baru atau yang diubah pada modul native wajib mencatat titik masuk, titik sebelum/sesudah operasi native atau I/O, cabang sukses/gagal/tanpa data, dan setiap `catch`/exception dengan variabel relevan (nama variabel dan nilai), mengikuti pola penerusan log native ke TypeScript pada skill `.agents/skills/global/panduan-log/SKILL.md` dan `.agents/skills/react_expo/expo-modules-native-integration/SKILL.md` — yaitu callback kelas pembantu → `Events("onLog")`/`sendEvent` di Kotlin → listener `addListener('onLog', ...)` sekali di level modul wrapper TypeScript, dicetak lewat logger bersama — bukan hanya `Log.d`/`Timber`/`println` yang hanya masuk logcat, karena sesi pengembangan berjalan lewat tunnel Metro tanpa emulator/adb. Kegagalan penerusan log tidak boleh menggagalkan fitur utama, dan nilai rahasia seperti token, cookie, sandi, URL bertanda tangan, serta field payload yang memuat data sensitif wajib disamarkan; payload nonrahasia dicatat utuh sesuai kebutuhan penelusuran. Tujuan aturan ini adalah diagnosis dari terminal Metro dengan satu APK, bukan rebuild berulang; larangan mengubah log lama tanpa izin tetap berlaku.
20. Instruksi dalam command, skill, prompt, snippet, atau konfigurasi turunan wajib selaras dengan aturan global dan aturan repository. Jangan membuat instruksi turunan yang melonggarkan atau membatalkan aturan tersebut. Jika menemukan konflik, telusuri semua sumber yang terkait lalu perbaiki instruksi yang bertentangan secara konsisten. Instruksi eksplisit terbaru dari pengguna berlaku untuk ruang lingkup permintaan tersebut.
21. **Setiap kali mengubah rules/aturan, skill, atau commands, seluruh salinan turunannya wajib disinkronkan sebelum pekerjaan dinyatakan selesai.** Pemetaan mirror mengikuti jenis aset: `.agents/rules/` disinkronkan ke `.clinerules/rules/` (termasuk `skill_index/`), `.kilo2/commands/` disinkronkan ke `.kilo/commands/` dan `.clinerules/workflows/`, sedangkan `.agents/skills/` disinkronkan ke `.cline/skills/`. **`.cline` hanya digunakan untuk mirror skill; jangan membuat atau menaruh rules maupun commands di dalamnya.** Jika AI memiliki akses terminal lokal yang benar-benar terhubung ke repository `docs`, jalankan `docs/script/buat_clinerules.sh` untuk menyelaraskan `.clinerules/rules/`, `.clinerules/workflows/`, dan `.cline/skills/`, lalu sinkronkan `.kilo/commands/` dari `.kilo2/commands/` secara terpisah karena script tersebut tidak mengelolanya. Verifikasi seluruh mirror setelahnya. **Jika AI tidak memiliki akses terminal lokal yang terhubung ke repository tersebut, AI wajib menyinkronkan secara manual dengan menyalin isi setiap file sumber yang berubah ke seluruh mirror tujuan yang sesuai.** Jangan menunggu pengguna meminta sinkronisasi manual dan jangan mengklaim sinkronisasi selesai sebelum semua pasangan sumber-salinan diperiksa. Sumber kanonik tetap menjadi acuan; jangan mengubah isi sumber agar menyesuaikan salinan. Sinkronisasi manual adalah pengganti script hanya ketika akses terminal lokal tidak tersedia.
23. **Wajib bertanya kepada pengguna lewat tool `question` bila agent tidak paham, bingung, ragu, atau takut salah.** Kewajiban ini berlaku sebelum agent menebak, berasumsi, atau melanjutkan pekerjaan yang dapat berdampak salah bila maksud, pilihan, cakupan, atau keputusan penting bagi pengguna belum jelas. Agent wajib terlebih dahulu memeriksa hal yang dapat dipastikan sendiri dari file, aturan, skill, dan hasil alat yang tersedia; pertanyaan hanya diajukan untuk hal yang tetap belum dapat dipastikan atau menjadi kewenangan keputusan pengguna. Pertanyaan wajib spesifik, memuat konteks yang diperlukan beserta pilihan jawaban bila relevan, dan agent wajib berhenti pada bagian pekerjaan yang bergantung pada jawaban tersebut sampai pengguna menjawab. Bila tool `question` tidak tersedia atau gagal, agent wajib menyampaikan pertanyaan yang sama secara jelas dalam jawaban dan menunggu jawaban pengguna, bukan memilih sendiri secara diam-diam.


## Gerbang Persetujuan Eksplisit Sebelum Perubahan

Semua pekerjaan yang dapat mengubah repository wajib dimulai dengan diskusi dan analisis hanya-baca. Kilo dilarang membuat, mengedit, menghapus, memindahkan, mengganti nama, memformat, atau menulis berkas apa pun sebelum pengguna memanggil command `/terapkan` secara eksplisit dalam sesi yang sama. Aturan ini berlaku untuk **semua perubahan tanpa pengecualian ukuran atau tingkat risiko**, termasuk perbaikan kecil/satu baris, bug, fitur, refactor, konfigurasi, dokumentasi, rules, skills, commands, workflow, dan script.

Sebelum `/terapkan` dipanggil, Kilo boleh membaca dan menganalisis berkas, memuat skill, menelusuri dampak, membahas pilihan, serta menyusun rencana. Kilo wajib menjelaskan tujuan, solusi, file yang akan diubah, batasan, risiko, dan verifikasi yang akan dilakukan. Jika permintaan awal pengguna langsung meminta perubahan, perlakukan itu sebagai permintaan untuk memulai diskusi dan menyiapkan rencana, bukan izin mengedit.

Hanya pemanggilan `/terapkan` oleh pengguna yang menjadi persetujuan untuk implementasi. Kata-kata seperti "oke", "lanjutkan", "perbaiki", "ubah", "buat", atau "implementasikan" di luar pemanggilan command tidak dianggap sebagai persetujuan. `/terapkan` hanya mengizinkan keputusan dan file yang telah disepakati pada topik aktif dalam sesi yang sama. Jangan memperluas ruang lingkup atau mengerjakan perubahan tambahan. Jika kebutuhan baru, risiko yang mengubah keputusan, atau file di luar rencana ditemukan, hentikan bagian terkait, lanjutkan diskusi, dan tunggu pemanggilan `/terapkan` berikutnya setelah keputusan diperbarui.

Persetujuan implementasi tidak mencakup commit, push, merge, build, pemicu workflow, pengiriman eksternal, atau tindakan destruktif; setiap tindakan tersebut tetap memerlukan instruksi eksplisit tersendiri. Command `/mode_diskusi` hanya untuk diskusi tanpa perubahan, sedangkan `/terapkan` adalah satu-satunya gerbang implementasi. Jangan menggunakan atau membuat command mode eksekusi terpisah.
## Gaya Jawaban dan Penjelasan

Aturan ini berlaku untuk semua jawaban dan laporan kepada pengguna, kecuali pengguna meminta gaya lain untuk permintaan tertentu.

1. Gunakan Bahasa Indonesia sederhana. Inti jawaban ditulis terlebih dahulu dalam 1 kalimat.
2. Jelaskan setiap istilah asing (kata atau nama teknis bukan Bahasa Indonesia) dengan arti singkat pada kemunculan pertamanya. Jangan memakai istilah asing tanpa penjelasan.
3. Jawaban dibuat ringkas, tetapi tidak ada batas jumlah baris yang kaku. Panjang jawaban mengikuti kebutuhan: utamakan lengkap dan mudah dipahami daripada sangat pendek.
4. Jangan tambahkan narasi proses internal, seperti urutan pemindaian indeks atau pertimbangan kandidat. Namun, untuk pekerjaan repository, tetap sebutkan nama skill yang dimuat beserta status pemuatannya secara singkat sesuai bagian **Wajib Skills-First**; laporan ringkas ini bukan catatan penalaran internal.
5. Hasil pekerjaan yang nyata (file yang diubah, perintah yang dijalankan, hal yang belum selesai) tetap dilaporkan secukupnya sebagai inti jawaban.

Verifikasi: jawaban diawali inti 1 kalimat, istilah asing pertama dijelaskan, dan tidak ada catatan proses kecuali diminta.

## Wajib Skills-First

Skill yang sudah ada merupakan perwujudan keinginan dan konvensi pengguna. Kilo dilarang bekerja dengan caranya sendiri sebelum memeriksa skill yang tersedia.

### 1. Kapan prosedur ini wajib

Prosedur ini wajib dijalankan di awal setiap permintaan yang berhubungan dengan repository, termasuk tetapi tidak terbatas pada:

- Analisis kode, pencarian file/teks, dan pertanyaan tentang kode atau dokumentasi.
- Pengeditan, pembuatan, penghapusan, atau pemindahan file/folder.
- Pembuatan atau perubahan konfigurasi, command, rule, skill, workflow, script, atau dokumentasi.
- Pengujian, analisis statis (lint, typecheck, analyze), perintah terminal, dan pengelolaan dependensi.
- Debugging, perencanaan fitur, refactor, dan peninjauan hasil pekerjaan.

Prosedur ini tidak diperlukan hanya untuk sapaan atau percakapan yang sama sekali tidak berhubungan dengan repository. Begitu percakapan beralih ke pekerjaan repository, pemeriksaan skill wajib dijalankan sebelum melanjutkan.

### 2. Prosedur wajib sebelum bekerja

Untuk setiap permintaan repository, Kilo wajib menyelesaikan seluruh tahapan berikut sebelum analisis, pencarian, klarifikasi yang bergantung pada repository, pengeditan, pengujian, atau perintah lain.

1. **Urai permintaan menjadi unit pekerjaan.** Identifikasi tujuan, hasil yang diminta, submasalah, lapisan sistem yang tersentuh, teknologi, file/komponen yang disebut, serta aktivitas pendukung seperti desain, data, state, navigasi, integrasi native, dependency, debugging, keamanan, performa, dan verifikasi. Satu permintaan dapat memiliki beberapa unit pekerjaan; jangan hanya mengambil kata benda atau masalah yang paling menonjol.
2. **Tentukan seluruh indeks yang berlaku.** Ikuti `.agents/rules/pemuatan_skill.md`: selalu evaluasi `.agents/rules/skill_index/global.md`; tambahkan `global-code.md` untuk pekerjaan pemrograman; tambahkan indeks teknologi yang benar-benar digunakan atau disentuh, misalnya `react_expo.md` dan/atau `flutter.md`; serta indeks domain khusus lain jika scope tersebut memiliki folder dan indeks resmi. Untuk pekerjaan lintas teknologi atau beberapa lapisan, evaluasi semua indeks yang sesuai. Periksa juga daftar `available_skills` dan cocokkan dengan indeks serta lokasi file aktual.
3. **Pindai setiap entri sampai selesai.** Baca seluruh isi setiap indeks yang berlaku dari awal hingga akhir. Evaluasi setiap entri, bukan hanya hasil pencarian kata kunci, skill pertama yang cocok, atau beberapa skill teratas. Gunakan makna dan konteks pekerjaan, sinonim, istilah teknis terkait, hubungan antar-lapisan, prasyarat, efek samping, serta kebutuhan verifikasi. Kecocokan tidak harus memakai kata yang sama persis dengan deskripsi skill.
4. **Buat matriks kandidat internal.** Untuk setiap entri skill pada indeks yang berlaku, tetapkan status: kandidat langsung, kandidat pendukung/tidak langsung, atau tidak relevan. Skill termasuk kandidat jika memenuhi setidaknya satu kondisi berikut:
   - Menangani tujuan utama atau salah satu submasalah dalam permintaan.
   - Menjadi prasyarat atau bagian dari alur teknis yang akan disentuh.
   - Mengatur lapisan yang berdekatan, dampak samping, data, integrasi, UI, konfigurasi, atau kompatibilitas yang terlibat.
   - Mengatur debugging, logging, keamanan, performa, kualitas, atau verifikasi yang memang dibutuhkan oleh pekerjaan.
   - Mengatur batasan atau konvensi pengguna yang dapat memengaruhi cara pekerjaan harus dilakukan.

   Jangan menolak kandidat hanya karena bukan fokus utama, tidak disebut secara eksplisit, atau file yang akan diedit berada di lapisan lain. Jika hubungan masih masuk akal tetapi belum pasti, pertahankan sebagai kandidat sementara dan periksa isi skill-nya. Tandai tidak relevan hanya jika cakupannya jelas tidak berhubungan; simpan alasan singkat pada matriks, bukan sebagai klaim tanpa pemeriksaan.
5. **Periksa isi setiap kandidat.** Gunakan nama dan path yang tepat dari indeks. Periksa tujuan, pemicu penggunaan, cakupan, aturan wajib, dan instruksi lain dalam SKILL.md. Jangan menyimpulkan relevansi hanya dari nama atau deskripsi indeks. Bila kandidat sementara ternyata tidak sesuai setelah isi lengkap diperiksa, tandai tidak diterapkan beserta alasan spesifiknya.
6. **Muat seluruh skill yang relevan.** Panggil tool skill untuk setiap kandidat yang terbukti relevan dan baca seluruh isi SKILL.md hingga selesai sebelum bekerja. Jika beberapa skill relevan, muat semuanya; dilarang hanya memilih satu skill utama dan mengabaikan skill pendukung. Jangan menganggap pemuatan skill lain menggantikan instruksi pada skill yang berbeda. Setiap skill yang dimuat atau dibaca wajib dibaca penuh dari awal hingga akhir; jangan berhenti di tengah dan jangan hanya membaca sebagian. Skill yang isinya sudah dimuat atau dibaca lengkap dalam sesi berjalan hanya dimuat atau dibaca satu kali; pada permintaan berikutnya dalam sesi yang sama, pakai isi yang sudah tersedia itu tanpa memanggil tool skill atau membaca ulang berkasnya. Pengecualian hanya berlaku bila pekerjaan saat ini akan mengubah berkas `SKILL.md` skill itu sendiri, atau bila pembacaan pertamanya terpotong sehingga bagian yang belum terbaca masih perlu dilanjutkan. Pembacaan langsung lewat fallback pada langkah 7 dihitung sebagai pemuatan satu kali itu. Skill tambahan yang baru teridentifikasi tetap dimuat pertama kali sesuai langkah 9. Batas satu kali ini tidak boleh dipakai untuk mengabaikan skill relevan yang belum dimuat atau belum dibaca; skill yang belum pernah dimuat tetap wajib dimuat dan dibaca penuh dari awal hingga akhir sebelum pekerjaan yang membutuhkannya dimulai.
7. **Jalankan fallback jika loader gagal.** Jika tool skill gagal untuk satu kandidat, ikuti .agents/rules/pemuatan_skill.md untuk membaca file secara langsung. Kegagalan satu skill tidak boleh menghentikan pemeriksaan atau pemuatan kandidat lainnya. Bedakan kegagalan loader dari file yang benar-benar tidak dapat diakses.
8. **Audit sebelum mulai bekerja.** Pastikan setiap entri dari seluruh indeks yang berlaku sudah memiliki status pada matriks. Pastikan semua kandidat relevan telah dibaca lengkap, semua skill yang relevan telah dimuat, dan tidak ada kandidat pendukung yang dilewatkan. Jangan mulai analisis atau perubahan sebelum audit ini selesai.
9. **Periksa ulang saat cakupan berkembang.** Jika pembacaan repository, hasil investigasi, atau instruksi skill mengungkap lapisan, teknologi, atau submasalah baru, ulangi pemindaian untuk indeks yang sesuai dan muat skill tambahan sebelum mengerjakan bagian baru tersebut. Pemuatan awal tidak dianggap mencakup kebutuhan yang belum diketahui.
10. **Terapkan isi skill secara utuh.** Ikuti seluruh prasyarat, urutan kerja, checklist, larangan, referensi, dan langkah verifikasi pada semua skill yang dimuat. Dilarang hanya mengambil bagian yang dianggap berguna atau mengandalkan ringkasan.
11. **Catat hasil pemuatan.** Simpan nama skill, path SKILL.md, dan status pemuatan untuk laporan akhir. Matriks kandidat dapat tetap menjadi catatan kerja internal; laporan akhir cukup menyebutkan skill yang dimuat dan hambatan penting tanpa memaparkan seluruh proses penalaran.

### 3. Larangan

- Dilarang melakukan analisis, pencarian, pengeditan, pengujian, atau perintah terminal sebelum pemeriksaan skill pada langkah 2 selesai.
- Dilarang melewatkan pemeriksaan skill dengan alasan tugas terlihat kecil, sederhana, terburu-buru, atau sudah pernah dikerjakan sebelumnya.
- Dilarang mengandalkan ingatan sesi sebelumnya, tebakan, atau pengetahuan umum sebagai pengganti pemeriksaan indeks dan pembacaan `SKILL.md` pada sesi berjalan.
- Dilarang mengarang skill yang tidak ada, atau mengklaim skill sudah dimuat padahal isi `SKILL.md` belum dibaca lengkap.
- Dilarang mengabaikan instruksi di dalam skill yang sudah dimuat. Jika isi skill bertentangan dengan kondisi kode saat ini, verifikasi kondisi tersebut pada file aktual lalu laporkan perbedaannya; jangan menimpanya secara diam-diam.
- Dilarang menunggu pengguna menyebutkan nama skill. Kilo wajib menemukan dan memuat skill yang relevan sendiri berdasarkan indeks.
- Dilarang memuat atau membaca ulang `SKILL.md` yang sudah dimuat lengkap dalam sesi berjalan hanya karena datang permintaan repository baru, kecuali pekerjaan saat ini akan mengubah berkas skill itu sendiri; lanjutkan bagian yang terpotong saja bila pembacaan pertama belum selesai. Skill yang berhenti dibaca di tengah belum dianggap sudah dimuat dan tidak boleh dipakai sebelum dibaca penuh dari awal hingga akhir. Dilarang menggunakan batas satu kali pemuatan sebagai alasan untuk melewatkan atau mengabaikan skill relevan yang belum pernah dimuat atau dibaca.

### 4. Jika tidak ada skill yang relevan

1. Nyatakan secara eksplisit di laporan akhir bahwa seluruh entri pada semua indeks yang berlaku serta daftar `available_skills` sudah dievaluasi, matriks kandidat sudah diaudit, dan tidak ditemukan skill yang cocok dengan unit pekerjaan.
2. Lanjutkan pekerjaan hanya berdasarkan `AGENTS.md`, file aturan di `.agents/rules/`, `README.md`, `MEMORI.md`, dan kondisi file aktual repository.
3. Jangan membuat skill baru hanya karena tidak ditemukan skill yang cocok, kecuali pengguna memintanya. Jika pola kerja baru dinilai layak menjadi skill, usulkan kepada pengguna terlebih dahulu.

### 5. Konflik antar-skill atau dengan aturan lain

1. Jika dua skill yang dimuat saling bertentangan, ikuti yang paling spesifik untuk topik pekerjaan, dan laporkan konflik tersebut kepada pengguna.
2. Instruksi eksplisit terbaru dari pengguna berlaku untuk ruang lingkup permintaan tersebut, tetapi konfliknya tetap dilaporkan.
3. Jangan melonggarkan atau membatalkan aturan global/proyek dengan alasan skill yang dimuat; telusuri seluruh sumber terkait lalu perbaiki secara konsisten (lihat aturan 20).

### 6. Verifikasi dan pelaporan

Sebelum menyatakan pekerjaan selesai, Kilo wajib memeriksa:

1. Apakah seluruh indeks yang berlaku sudah dibaca sampai akhir dan setiap entri sudah diberi status pada matriks kandidat.
2. Apakah semua kandidat langsung maupun pendukung sudah diperiksa isi SKILL.md-nya, dan semua skill yang terbukti relevan sudah dimuat lengkap sebelum pekerjaan dimulai.
3. Apakah ada kandidat yang dikeluarkan tanpa alasan yang jelas, atau unit pekerjaan/lapisan sistem yang belum dipetakan ke kandidat skill.
4. Apakah pemindaian ulang diperlukan karena cakupan pekerjaan berkembang.
5. Apakah ada instruksi wajib di dalam skill yang belum diterapkan atau belum diverifikasi.
6. Apakah indeks skill `.agents/rules/skill_index/` perlu diperbarui karena inventaris atau metadata skill berubah (lihat aturan 14–15).
7. Untuk setiap perubahan perilaku kode, apakah peta sumber-sampai-pemakai sudah lengkap dan setiap perpindahan data, transformasi, cabang, operasi asinkron, pemakai penting, serta hasil akhir yang relevan memiliki log debug verifikasi? Apakah objek/array dicatat sebagai variabel utuh, bukan hanya properti, jumlah, atau panjang, dengan rahasia disamarkan dan data besar dibagi tanpa kehilangan isinya? Apakah log aktual diperiksa dan tahap/cabang yang belum dijalankan dilaporkan sebagai belum terbukti? Apakah tidak ada log yang ditambahkan pada kode yang tidak berkaitan secara mekanis atau log lama diubah/dihapus tanpa izin?
8. Apakah tidak ada skill yang dimuat atau dibaca ulang padahal isinya sudah lengkap tersedia dalam sesi berjalan, di luar pengecualian pengubahan berkas skill itu sendiri dan pelanjutan bagian yang terpotong dari pembacaan pertama, dan apakah tidak ada skill relevan yang belum pernah dimuat atau dibaca yang terlewatkan dengan alasan batas satu kali pemuatan itu?

Laporan akhir pekerjaan yang berhubungan dengan repository wajib menyebutkan skill yang dimuat dan diterapkan (atau pernyataan tidak adanya skill relevan sesuai butir 4), beserta hasil verifikasi yang diwajibkan skill tersebut. Jika pemeriksaan atau pemuatan skill tidak dapat dilakukan, laporkan hambatan tersebut secara jujur dan jangan mengklaim pekerjaan sudah sesuai skill.

## Integritas Linter dan Static Analysis

Ketentuan normatif integritas linter berada pada `.agents/rules/integritas_linter.md` dan prosedur diagnosis, audit diff, penanganan suppression lama, serta format laporannya berada pada skill `.agents/skills/global/penanganan-linter/SKILL.md`. Bagian ini hanya merujuk pemilik tersebut dan tidak menyalin isinya.

Linter, analyzer, formatter, dan type checker merupakan alat untuk menjaga kualitas, konsistensi, serta keselamatan kode. Tujuan pekerjaan adalah memperbaiki kode agar memenuhi aturan yang berlaku, bukan mengubah atau menonaktifkan aturan agar pemeriksaan terlihat berhasil.

### 1. Prinsip Wajib

1. Pertahankan seluruh aturan pemeriksaan, tingkat severity, dan cakupan file yang sudah ditetapkan dalam konfigurasi proyek.
2. Perlakukan setiap diagnostic sebagai petunjuk untuk menemukan masalah pada kode. Identifikasi nama tool, rule ID, pesan, lokasi, dan penyebabnya sebelum mengubah implementasi.
3. Perbaiki sumber masalah pada kode dengan pendekatan yang sesuai bahasa, framework, API, dan arsitektur proyek.
4. Pertahankan perilaku aplikasi, kontrak API, keamanan tipe, dan maksud implementasi saat memperbaiki pelanggaran.
5. Jangan menganggap pemeriksaan berhasil hanya karena jumlah diagnostic berkurang. Pastikan masalah benar-benar diselesaikan, bukan disembunyikan.
6. Terapkan prinsip ini pada semua teknologi, termasuk tetapi tidak terbatas pada ESLint, TypeScript, Dart/Flutter Analyzer, Kotlin lint, detekt, SwiftLint, dan pemeriksa statis lainnya. Rincian normatifnya mengikuti `.agents/rules/integritas_linter.md`.

### 2. Urutan Penanganan Pelanggaran dan Larangan Mengakali Linter

Untuk setiap pelanggaran, prosedur diagnosis sampai pelaporannya mengikuti skill `.agents/skills/global/penanganan-linter/SKILL.md`, sedangkan larangan mutlaknya mengikuti `.agents/rules/integritas_linter.md`. Jangan melakukan perubahan konfigurasi sebelum akar masalah pada kode diperiksa. Jangan menebak penyebab hanya dari nama rule atau satu baris pesan error.

### 3. Larangan Mengakali Linter

Dilarang melakukan tindakan yang hanya menyembunyikan pelanggaran atau membuat pemeriksaan tampak lolos, termasuk menghapus rule, melemahkan severity, memperluas ignore/exclude, menambahkan suppression tanpa persetujuan eksplisit pengguna, menghapus pemeriksaan dari pipeline, mengubah konfigurasi untuk menyamarkan masalah kode, atau memakai `any`, cast paksa, penghapusan validasi, dan fallback tidak aman hanya agar diagnostic hilang. Larangan ini berlaku baik untuk perubahan global maupun lokal. Jangan mengganti satu bentuk pengabaian dengan bentuk lain yang memiliki tujuan sama. Rumusan mutlaknya mengikuti `.agents/rules/integritas_linter.md`.

### 4. Pengecualian yang Benar-Benar Diperlukan

Pengecualian bukan solusi pertama dan hanya boleh dipertimbangkan mengikuti syarat bukti serta persetujuan eksplisit pengguna pada `.agents/rules/integritas_linter.md`. Persetujuan untuk memperbaiki kode atau membuat linter lolos tidak dianggap sebagai persetujuan suppression. Setelah disetujui, batasi pengecualian pada cakupan paling sempit, sertakan rule ID dan alasan teknis bila didukung tool, dan catat cara menghapusnya.

Jika pengguna belum menyetujui pengecualian, jangan menerapkannya. Laporkan diagnostic yang belum terselesaikan dan tunggu arahan pengguna.

### 5. Perubahan Konfigurasi Linter, Verifikasi, dan Pelaporan

Perubahan konfigurasi linter hanya boleh dilakukan jika pengguna secara eksplisit memintanya atau menyetujui usulan yang disertai bukti teknis, mengikuti syarat pada `.agents/rules/integritas_linter.md`. Izin untuk memperbaiki kode tidak otomatis berarti izin untuk mengubah standar linter.

Setelah perbaikan, jalankan pemeriksaan yang relevan, pastikan diagnostic awal ditangani pada sumbernya tanpa pelemahan rule, severity, ignore/exclude, atau perintah pemeriksaan, dan audit seluruh diff mengikuti skill `.agents/skills/global/penanganan-linter/SKILL.md`. Sertakan referensi path file dan nomor baris sebagai teks biasa (bukan tautan Markdown) sesuai bagian **Standar Referensi File dan Nomor Baris** di bawah. Laporan minimal mengikuti format pada skill tersebut, termasuk diagnostic yang belum terselesaikan beserta alasannya.

## Standar Referensi File dan Nomor Baris

Setiap kali memberikan penjelasan yang berkaitan dengan source code, AI wajib menyebutkan path file dan nomor baris yang tepat sebagai teks biasa (bukan tautan Markdown yang dapat diklik), agar pengguna dapat menemukan lokasi kode tanpa bergantung pada resolusi tautan yang tidak andal di lingkungan cloudshell/preview editor.

### 1. Format Referensi Wajib

Gunakan teks biasa dengan format berikut:

`path/relatif/file.ext:nomor_baris`

Contoh bentuk yang harus digunakan dalam jawaban:

`modules/wifi/android/WifiScannerModule.kt:128`

`src/services/wifi-scanner.ts:45`

Contoh sintaks generik:

`contoh/file.tsx:50`

Teks yang terlihat boleh berupa nama file dan nomor baris, nama fungsi, atau deskripsi singkat. Wajib menyertakan path file yang benar diikuti tanda titik dua dan nomor baris.

Dilarang menggunakan tautan Markdown `[label](path/file:baris)` untuk referensi lokasi source code, karena resolusi tautan di cloudshell/preview editor tidak andal dan dapat mengarah ke path yang salah.

### 2. Aturan Wajib

1. Tampilkan path dan nomor baris sebagai teks biasa (boleh dalam inline code) untuk setiap referensi lokasi source code.
2. Jangan gunakan tautan Markdown yang dapat diklik untuk referensi lokasi source code.
3. Gunakan path relatif terhadap root repository atau direktori kerja sesi Kilo yang benar-benar menjadi konteks pekerjaan.
4. Ambil nomor baris dari isi file aktual menggunakan pembacaan file atau alat yang menampilkan nomor baris. Jangan menebak atau mengandalkan ingatan.
5. Pastikan referensi mengikuti pola `path/file.ext:nomor_baris`, bukan hanya nama file.
6. Tampilkan referensi tepat di dekat temuan atau penjelasan yang didukungnya.
7. Jika pembahasan melibatkan beberapa file, buat referensi terpisah untuk setiap file dan jelaskan peran masing-masing.
8. Jika file berubah setelah dianalisis, baca ulang atau periksa ulang nomor baris sebelum mengirim jawaban.
9. Jika nomor baris tidak dapat diverifikasi, jangan membuat referensi dengan nomor perkiraan. Sebutkan path yang diketahui dan jelaskan bahwa nomor baris belum dapat dipastikan.
10. Jangan membuat referensi dari path tebakan. Pastikan file benar-benar ada di repository/workspace yang sedang dianalisis.
11. Untuk file dengan path yang mengandung spasi atau karakter khusus, pastikan format tidak merusak referensi. Bila tidak yakin, gunakan referensi path yang dapat diresolusikan dan jelaskan keterbatasannya.

### 3. Penelusuran Alur Antarfile

Jika menjelaskan alur yang melibatkan beberapa lapisan, sertakan referensi pada setiap bagian yang relevan. Contoh:

- Pemicu UI: `src/app/index.tsx:45`
- Pemanggil service: `src/services/wifi-scanner.ts:20`
- Implementasi native: `modules/wifi/android/WifiScannerModule.kt:128`

Jangan menyimpulkan hubungan pemanggilan hanya berdasarkan nama file. Baca implementasi dan pastikan alur tersebut benar-benar terhubung.

### 4. Format Rentang Baris

Jika penjelasan mencakup beberapa baris, tampilkan rentang pada label referensi, tetapi arahkan ke baris awal yang telah diverifikasi. Contoh:

`modules/wifi/android/WifiScannerModule.kt:128–145`

Dengan demikian, buka file pada baris awal bagian yang dibahas. Jangan menganggap referensi akan memilih seluruh rentang kecuali editor memang mendukungnya.

### 5. Jika Referensi Tidak Bisa Dibuka

- Periksa apakah path relatif dihitung dari root repository/direktori sesi yang benar.
- Pada workspace multi-repository, pastikan path mengarah ke repository yang sedang dikerjakan, bukan root workspace induk yang berbeda.
- Pastikan file tersebut benar-benar tersedia dan tidak berada di luar cakupan workspace.
- Jika path relatif tidak dapat diresolusikan atau ambigu, periksa direktori kerja sesi. Gunakan path absolut hanya jika diperlukan dan sesuai dukungan editor.
- Jangan menyatakan referensi pasti dapat dibuka apabila path belum berhasil diresolusikan.
- Tetap berikan alasan kegagalan dan jangan mengganti nomor baris terverifikasi dengan perkiraan.

## Checklist Sebelum Bekerja

- [ ] Folder `.agents/` pada repository/workspace aktif sudah diperiksa; seluruh aturan yang tersedia sudah dibaca, atau keterbatasannya sudah dicatat.
- [ ] Baca semua aturan yang ada.
- [ ] Indeks skill di `.agents/rules/skill_index/` dan daftar `available_skills` sudah diperiksa; skill relevan sudah dimuat penuh (atau dinyatakan tidak ada yang cocok) sebelum analisis/pengeditan dimulai, sesuai bagian **Wajib Skills-First**.
- [ ] Konteks proyek sudah dipahami sebelum melakukan pekerjaan.
