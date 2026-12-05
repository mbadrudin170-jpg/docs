---
description: Inventarisasi seluruh skill yang tersedia, identifikasi semua yang relevan, lalu muat dan verifikasi isinya sebelum pekerjaan dilanjutkan.
agent: code
---

# Muat Semua Skill yang Relevan

## Tujuan

Memastikan setiap skill yang berhubungan dengan tugas aktif benar-benar dimuat dan instruksinya diterapkan sebelum agent menjawab, menganalisis, atau mengerjakan tugas tersebut.

**Ini adalah prosedur wajib, bukan saran. Jangan mengandalkan pemilihan skill otomatis Kilo saja. Jangan berhenti setelah menemukan satu skill. Jangan melewatkan skill yang relevan hanya karena deskripsinya tidak memakai kata yang sama dengan permintaan pengguna.**

Kilo menemukan skill melalui metadata `name` dan `description`, lalu agent memutuskan sendiri berdasarkan kecocokan deskripsi. Karena pemilihan otomatis tersebut dapat melewatkan skill yang relevan, command ini mewajibkan inventarisasi, pemeriksaan kandidat, pemanggilan skill secara eksplisit, dan audit akhir.

## Ketentuan Mutlak

1. Jalankan seluruh prosedur dalam command ini sebelum melanjutkan pekerjaan utama.
2. Periksa semua sumber skill yang dapat diakses pada sesi dan workspace aktif, bukan hanya satu indeks atau satu folder.
3. Periksa semua skill yang berpotensi relevan. Jika masih ragu apakah sebuah skill relevan, periksa isi `SKILL.md` terlebih dahulu; jangan langsung mengabaikannya.
4. Muat setiap skill relevan satu per satu menggunakan tool `skill` dengan nama skill yang tepat, apabila tool tersebut tersedia.
5. Jika tool `skill` gagal atau tidak tersedia, baca seluruh file `SKILL.md` secara langsung melalui tool `read`/`Read`, lalu gunakan `cat` atau `sed` sebagai fallback terakhir.
6. Baca dependensi, referensi, dan file pendukung yang diwajibkan oleh skill yang telah dimuat.
7. Jangan lanjut ke pekerjaan utama selama masih ada skill relevan yang belum dimuat atau belum dapat dipastikan statusnya.
8. Jangan mengarang bahwa skill sudah dimuat. Status berhasil hanya boleh diberikan setelah isi lengkap skill benar-benar masuk ke konteks melalui tool `skill` atau telah dibaca lengkap melalui fallback.
9. Jika ada skill relevan yang tidak dapat diakses, jangan diam-diam melewatinya. Laporkan sebagai hambatan dan tandai hasil pemuatan sebagai **Sebagian** atau **Gagal**.
10. Jangan membatasi jumlah skill yang dimuat dengan memilih hanya satu skill utama. Muat semua skill yang relevan, termasuk skill global, skill teknologi, skill khusus fitur, dan skill pendukung.

## Prosedur Wajib

### 1. Tetapkan konteks tugas dan workspace

Sebelum mencari skill:

1. Ringkas maksud permintaan pengguna tanpa mengubah ruang lingkupnya.
2. Tentukan apakah tugas berhubungan dengan repository/proyek atau merupakan pertanyaan umum.
3. Jika berhubungan dengan proyek, identifikasi root workspace aktif dan root repository yang benar-benar dikerjakan. Jangan menganggap keduanya selalu sama.
4. Baca instruksi yang berlaku, termasuk `.agents.md` jika tersedia, `AGENTS.md`, `README.md`, `MEMORI.md`/`MEMORI.md` proyek jika tersedia, serta aturan yang diwajibkan oleh instruksi workspace.
5. Periksa konfigurasi Kilo yang berlaku (`.kilo/kilo.jsonc`, konfigurasi workspace, dan konfigurasi global yang dapat diakses) untuk mengetahui lokasi skill tambahan.
6. Identifikasi bahasa, framework, SDK, platform, arsitektur, area kode, dan jenis pekerjaan yang benar-benar terlibat. Verifikasi dari manifest/konfigurasi/source bila informasi tersebut penting; jangan menebak dari nama repository.
7. Jika proyek memakai Git submodule, identifikasi submodule yang relevan dan SHA yang dipatok repository induk. Gunakan versi yang dipatok tersebut saat membaca konteks proyek.

Jika tugas tidak berhubungan dengan proyek, jangan memaksakan pembacaan seluruh dokumentasi proyek. Tetap lakukan inventarisasi skill berdasarkan topik tugas.

### 2. Inventarisasi seluruh sumber skill

Periksa sumber-sumber berikut selama dapat diakses:

**A. Skill yang dikenali oleh sesi Kilo**

- Daftar skill dan metadata yang ditampilkan kepada agent pada sesi aktif.
- Skill bawaan Kilo atau skill dari integrasi/plugin yang benar-benar diekspos sebagai skill pada sesi aktif.
- Jangan menyamakan tool, MCP server, atau plugin biasa dengan skill jika tidak ada mekanisme/metadata skill yang dapat diverifikasi.

**B. Skill di workspace dan repository**

- `.kilo/skills/`
- `.agents/skills/`
- `.claude/skills/` jika kompatibilitas Claude diaktifkan.
- Lokasi lain yang ditetapkan melalui `skills.paths` pada konfigurasi Kilo.
- Target sebenarnya dari symlink yang menunjuk ke direktori skill.

**C. Skill global**

- `~/.kilo/skills/`
- Lokasi global lain yang tercantum pada konfigurasi aktif atau benar-benar dideteksi oleh Kilo.
- Jangan mengarang lokasi global yang tidak ada pada konfigurasi/lingkungan.

**D. Indeks dan konfigurasi**

- Semua file indeks skill yang berlaku, misalnya `.agents/rules/skill_index/*.md`.
- Konfigurasi `skills.paths` dan `skills.urls` dari konfigurasi proyek maupun global yang dapat diakses.
- Daftar atau metadata skill yang tersedia dari mekanisme Kilo/plugin yang aktif.

Untuk skill jarak jauh (`skills.urls`), gunakan metadata yang benar-benar tersedia pada sesi atau manifest yang dapat diakses. Jangan mengklaim isi skill jarak jauh telah dimuat hanya karena URL-nya tercantum.

#### Cara inventarisasi

1. Daftar semua file `SKILL.md` dari setiap direktori skill yang terdeteksi.
2. Gunakan pencarian rekursif dan sertakan direktori tersembunyi. Ikuti symlink ke target yang valid tanpa membuat siklus atau membaca direktori yang tidak terkait.
3. Jangan hanya mengandalkan indeks. Indeks dapat tertinggal, tidak lengkap, atau belum mencatat skill baru.
4. Bandingkan hasil filesystem dengan indeks, konfigurasi, dan daftar skill sesi Kilo.
5. Catat skill yang hanya muncul di salah satu sumber, path yang rusak, symlink putus, duplikasi nama, serta direktori yang tidak dapat diakses.
6. Hindari direktori noise seperti `.git`, `node_modules`, cache, dan folder hasil build, kecuali ada alasan khusus untuk memeriksanya.
7. Jangan menghentikan inventarisasi setelah menemukan skill pertama atau setelah satu direktori selesai diperiksa.

Jika `rg` tidak tersedia, gagal, atau tidak dapat mengikuti symlink yang diperlukan, gunakan `find`, `grep`, `grep -r`, `glob`, atau pembacaan direktori lain yang tersedia. Jangan biarkan kegagalan satu tool menghentikan pencarian.

### 3. Periksa metadata seluruh skill

Untuk setiap skill yang ditemukan:

1. Catat nama skill, deskripsi, path `SKILL.md`, sumber/lokasi, dan apakah skill dikenali oleh sesi Kilo.
2. Baca YAML frontmatter untuk memperoleh `name` dan `description`. Jangan menyimpulkan relevansi dari nama folder saja.
3. Cocokkan nama pada indeks dengan `name` di frontmatter dan direktori sebenarnya. Catat ketidaksesuaian; jangan mengubah file pada command ini.
4. Periksa apakah ada beberapa skill bernama sama. Identifikasi versi yang benar-benar diprioritaskan/dimuat oleh Kilo dan jangan mencampur isi dua versi.
5. Jika deskripsi kosong, terlalu umum, atau tidak cukup menjelaskan cakupan, baca isi `SKILL.md` untuk memahami kegunaannya sebelum memutuskan relevansi.

**Jangan menjadikan deskripsi sebagai satu-satunya dasar untuk menolak kandidat.** Deskripsi hanya petunjuk awal; isi skill dan konteks tugas tetap harus diperiksa jika hubungannya belum jelas.

### 4. Tentukan semua skill yang relevan

Analisis tugas dari beberapa dimensi berikut. Satu tugas dapat memerlukan beberapa skill sekaligus.

| Dimensi              | Hal yang wajib dicocokkan                                                                                                              |
| -------------------- | -------------------------------------------------------------------------------------------------------------------------------------- |
| Tujuan langsung      | Fitur, masalah, pertanyaan, atau hasil utama yang diminta pengguna.                                                                    |
| Jenis pekerjaan      | Analisis, debugging, pengembangan, desain arsitektur, refactoring, testing, riset, dokumentasi, konfigurasi, audit, atau pemeliharaan. |
| Teknologi            | Bahasa, framework, SDK, platform, package, API, database, native module, tooling, dan layanan yang benar-benar digunakan.              |
| Lapisan implementasi | UI, state, navigasi, service, data, jaringan, backend, native, build, keamanan, dan integrasi yang terdampak.                          |
| Aturan lintas proyek | Skill global tentang workflow, memori, Git/submodule, logging, kualitas, keamanan, atau aturan lain yang memang berlaku.               |
| Prosedur pendukung   | Skill yang diperlukan agar investigasi, verifikasi, atau langkah pendukung dilakukan dengan benar.                                     |
| Dependensi skill     | Skill lain yang secara eksplisit diwajibkan atau dirujuk oleh skill yang kandidatnya sudah dipilih.                                    |

Gunakan aturan seleksi berikut:

- **Wajib dimuat:** skill yang menangani tujuan utama, teknologi yang digunakan, area implementasi yang terdampak, atau prosedur yang diwajibkan aturan proyek.
- **Muat sebagai pendukung:** skill yang diperlukan agar investigasi, verifikasi, atau langkah pendukung dilakukan dengan benar.
- **Periksa lebih lanjut:** skill dengan hubungan yang mungkin, tetapi belum dapat dipastikan hanya dari metadata. Baca isi `SKILL.md` sebelum mengambil keputusan.
- **Tidak relevan:** hanya jika setelah pemeriksaan, skill terbukti tidak berhubungan dengan tujuan, teknologi, area, aturan, prosedur, maupun dependensi tugas.

Jangan menggunakan batasan "harus cocok persis" atau "hanya satu skill terbaik". Gunakan pencocokan makna, sinonim, nama API, istilah teknis, dan hubungan antar-lapisan.

Contoh: tugas debugging integrasi modul native Expo dapat memerlukan skill debugging, Expo Modules API, Kotlin/Android, penanganan error/data, dan observabilitas sekaligus apabila skill-skill tersebut tersedia dan cakupannya berhubungan. Jangan hanya memuat skill yang namanya mengandung kata "Expo".

### 5. Buat daftar kandidat sebelum memuat

Sebelum memanggil tool `skill`, buat daftar kandidat internal dengan kolom:

- Nama skill.
- Path sumber.
- Dimensi tugas yang cocok.
- Alasan relevansi.
- Keputusan: wajib dimuat, pendukung, perlu pemeriksaan isi, atau tidak relevan.

Lakukan pemeriksaan dua tahap:

**Tahap pertama — cakupan langsung**

Temukan semua skill yang menangani topik utama, framework/teknologi, area implementasi, dan aturan wajib.

**Tahap kedua — cakupan pendukung dan pemeriksaan terlewat**

Telusuri ulang seluruh inventaris untuk mencari skill global, skill lintas teknologi, skill prosedural, dan skill dengan deskripsi yang tidak eksplisit tetapi mungkin memengaruhi ketepatan pekerjaan.

Setiap kandidat yang belum jelas harus diperiksa isi lengkapnya sebelum dikeluarkan. Jangan langsung menyimpulkan "tidak relevan" hanya karena tidak ada kata kunci yang sama.

### 6. Muat semua skill yang dipilih secara eksplisit

Untuk setiap skill berstatus **Wajib dimuat** atau **Muat sebagai pendukung**:

1. Panggil tool `skill` menggunakan nama skill yang tepat sebagaimana dikenali Kilo.
2. Lakukan pemanggilan untuk setiap skill yang relevan; jangan berharap Kilo otomatis memuat sisanya setelah satu pemanggilan berhasil.
3. Pastikan output tool berisi isi instruksi skill, bukan hanya nama atau metadata.
4. Baca dan terapkan seluruh isi skill. Jangan hanya membaca ringkasan, judul, atau bagian yang tampak cocok.
5. Jangan lanjut ke tugas utama sebelum semua skill pada daftar relevan selesai diproses.

Jangan mengarang sintaks/parameter tool. Ikuti antarmuka tool `skill` yang benar-benar tersedia pada sesi aktif.

### 7. Fallback jika tool `skill` gagal

Kegagalan tool bukan bukti bahwa file skill tidak ada atau tidak bisa dibaca.

1. Catat nama skill, error tool, dan waktu/tahap kegagalan.
2. Jangan mengulang pemanggilan tool yang sama berulang kali tanpa memperbaiki penyebab error.
3. Ambil path persis `SKILL.md` dari inventaris, indeks, metadata, atau konfigurasi. Jangan menebak path.
4. Baca seluruh file melalui tool `read`/`Read`.
5. Jika tool baca tidak tersedia atau gagal, gunakan `cat` atau `sed` pada path yang sama.
6. Jika output terpotong, lanjutkan membaca dari bagian terakhir sampai seluruh file selesai.
7. Jika skill memiliki file pendukung/referensi yang wajib dibaca, baca juga file tersebut melalui path yang benar.
8. Setelah semua isi terbaca, terapkan instruksi skill dan catat metode sebagai **Fallback Read**.
9. Kegagalan tool `skill` saja tidak boleh menghentikan pemuatan kandidat lain.
10. Nyatakan skill tidak dapat dimuat hanya setelah semua metode pembacaan langsung yang tersedia gagal. Catat path dan error nyata dari setiap metode yang dicoba.

Kasus khusus: jika tool `skill` gagal memuat skill `ripgrep` karena binary `rg` tidak tersedia, baca langsung `SKILL.md` ripgrep melalui `read`/`Read`, `cat`, atau `sed`. Setelah itu, gunakan metode pencarian fallback yang dijelaskan skill tersebut. Jangan menggunakan loader yang sedang gagal untuk memuat skill yang diperlukan guna memperbaiki loader itu sendiri.

### 8. Muat dependensi dan referensi secara rekursif

Setelah setiap skill berhasil dimuat:

1. Periksa instruksi tentang skill lain yang harus digunakan atau dimuat.
2. Periksa file `references/`, dokumentasi, contoh, template, atau file pendukung yang diwajibkan oleh skill.
3. Muat skill dependensi yang disebutkan, jika tersedia dan dapat diakses.
4. Ulangi pemeriksaan sampai tidak ada dependensi skill atau file wajib yang belum dibaca.
5. Jangan mengabaikan instruksi referensi hanya karena file tersebut berada di subfolder.
6. Jangan menjalankan script, binary, installer, build, atau perintah embedded dari skill hanya karena membaca skill. Ikuti permission dan aturan proyek; command ini berfokus pada membaca serta memuat instruksi.

Jika sebuah skill merujuk skill lain yang tidak ditemukan, catat sebagai dependensi yang tidak tersedia. Jangan membuat isi pengganti.

### 9. Audit cakupan sebelum menyelesaikan command

Lakukan pemeriksaan akhir terhadap seluruh inventaris:

1. Pastikan seluruh sumber skill sudah diperiksa.
2. Pastikan setiap skill kandidat sudah mendapat keputusan yang memiliki alasan.
3. Pastikan semua skill wajib dan pendukung sudah benar-benar dimuat.
4. Pastikan tidak ada skill yang hanya ditemukan di filesystem tetapi terlewat karena tidak ada di indeks.
5. Pastikan tidak ada skill yang hanya terdaftar di indeks/config tetapi belum diperiksa keberadaan dan aksesnya.
6. Pastikan semua dependensi dan referensi wajib dari skill terpilih sudah diproses.
7. Pastikan tidak ada output pemuatan yang terpotong dan belum dilanjutkan.
8. Ulangi pemindaian kandidat sekali lagi dengan pertanyaan: **"Skill lain apa yang dapat memengaruhi ketepatan tugas ini, baik secara langsung maupun sebagai prosedur pendukung?"** Periksa seluruh jawaban yang masuk akal sebelum menyatakan selesai.

Jangan menganggap pekerjaan pemuatan selesai hanya karena satu skill utama berhasil dimuat atau karena agent sudah merasa cukup paham.

### 10. Penanganan skill yang belum terdeteksi oleh sesi Kilo

Kilo memindai metadata skill ketika sesi dimulai/diinisialisasi. Skill baru atau perubahan lokasi skill mungkin belum dikenali oleh sesi yang sedang berjalan.

Jika file `SKILL.md` ditemukan tetapi nama skill tidak muncul pada daftar skill sesi:

1. Pastikan file berada pada lokasi skill yang didukung atau terdaftar di `skills.paths`.
2. Periksa struktur: `SKILL.md` harus berada langsung di dalam direktori skill yang benar.
3. Periksa frontmatter `name` dan `description` serta konsistensi nama direktori.
4. Periksa apakah lokasi tambahan memerlukan konfigurasi global, bukan hanya konfigurasi proyek.
5. Jika fitur tersedia pada versi Kilo aktif, minta pengguna menjalankan `/reload` atau memulai sesi baru agar metadata dipindai ulang. Jangan mengklaim skill sudah terdaftar di runtime sebelum diverifikasi.
6. Sementara itu, jika file dapat dibaca, gunakan fallback baca langsung dan terapkan instruksinya. Catat bahwa skill dibaca langsung tetapi belum terverifikasi terdaftar pada runtime.

Jangan mengubah `kilo.jsonc`, symlink, permission, atau direktori skill dalam command ini. Laporkan konfigurasi yang perlu diperbaiki dan biarkan perubahan tersebut menunggu instruksi pengguna.

### 11. Aturan pengeditan file pada pekerjaan lanjutan

Command `/muat_skill` sendiri bersifat baca-saja: jangan mengedit file apa pun ketika menjalankan command ini. Namun, setelah pemuatan skill selesai, jika pengguna memang meminta atau mengizinkan pekerjaan lanjutan yang mengubah file, **Python wajib digunakan untuk mengedit file teks**.

Ketentuan pengeditan:

1. Gunakan `python3` melalui terminal untuk melakukan perubahan file teks. Jangan menggunakan tool `Edit`/editor patch, `sed -i`, `perl -pi`, atau penggantian manual lain sebagai metode penulisan file.
2. Baca file target terlebih dahulu dan pahami bagian yang akan diubah. Jangan mengedit berdasarkan potongan yang belum diverifikasi.
3. Buat skrip Python terarah menggunakan `pathlib` dan operasi teks yang sesuai. Untuk perubahan kecil, gunakan pencarian dan penggantian pada teks yang spesifik; jangan menulis ulang seluruh file jika hanya satu bagian yang perlu diubah.
4. Sebelum mengganti teks, validasi bahwa teks target ditemukan dengan jumlah kemunculan yang diharapkan. Hentikan skrip jika target tidak ditemukan atau jumlah kemunculannya tidak sesuai; jangan melakukan penggantian yang terlalu luas.
5. Pertahankan encoding, newline, indentasi, urutan, komentar, dan format file yang sudah ada sejauh mungkin. Hindari serialisasi ulang seluruh JSON/YAML/Markdown jika perubahan terarah lebih aman dan tidak mengubah format yang tidak terkait.
6. Jika perubahan melibatkan beberapa bagian, lakukan dalam satu skrip Python yang jelas dan terkontrol. Jangan membuat skrip yang menghapus atau mengganti isi file tanpa validasi kondisi awal.
7. Setelah menulis, baca ulang bagian yang berubah dan jalankan `git diff --check` serta `git diff -- <path>` untuk memverifikasi hasil. Pastikan hanya perubahan yang diminta yang muncul.
8. Jika skrip gagal, jangan menganggap file berhasil diubah. Periksa kondisi file, perbaiki penyebab, lalu ulangi secara aman.
9. Jangan menggunakan Python untuk mengedit file biner, artefak hasil generate, atau lockfile yang seharusnya dikelola package manager. Gunakan tool khusus yang sesuai untuk jenis file tersebut.
10. Aturan ini tidak memberikan izin untuk mengubah file. Tetap patuhi permintaan pengguna, batasan command, permission agent, dan aturan proyek sebelum melakukan pengeditan.

Jika lingkungan tidak menyediakan `python3` atau skrip Python tidak dapat dijalankan, jangan diam-diam beralih ke metode pengeditan lain. Laporkan hambatan dan minta arahan sebelum menggunakan alternatif.

### 12. Format laporan wajib

Setelah pemuatan dan audit selesai, tampilkan laporan berikut secara ringkas tetapi lengkap.

**Konteks tugas**

- Tujuan dan jenis pekerjaan.
- Teknologi/framework/area yang terlibat.
- Root repository/workspace, jika relevan.

**Cakupan inventaris**

- Sumber skill yang diperiksa.
- Jumlah `SKILL.md`/metadata yang ditemukan.
- Skill yang ditemukan melalui indeks, konfigurasi, filesystem, dan runtime Kilo.
- Path, symlink, duplikasi, atau sumber yang tidak dapat diakses.

**Skill berhasil dimuat**

Untuk setiap skill, tampilkan:

- Nama skill.
- Path `SKILL.md`.
- Alasan relevan dengan tugas.
- Metode: `Skill Tool` atau `Fallback Read`.
- Dependensi/referensi yang ikut dimuat jika ada.

**Skill tidak dimuat**

- Nama dan path skill.
- Alasan tidak relevan yang telah diverifikasi, atau alasan kegagalan akses.
- Untuk skill yang berpotensi relevan tetapi gagal diakses, tandai sebagai hambatan, bukan sebagai "tidak relevan".

**Status akhir**

- **Lengkap:** semua skill relevan dan dependensi yang dapat diakses telah dimuat; tidak ada kandidat relevan yang tertinggal.
- **Sebagian:** ada skill relevan/berpotensi relevan yang belum dapat dimuat, runtime belum mengenali skill, atau sumber belum dapat diperiksa.
- **Gagal:** sumber skill utama tidak dapat diinventarisasi atau konteks minimum tidak dapat diperiksa sehingga relevansi tidak dapat dinilai.

Jangan menyatakan status **Lengkap** jika masih ada skill relevan yang belum dibaca, dependensi yang belum diperiksa, atau sumber yang belum dapat diaudit.
