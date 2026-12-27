---
description: Cari dan verifikasi informasi web sebelum menjawab; laporkan jika websearch tidak tersedia.
agent: code
category: web
---

# Mencari Informasi Web

Gunakan command ini untuk riset informasi terbaru, dokumentasi, referensi teknis, perbandingan, dan troubleshooting. Wajib cari di web agar data akurat.

## Argumen command dan konteks percakapan

Command menerima argumen setelah nama slash command; gunakan `$ARGUMENTS` untuk seluruh teks setelah `/mencari_info_web`.

Contoh:

- `/mencari_info_web ProGuard R8 Android`
- `/mencari_info_web "Expo SDK 58" consumerProguardFiles`
- `/mencari_info_web WifiNetworkSpecifier Android 16 --fokus kompatibilitas dan permission`
- `/mencari_info_web error: SecurityException saat scan Wi-Fi; cari penyebab dan solusi`

Aturan menentukan topik riset:

1. Jika `$ARGUMENTS` berisi teks, gunakan seluruhnya sebagai permintaan/topik utama; pertahankan nama API, pesan error, versi, package, platform, batasan, dan fokus.
2. Jika `$ARGUMENTS` kosong, jangan langsung bertanya; gunakan konteks percakapan sebelumnya.
3. Identifikasi masalah/keputusan teknis terbaru sebelum command dipanggil, termasuk file, kode, konfigurasi, package, API, versi, platform, error, gejala, dugaan penyebab, solusi usulan, dan pertanyaan belum terjawab.
4. Ubah konteks menjadi pertanyaan riset eksplisit. Jangan bertanya "apa yang ingin dicari?" jika sudah dibahas.
5. Jika ada beberapa topik, prioritaskan topik teknis terbaru yang masih aktif.
6. Jika konteks memuat file/repository, gunakan nama file dan implementasinya sebagai batas riset; baca file terkait bila perlu.
7. Jika argumen memuat beberapa aspek/opsi, pecah menjadi query saling melengkapi; jangan hilangkan aspek apa pun.
8. Ajukan satu klarifikasi hanya jika argumen kosong dan riwayat tidak menyediakan topik/masalah/file/keputusan teknis. Jangan meminta klarifikasi hanya karena pengguna tidak mengulang konteks.
9. Sebelum pencarian, tampilkan singkat topik yang disimpulkan dari argumen/percakapan; lanjutkan tanpa menunggu persetujuan, kecuali tool meminta izin via Permission Dock.

## Tujuan dan prinsip

Lakukan pencarian web nyata, baca sumbernya, lalu cocokkan dengan konteks proyek. Jangan klaim "sudah riset web" tanpa hasil tool call yang berhasil.

Tool yang diharapkan:

- `websearch` untuk menemukan halaman/sumber.
- `webfetch` untuk membaca URL dan kontennya.

## 1. Pemeriksaan ketersediaan tool

1. Periksa tool tersedia pada sesi/agent yang menjalankan command.
2. Pastikan `websearch` dan `webfetch` tersedia dan boleh digunakan pada agent `code`.
3. Jika keduanya tersedia, lanjut ke bagian 2.
4. Jika hanya `webfetch` tersedia, jangan berpura-pura dapat mencari; periksa MCP search tool yang terhubung dan diizinkan; gunakan hanya jika deskripsi tool menyatakan fungsi pencarian web.
5. Jika tidak ada tool pencarian web, berhenti dan laporkan: `Riset web belum dilakukan: tool websearch tidak tersedia pada konteks workflow ini.` Jelaskan konfigurasi/alternatif. Jangan ganti pencarian dengan ingatan model, URL tebakan, atau snippet sumber lama.

**Penting:** dokumentasi Kilo belum konsisten tentang dukungan `websearch` pada workflow. Tool Use Overview mencantumkan `websearch` dan `webfetch`, sedangkan Workflow Capabilities mencantumkan `webfetch` dan MCP tools tanpa `websearch`. Ketersediaan aktual di sesi workflow harus diperiksa; jangan anggap tersedia hanya karena tersedia pada Kilo secara umum.

## 2. Jalankan pencarian dan baca sumber

1. Ambil topik dari argumen command. Jika kosong, gunakan topik pada pesan pengguna terakhir yang relevan.
2. Buat query spesifik. Untuk error, sertakan teks error persis, nama teknologi/API, versi, dan platform jika diketahui.
3. Panggil `websearch`; untuk troubleshooting/riset teknis gunakan 2–4 query saling melengkapi.
4. Pilih hasil paling relevan dan paling baru berdasarkan tanggal publikasi/pembaruan. Utamakan dokumentasi resmi, spesifikasi, repository resmi, changelog, release notes, dan issue/PR maintainer terbaru.
5. Baca hanya tautan terbaru yang relevan dengan `webfetch`. Jangan buka semua hasil, tautan lama, salinan artikel, arsip, atau dokumentasi terdahulu jika sudah ada sumber terbaru yang mencakup informasi sama.
6. Jika beberapa tautan terbaru membahas aspek berbeda yang diperlukan, baca hanya tautan-tautan tersebut. Prioritaskan sumber primer terbaru; sumber komunitas hanya jika memberi informasi baru.
7. Jika tool meminta persetujuan, tunggu dan minta pengguna menyetujui via Permission Dock. Jangan anggap permintaan izin sebagai kegagalan tool.
8. Jika pencarian/fetch gagal, laporkan error sebenarnya. Jangan mengaku sudah membaca halaman yang hanya menampilkan judul, metadata, atau snippet.
9. Setelah menerima hasil pencarian dan konten fetch, baru susun kesimpulan.

Bukti riset yang sah:

- Hasil tool call `websearch` yang benar-benar dieksekusi.
- Konten sumber yang benar-benar dikembalikan oleh `webfetch`.

Menyebut nama tool, menuliskan query, mencantumkan URL, atau mengulang snippet bukan bukti riset dilakukan.

### Permintaan eksplisit untuk membuka lebih banyak artikel

Permintaan seperti "banyakin webfetch", "buka lebih banyak artikel", atau "webfetch bukan websearch" harus diperlakukan sebagai instruksi tentang pembacaan halaman, bukan sekadar pencarian kandidat.

1. Periksa URL hasil websearch sebelumnya dan URL yang sudah tersedia dalam konteks. Identifikasi kandidat relevan yang belum dibuka.
2. Jika pengguna meminta lebih banyak artikel, panggil webfetch pada URL kandidat yang belum diperiksa. Jangan hanya menambah query pencarian, mengulang ringkasan, atau meminta keputusan yang sama sebelum menuntaskan URL yang tersedia.
3. Jika pengguna secara eksplisit mengatakan webfetch, bukan websearch, jangan jalankan websearch. Gunakan URL yang sudah ditemukan atau diberikan.
4. Jika tidak ada URL kandidat baru yang tersisa dan pengguna melarang pencarian, laporkan bahwa pembacaan tambahan membutuhkan URL baru atau izin untuk mencari kandidat; jangan berpura-pura sudah menambah artikel.
5. Catat artikel yang benar-benar berhasil dibaca, bagian yang relevan, tanggal/penerbit, dan status akses. Bedakan sumber independen dari salinan atau sindikasi.
6. Dalam jawaban, tunjukkan tambahan bukti dari halaman yang baru dibuka. Jangan menyebut pembacaan bertambah bila hanya mengulang sumber lama.

## 3. Konfigurasi Web Search Kilo

Periksa dokumentasi resmi dan konfigurasi aktual; jangan ubah konfigurasi otomatis.

- `websearch` tersedia otomatis ketika menggunakan Kilo provider.
- Untuk model/provider lain, aktifkan Web Search melalui Settings → Web Tools → Web Search → Enable for All Providers atau properti `"web_search": true` di `kilo.jsonc`.
- Environment flag `KILO_ENABLE_EXA` dan `KILO_ENABLE_PARALLEL` juga dapat mengaktifkan dukungan pencarian.
- Provider pencarian dapat dipilih dengan `KILO_WEBSEARCH_PROVIDER`:
  - `exa`: menggunakan Exa; ketika login Kilo, permintaan dapat melalui Kilo proxy.
  - `parallel`: menggunakan Parallel.
  - `kilo-exa`: selalu melalui Kilo proxy dan memerlukan login Kilo.
- `EXA_API_KEY` menggunakan API key Exa milik pengguna. Jangan meminta, menampilkan, menulis, atau mengirim nilainya ke laporan/repository.
- Permission default `websearch` dan `webfetch` adalah `ask`. Pengguna harus menyetujui via Permission Dock. `allow` mengizinkan tanpa persetujuan berulang; `deny` memblokir tool.
- Custom model/provider harus mendukung tool/function calling. Periksa dukungan model dan konfigurasi agent, bukan hanya nama provider.

Contoh konfigurasi project/global (gabungkan dengan konfigurasi yang ada; jangan menimpa seluruh file):

```jsonc
{
  "web_search": true,
  "permission": {
    "websearch": "ask",
    "webfetch": "ask",
  },
}
```

Debugging:

1. Pastikan konfigurasi yang diedit benar: global `~/.config/kilo/kilo.jsonc`, project `kilo.jsonc`, atau `.kilo/kilo.jsonc`. `.kilo/kilo.jsonc` prioritas atas project `kilo.jsonc`.
2. Periksa apakah agent/mode yang menjalankan command membatasi tool web.
3. Pastikan model mendukung function calling/tool calling.
4. Jika command directory adalah symlink ke luar project, periksa izin global `permission.markdown_source` untuk path sumber yang tepat. Project config tidak dapat memberikan izin `markdown_source` untuk sumber eksternal.
5. Setelah mengubah konfigurasi, reload VS Code window atau mulai sesi Kilo baru.

Jika model menjawab langsung tanpa tool call, periksa ketersediaan tool pada runtime dan permission. Jangan terus menambah kalimat "wajib websearch" ke command karena Markdown tidak dapat membuat tool tersedia atau memaksa model/tool router.

## 4. Riset informasi terbaru

- Gunakan tautan/sumber paling baru untuk menjelaskan kondisi saat ini. Periksa tanggal publikasi/pembaruan sebelum memutuskan tautan yang dibaca.
- Pilih satu atau beberapa tautan terbaru yang benar-benar relevan dan mencakup aspek riset. Jangan fetch tautan lama hanya untuk menambah referensi atau mengulang informasi sumber terbaru.
- Jika hasil pencarian menampilkan sumber lebih baru untuk topik sama, prioritaskan sumber tersebut dan abaikan tautan lebih lama.
- Untuk dokumentasi teknis, pilih dokumentasi resmi terbaru yang sesuai dengan versi SDK/package proyek. Jangan memakai dokumentasi versi terbaru yang tidak cocok dengan versi proyek hanya karena tanggalnya lebih baru.
- Baca changelog, release notes, atau dokumentasi versi sebelumnya hanya jika diperlukan untuk menjelaskan perubahan, regresi, atau perilaku pada versi proyek; beri alasan jelas.
- Bedakan tanggal publikasi/pembaruan halaman dari tanggal rilis/kejadian yang dibahas; artikel baru belum tentu membahas kejadian terbaru.
- Jika tanggal sumber tidak tersedia atau kebaruan tidak dapat dipastikan, nyatakan keterbatasan dan jangan klaim sumber itu paling baru.

## 5. Jika terkait repository

- Identifikasi root repository dan branch aktif. Jika tidak ada branch `master`, gunakan `main`.
- Baca aturan proyek serta file implementasi relevan.
- Pastikan versi SDK/package dari manifest dan lockfile.
- Untuk submodule, ikuti SHA yang dipatok repository induk, bukan HEAD branch submodule.
- Cocokkan informasi web dengan source code, konfigurasi, permission, log, dan perilaku aktual.
- Jangan mengirim `.env`, token, password, private key, data pribadi, atau source code privat yang tidak diperlukan ke web.

Jika pertanyaan tidak terkait repository, jangan memaksakan pemeriksaan kode.

## 6. Troubleshooting

1. Catat gejala, hasil yang diharapkan, hasil aktual, pesan error, versi, dan platform.
2. Cari pesan error persis melalui `websearch`.
3. Baca dokumentasi resmi serta issue/PR terkait melalui `webfetch`.
4. Periksa status issue, komentar maintainer, changelog, dan versi yang memuat perbaikan.
5. Bandingkan bukti eksternal dengan implementasi lokal.
6. Klasifikasikan temuan:
   - **Terkonfirmasi**: didukung kode/log dan sumber primer.
   - **Sangat mungkin**: didukung beberapa bukti, belum diuji langsung.
   - **Hipotesis**: masih perlu diuji.
   - **Belum diketahui**: bukti belum tersedia.
7. Berikan solusi yang cocok dengan versi/platform dan langkah verifikasi yang membedakan kemungkinan penyebab.

Jangan menganggap kode benar hanya karena mirip contoh dokumentasi. Periksa target SDK, permission, lifecycle/callback, batas API, dan tujuan produk.

## 6A. Verifikasi artikel yang memuat gambar

Jika pengguna meminta artikel/sumber yang memiliki foto atau gambar tertentu:

1. Perlakukan hasil `websearch` sebagai kandidat, bukan bukti bahwa gambar yang dimaksud benar-benar ada pada halaman.
2. Buka setiap halaman artikel kandidat dengan `webfetch` sebelum menyatakan bahwa artikel tersebut memuat gambar relevan.
3. Periksa konten halaman untuk memastikan gambar benar-benar tampil/tersemat dan sesuai subjek. Periksa caption, kredit fotografer/pemilik, tanggal, serta konteks gambar bila tersedia.
4. Bedakan URL halaman artikel dari URL berkas gambar langsung. Jangan menyebut URL artikel sebagai tautan gambar langsung atau sebaliknya.
5. Jika halaman tidak dapat dibuka, konten gambar tidak tersedia dalam hasil fetch, atau kecocokannya tidak dapat dipastikan, tampilkan sebagai **kandidat belum terverifikasi** dan jelaskan bagian yang belum dapat diperiksa. Jangan mengklaim artikel berisi gambar yang relevan.
6. Jika pengguna bertanya apakah visual perlu dimasukkan ke konten, jawab pertimbangan editorialnya terlebih dahulu. Keterbatasan `webfetch` atau inspeksi gambar hanya membatasi verifikasi aset, bukan menentukan keputusan editorial.

## 7. Format laporan

Mulai dari jawaban utama. Sertakan:

- Fakta yang didukung hasil webfetch.
- Versi, tanggal, API level, dan status bila relevan.
- Perbandingan dokumentasi dengan implementasi proyek.
- Kesimpulan dan tingkat kepastian.
- Rekomendasi, risiko, asumsi, dan langkah verifikasi.
- Link langsung ke halaman yang benar-benar berhasil dibaca.

Tempatkan link dekat klaim yang didukung. Bedakan dokumentasi resmi, sumber komunitas, dan hipotesis. Jangan mengarang kutipan, tanggal, angka, hasil uji, atau status issue.

Jika web tools tidak berhasil dipanggil, gunakan status:
`Riset web belum dilakukan karena [tool] [tidak tersedia/ditolak/gagal] pada konteks ini: [pesan error jika ada].`
Setelah itu jelaskan langkah konfigurasi atau alternatif yang perlu diperiksa. Jangan memberi jawaban yang menyiratkan sumber telah diverifikasi.

## 8. Batas tindakan

Command ini hanya untuk pencarian, pembacaan sumber, analisis, dan rekomendasi.

- Jangan mengubah source code, dependency, konfigurasi, rules, skills, command, atau memori.
- Jangan commit, push, merge, deploy, atau memicu GitHub Actions.
- Jangan menjalankan build lokal.
- Lakukan implementasi hanya setelah pengguna memintanya secara terpisah.

## 9. Dokumentasi resmi Kilo

- Tool Use Overview, Web Search Availability, provider, dan permission: https://kilo.ai/docs/automate/tools
- Workflow commands, frontmatter, dukungan tool, dan symlink command: https://kilo.ai/docs/customize/workflows
- Cara kerja tool dan persetujuan Permission Dock: https://kilo.ai/docs/automate/how-tools-work
- Lokasi dan prioritas konfigurasi Kilo: https://kilo.ai/docs/getting-started/settings
- Detail model/kemampuan tool calling: periksa halaman model yang benar-benar sedang dipilih di katalog Kilo.

## Checklist sebelum mengirim hasil

- [ ] Ketersediaan `websearch` dan `webfetch` diperiksa pada konteks workflow aktif.
- [ ] `websearch` benar-benar berhasil dipanggil.
- [ ] URL penting dibaca dengan `webfetch`.
- [ ] Tanggal, versi, dan sumber primer diperiksa.
- [ ] Temuan web dicocokkan dengan konteks proyek jika relevan.
- [ ] Fakta dipisahkan dari hipotesis.
- [ ] Kegagalan/ketiadaan tool dilaporkan secara jujur.
- [ ] Tidak ada secret yang dikirim ke web.
- [ ] Tidak ada file atau workflow lain yang diubah.
