---
name: panduan-pembuatan-command
description: Gunakan saat membuat, memperbarui, meninjau, atau mengoptimalkan command Kilo Code berbentuk file Markdown yang dijalankan melalui slash command, termasuk penentuan cakupan, frontmatter, alur, permission, dan verifikasi.
---

# Panduan Pembuatan Command Kilo Code

## Tujuan

Menstandarkan pembuatan dan pemeliharaan command Kilo Code agar setiap command memiliki tujuan yang jelas, instruksi operasional, cakupan yang tepat, batas tindakan yang aman, dan hasil yang dapat diverifikasi.

Command Kilo Code adalah file Markdown yang berisi instruksi untuk menjalankan pekerjaan berulang ketika pengguna memanggilnya melalui slash command, misalnya `/nama-command`. Pada dokumentasi Kilo, fitur ini juga disebut _workflow_.

## Bedakan Command, Skill, dan Rules

Pilih mekanisme berdasarkan cara instruksi harus dijalankan:

| Mekanisme   | Fungsi                                                                                       | Kapan digunakan                                                                                    |
| ----------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------- |
| **Command** | Alur kerja yang dijalankan secara eksplisit melalui slash command.                           | Pekerjaan berulang yang perlu dimulai pengguna, misalnya memeriksa perubahan atau membuat laporan. |
| **Skill**   | Pengetahuan dan prosedur yang dipilih agent berdasarkan kecocokan topik dan deskripsi skill. | Keahlian atau panduan yang perlu diterapkan ketika tugas terkait muncul.                           |
| **Rules**   | Ketentuan yang berlaku secara terus-menerus pada cakupannya.                                 | Batasan, konvensi, dan kewajiban yang harus dipatuhi setiap kali konteks terkait aktif.            |

Jangan membuat command jika kebutuhan sebenarnya hanya berupa pengetahuan yang lebih tepat disimpan sebagai skill atau kewajiban yang seharusnya menjadi rules. Jangan pula membuat command untuk setiap permintaan satu kali yang tidak memiliki manfaat penggunaan ulang.

## Lokasi dan Cara Pemanggilan

Dokumentasi Kilo saat ini menjelaskan dua lokasi utama:

| Cakupan                        | Lokasi                          |
| ------------------------------ | ------------------------------- |
| Global, tersedia lintas proyek | `~/.config/kilo/commands/`      |
| Khusus proyek                  | `<root-proyek>/.kilo/commands/` |

Untuk repository docs ini, command proyek disimpan di `.kilo/commands/`.

Ketentuan:

1. Satu command disimpan sebagai satu file Markdown berekstensi `.md`.
2. Nama file tanpa ekstensi menjadi nama slash command. Contoh: `.kilo/commands/cek_perubahan.md` dipanggil dengan `/cek_perubahan`.
3. Gunakan pola penamaan yang konsisten dengan repository target. Di repository docs ini, pertahankan gaya nama command yang sudah ada; jangan menyamakan aturan nama file command dengan aturan `kebab-case` untuk folder skill.
4. Command dapat memiliki YAML frontmatter, tetapi frontmatter bersifat opsional.
5. Command tidak perlu didaftarkan ke `skill_index`. Indeks tersebut hanya untuk skill. Perbarui README atau dokumentasi daftar command jika repository memang memelihara daftar command secara manual.

Jangan menganggap lokasi global dan lokasi proyek saling menggantikan. Pilih lokasi sesuai siapa yang perlu menggunakan command dan apakah perilakunya bergantung pada satu repository.

## Frontmatter Command

Jika metadata command diperlukan, letakkan YAML frontmatter di awal file:

```yaml
---
description: Periksa perubahan repository dan laporkan temuan.
agent: code
---
```

Dokumentasi resmi Kilo saat ini mencantumkan field berikut:

| Field         | Fungsi                                                                                            |
| ------------- | ------------------------------------------------------------------------------------------------- |
| `description` | Deskripsi yang ditampilkan pada pemilih command.                                                  |
| `agent`       | Agent yang menjalankan command. Gunakan hanya nama agent yang benar-benar tersedia.               |
| `model`       | Penggantian model khusus untuk command. Gunakan hanya ID model yang valid pada konfigurasi aktif. |
| `subtask`     | Jika bernilai `true`, command dijalankan sebagai sesi sub-agent.                                  |

Aturan metadata:

- Gunakan `description` yang singkat, spesifik, dan menjelaskan pekerjaan command.
- Jangan menambahkan field `name`; nama command berasal dari nama file.
- Jangan menebak nama agent atau ID model.
- Jangan menambahkan field frontmatter yang belum didukung versi Kilo yang digunakan. Periksa dokumentasi resmi terbaru sebelum memakai metadata tambahan.
- Jika metadata tidak memberi manfaat nyata, cukup gunakan isi Markdown tanpa frontmatter.
- Pastikan pembatas YAML `---` lengkap dan sintaksnya valid.

## Prinsip Merancang Isi Command

### 1. Satu tujuan utama yang jelas

Tuliskan hasil akhir yang harus dicapai command. Jika command memiliki beberapa tahap, pastikan seluruh tahap mendukung satu tujuan yang sama.

Hindari instruksi yang hanya berbunyi "periksa semuanya" tanpa mendefinisikan objek, ruang lingkup, dan bukti yang harus dikumpulkan.

### 2. Konteks harus ditemukan, bukan diasumsikan

Sebelum menjalankan prosedur, arahkan agent untuk memeriksa konteks yang benar-benar diperlukan, misalnya:

- Root workspace dan repository aktif.
- Struktur serta file yang berkaitan dengan tugas.
- README, instruksi agent, rules, skill, dan memori yang berlaku.
- Branch Git dan status working tree jika pekerjaan melibatkan Git.
- Versi teknologi, konfigurasi, dan dependency jika berpengaruh terhadap tugas.
- Konfigurasi Kilo dan ketersediaan tool jika command membutuhkannya.

Jangan menyalin daftar pemeriksaan panjang yang tidak relevan untuk command sederhana. Gunakan instruksi proyek yang benar-benar berlaku. Jika repository tidak memiliki branch `master`, gunakan `main` sesuai kebijakan workspace pengguna; jangan menganggap branch tersebut ada tanpa memeriksanya.

### 3. Tulis prosedur yang dapat dilaksanakan

Gunakan langkah bernomor dengan kata kerja operasional, misalnya:

1. Identifikasi target.
2. Baca file dan aturan terkait.
3. Cari implementasi atau data yang relevan.
4. Analisis bukti.
5. Lakukan tindakan sesuai ruang lingkup command.
6. Verifikasi hasil.
7. Laporkan temuan dan keterbatasan.

Pisahkan kewajiban, rekomendasi, dan pilihan. Sebutkan file, objek, atau kondisi secara spesifik jika sudah diketahui. Untuk command global, temukan lokasi dan struktur melalui pemeriksaan aktual; jangan mengunci prosedur pada framework atau struktur satu proyek.

### 4. Definisikan batas tindakan dan efek samping

Nyatakan dengan tegas tindakan yang boleh dan tidak boleh dilakukan oleh command.

- Bedakan command baca-saja dari command yang mengubah file, konfigurasi, dependency, atau repository.
- Jangan menambahkan commit, push, merge, deploy, build, penghapusan, atau tindakan eksternal ke command jika tindakan tersebut bukan bagian dari tujuan yang diminta.
- Untuk tindakan destruktif atau sulit dibatalkan, tetapkan cara memeriksa target terlebih dahulu. Gunakan dry-run atau daftar target jika tersedia.
- Jangan menganggap pemanggilan slash command sebagai izin untuk melanggar aturan repository, batas mode agent, atau permission tool.
- Bila tindakan membutuhkan persetujuan, ikuti mekanisme persetujuan Kilo. Jangan menyiasati permission dengan cara lain.
- Hormati instruksi pengguna yang lebih spesifik dan aturan dengan prioritas lebih tinggi. Jika ada konflik yang nyata, hentikan bagian yang berkonflik dan laporkan.

Jangan membuat larangan mutlak yang tidak diperlukan. Bila command memang dirancang untuk melakukan perubahan, tuliskan perubahan yang diizinkan, ruang lingkupnya, serta cara verifikasinya.

### 5. Rancang penanganan kegagalan

Jelaskan tindakan ketika:

- File, direktori, repository, atau konfigurasi tidak ditemukan.
- Tool, command terminal, atau permission tidak tersedia.
- Informasi tidak lengkap atau sumber saling bertentangan.
- Operasi gagal, menghasilkan sebagian perubahan, atau berhenti di tengah proses.
- Target ambigu atau terdapat perubahan pengguna yang belum disimpan.

Agent harus melaporkan hambatan sebenarnya. Jangan mengganti kegagalan dengan asumsi, jangan mengulang tindakan yang berisiko tanpa memeriksa keadaan terakhir, dan jangan menyatakan berhasil sebelum hasil diverifikasi.

### 6. Tetapkan format laporan

Gunakan keluaran yang membantu pengguna mengambil keputusan atau melanjutkan pekerjaan, misalnya:

- Ringkasan hasil.
- File atau komponen yang diperiksa/diubah.
- Temuan beserta bukti dan lokasi.
- Tindakan yang benar-benar dilakukan.
- Hasil verifikasi.
- Batasan atau pekerjaan yang belum selesai.

Sesuaikan laporan dengan kompleksitas command. Jangan memaksakan format panjang untuk tugas sederhana.

## Struktur Isi yang Dianjurkan

Gunakan susunan berikut sebagai pola, bukan template wajib untuk semua command:

```markdown
---
description: Deskripsi singkat tujuan command.
agent: code
---

# Judul Command

## Tujuan

Hasil utama yang harus dicapai.

## Cakupan

Repository, file, komponen, atau jenis pekerjaan yang ditangani.

## Prasyarat

Konteks dan kondisi yang perlu diperiksa.

## Langkah Kerja

Urutan tindakan yang harus dilakukan agent.

## Batas Tindakan

Perubahan yang diizinkan, dilarang, atau memerlukan persetujuan.

## Penanganan Kegagalan

Tindakan ketika informasi atau tool tidak tersedia.

## Verifikasi

Bukti untuk memastikan hasil benar.

## Laporan

Informasi yang harus disampaikan kepada pengguna.
```

Hapus bagian yang tidak relevan dan tambahkan bagian khusus hanya jika diperlukan oleh tujuan command.

## Pemilihan Cakupan Global atau Proyek

### Command global

Gunakan lokasi global jika command dapat dipakai lintas repository tanpa bergantung pada struktur atau konfigurasi khusus satu proyek.

- Identifikasi teknologi dan struktur proyek saat command dijalankan.
- Hindari path repository yang ditulis secara permanen.
- Jangan mengasumsikan seluruh proyek menggunakan Flutter, React Native Expo, atau teknologi tertentu.
- Sediakan fallback jika tool atau file yang dibutuhkan tidak tersedia.

### Command khusus proyek

Gunakan `.kilo/commands/` di repository proyek jika prosedur bergantung pada struktur, aturan, dependency, atau workflow proyek tersebut.

- Sebutkan path yang benar-benar ada dan telah diperiksa.
- Ikuti README, AGENTS.md, rules, skill, serta konfigurasi proyek.
- Jangan menggeneralisasi aturan satu proyek menjadi aturan global.
- Perbarui dokumentasi repository yang mencatat daftar command jika ada.

## Symlink, Permission, dan Ketersediaan Tool

Jika `.kilo/commands/` merupakan symlink ke direktori di luar repository, dokumentasi Kilo mensyaratkan sumber Markdown eksternal tersebut diizinkan melalui konfigurasi global `~/.config/kilo/kilo.jsonc` pada `permission.markdown_source`, dengan pola path yang tepat.

Perhatikan ketentuan berikut:

1. Konfigurasi proyek tidak dapat memberikan izin `markdown_source` untuk sumber eksternal.
2. File command eksternal tetap diperlakukan sebagai sumber yang tidak tepercaya.
3. Substitusi `{env:...}` diblokir untuk file eksternal dan `{file:...}` tetap dibatasi pada proyek.
4. Jangan mengubah permission global secara otomatis. Periksa konfigurasi dan minta persetujuan pengguna sebelum melakukan perubahan yang memperluas akses.
5. Instruksi Markdown tidak membuat tool menjadi tersedia dan tidak dapat mengatasi permission yang ditolak.
6. Periksa tool pada sesi/agent aktif. Jika tool yang diperlukan tidak tersedia, hentikan langkah yang bergantung padanya dan laporkan alternatif yang benar-benar didukung.

## Langkah Pembuatan atau Pembaruan Command

1. **Pahami permintaan.** Tetapkan pekerjaan berulang yang ingin diotomatisasi, pemicu, hasil akhir, dan apakah pengguna meminta command baru atau revisi command lama.
2. **Identifikasi repository dan cakupan.** Periksa root aktif, aturan yang berlaku, serta apakah command harus global atau khusus proyek.
3. **Periksa command yang sudah ada.** Cari nama, tujuan, frontmatter, dan isi command terkait pada direktori global maupun proyek yang dapat diakses.
4. **Hindari duplikasi.** Perbarui command yang sudah memiliki tujuan sama jika itu lebih tepat. Jangan membuat command kedua dengan perilaku hampir sama tanpa alasan yang jelas.
5. **Periksa referensi.** Baca skill dan dokumentasi yang mengatur domain command. Verifikasi kemampuan Kilo melalui dokumentasi resmi bila menyangkut format, metadata, lokasi, permission, atau fitur yang dapat berubah.
6. **Susun isi.** Tentukan tujuan, cakupan, prasyarat, langkah, batas tindakan, fallback, dan format laporan.
7. **Tulis atau ubah file.** Pertahankan gaya repository. Lakukan perubahan sekecil mungkin dan jangan menimpa perubahan pengguna yang tidak terkait.
8. **Sinkronkan dokumentasi.** Jika repository memiliki daftar command pada README atau dokumentasi lain, perbarui daftar itu. Jangan menambahkan command ke indeks skill.
9. **Verifikasi.** Periksa path, nama pemanggilan, frontmatter, referensi, konsistensi isi, duplikasi, dan cakupan efek samping.
10. **Uji pemanggilan.** Bila aman dan didukung lingkungan, pastikan command muncul dan dapat dipanggil di Kilo. Gunakan skenario uji yang tidak menyebabkan perubahan destruktif atau tindakan eksternal.
11. **Laporkan hasil.** Sebutkan lokasi file, cara pemanggilan, ringkasan prosedur, pemeriksaan yang dilakukan, dan keterbatasan yang belum dapat diuji.

## Memelihara Command yang Sudah Ada

- Baca seluruh isi command sebelum mengubahnya.
- Pertahankan perilaku yang masih benar dan ubah hanya bagian yang diperlukan.
- Periksa apakah perubahan nama file mengubah nama slash command dan referensi pengguna.
- Periksa apakah field frontmatter masih didukung versi Kilo yang digunakan.
- Hapus instruksi usang atau duplikat hanya setelah memastikan tidak ada dependensi yang masih memakainya.
- Jangan mengubah rules, skill, source code, konfigurasi, atau command lain di luar ruang lingkup permintaan.
- Jangan menyatakan command sudah diuji hanya karena file berhasil disimpan.

## Checklist Verifikasi

- [ ] Tujuan command spesifik dan dapat dikenali dari namanya.
- [ ] Command memang lebih tepat daripada skill atau rules.
- [ ] Lokasi global/proyek dipilih berdasarkan cakupan sebenarnya.
- [ ] File Markdown berada di direktori command yang benar.
- [ ] Nama file sesuai dengan nama slash command yang dilaporkan.
- [ ] Frontmatter valid dan hanya memakai field yang didukung.
- [ ] Instruksi memiliki prasyarat, prosedur, batas tindakan, dan hasil yang jelas.
- [ ] Tidak ada asumsi framework, path, agent, model, atau tool yang belum diverifikasi.
- [ ] Permission dan kebutuhan symlink telah diperiksa bila relevan.
- [ ] Tidak ada duplikasi atau konflik dengan command lain.
- [ ] Referensi file dan dokumentasi benar-benar tersedia.
- [ ] README atau daftar command diperbarui jika repository memerlukannya.
- [ ] Hasil pemanggilan diuji dengan aman, atau keterbatasan pengujian dilaporkan.
- [ ] Tidak ada klaim tindakan atau verifikasi yang sebenarnya belum dilakukan.

## Pemicu Penggunaan

Gunakan skill ini saat pengguna meminta:

- Membuat command Kilo Code baru.
- Mengubah, memperbaiki, atau mengoptimalkan command pada `.kilo/commands/` atau direktori command global.
- Menentukan apakah suatu instruksi sebaiknya menjadi command, skill, atau rules.
- Meninjau struktur, frontmatter, prosedur, permission, atau keamanan command.
- Memeriksa mengapa command tidak muncul atau tidak dapat dijalankan.

## Yang Tidak Dilakukan

- Jangan menganggap semua direktori proyek memiliki struktur yang sama.
- Jangan membuat command tanpa tujuan penggunaan ulang yang jelas.
- Jangan mengarang field frontmatter, kemampuan tool, atau perilaku Kilo.
- Jangan mengubah permission global tanpa kebutuhan dan persetujuan.
- Jangan memasukkan rahasia, token, password, atau isi file sensitif ke instruksi command.
- Jangan melakukan tindakan di luar cakupan command atau permintaan pengguna.
- Jangan mengubah source code atau konfigurasi yang tidak berkaitan.
- Jangan melakukan commit atau push kecuali pengguna memintanya secara eksplisit.

## Referensi Resmi

- [Workflows dan slash commands Kilo Code](https://kilo.ai/docs/customize/workflows)

Periksa kembali dokumentasi resmi tersebut ketika menggunakan atau menulis metadata, lokasi, permission, dan kemampuan yang mungkin berubah pada versi Kilo berikutnya.
