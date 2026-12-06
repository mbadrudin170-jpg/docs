---
description: Cari dan verifikasi informasi web sebelum menjawab; laporkan jika websearch tidak tersedia.
agent: code
---

# Mencari Informasi Web

Gunakan command ini untuk riset informasi terbaru, dokumentasi, referensi teknis, perbandingan, dan troubleshooting.


## Argumen command dan konteks percakapan (wajib digunakan)

Command ini menerima argumen setelah nama slash command. Gunakan placeholder **`$ARGUMENTS`** untuk membaca seluruh teks yang diberikan pengguna setelah `/mencari_info_web`.

Contoh pemanggilan:
- `/mencari_info_web ProGuard R8 Android`
- `/mencari_info_web "Expo SDK 58" consumerProguardFiles`
- `/mencari_info_web WifiNetworkSpecifier Android 16 --fokus kompatibilitas dan permission`
- `/mencari_info_web error: SecurityException saat scan Wi-Fi; cari penyebab dan solusi`

Aturan menentukan topik riset:
1. **Jika `$ARGUMENTS` berisi teks, gunakan seluruh teks tersebut sebagai permintaan/topik utama riset.** Pertahankan nama API, pesan error, versi, nama package, platform, batasan, dan fokus yang disebutkan pengguna.
2. **Jika `$ARGUMENTS` kosong, jangan langsung bertanya kepada pengguna. Baca dan gunakan konteks percakapan sebelumnya.** Perintah ini sering dipanggil setelah pengguna dan Kilo Code berdiskusi tentang masalah, file, penyebab, atau solusi; diskusi tersebut adalah sumber topik riset.
3. Identifikasi masalah atau keputusan teknis yang paling baru dibahas sebelum command dipanggil. Ambil konteks yang relevan, termasuk:
   - file, potongan kode, konfigurasi, package, API, versi, platform, dan pesan error yang telah disebutkan;
   - gejala atau perilaku yang sedang dipermasalahkan;
   - dugaan penyebab yang sedang diperiksa;
   - solusi/perubahan yang telah diusulkan atau sedang dipertimbangkan;
   - pertanyaan teknis yang belum terjawab atau klaim yang perlu diverifikasi.
4. Ubah konteks tersebut menjadi pertanyaan riset yang eksplisit. Contoh: jika percakapan membahas kegagalan pemisahan APK debug dan release serta solusi `applicationIdSuffix`, risetlah apakah pendekatan itu sesuai dokumentasi Android/Expo dan bagaimana konfigurasi yang benar. **Jangan bertanya "apa yang ingin dicari?" atau meminta pengguna mengulangi masalah dan solusi yang sudah dibahas.**
5. Jika percakapan memuat beberapa topik, prioritaskan topik teknis paling baru yang masih aktif. Jangan kembali ke topik lama jika sudah jelas ada masalah baru yang sedang dibahas.
6. Jika konteks memuat file/repository tertentu, gunakan nama file dan konteks implementasinya sebagai batas riset. Jika perlu, baca file terkait sebelum menyusun query agar pencarian tidak terlalu umum.
7. Jika argumen berisi beberapa aspek atau opsi, pecah menjadi beberapa query pencarian yang saling melengkapi; jangan menghilangkan aspek apa pun.
8. Ajukan satu pertanyaan klarifikasi **hanya jika** argumen kosong dan riwayat percakapan benar-benar tidak menyediakan topik, masalah, file, atau keputusan teknis yang dapat diidentifikasi. Jangan meminta klarifikasi hanya karena pengguna tidak mengulang konteks di argumen command.
9. Sebelum memulai pencarian, tampilkan secara singkat topik yang berhasil disimpulkan dari argumen atau percakapan. Lanjutkan riset langsung tanpa menunggu persetujuan pengguna, kecuali tool meminta persetujuan melalui Permission Dock.


## Tujuan dan prinsip

Lakukan pencarian web nyata, baca sumbernya, lalu cocokkan dengan konteks proyek. Jangan menyatakan "sudah riset web" tanpa hasil tool call yang berhasil.

Tool yang diharapkan:
- `websearch` untuk menemukan halaman/sumber.
- `webfetch` untuk membaca URL dan kontennya.

## 1. Pemeriksaan ketersediaan tool (wajib sebelum riset)

1. Periksa tool yang tersedia pada sesi/agent yang sedang menjalankan command.
2. Pastikan `websearch` dan `webfetch` benar-benar tersedia dan boleh digunakan pada agent `code`.
3. Jika keduanya tersedia, lanjutkan ke bagian 2.
4. Jika hanya `webfetch` tersedia tetapi `websearch` tidak tersedia, jangan berpura-pura dapat melakukan pencarian. Periksa apakah ada MCP search tool yang sudah terhubung dan diizinkan. Gunakan hanya jika deskripsi tool memang menyatakan fungsi pencarian web.
5. Jika tidak ada tool pencarian web, berhenti dan laporkan: `Riset web belum dilakukan: tool websearch tidak tersedia pada konteks workflow ini.` Jelaskan konfigurasi atau alternatif yang perlu diperiksa. Jangan mengganti pencarian dengan ingatan model, URL tebakan, atau snippet dari sumber lama.

**Penting: dokumentasi Kilo saat ini tidak sepenuhnya konsisten tentang dukungan `websearch` pada workflow.** Halaman Tool Use Overview mencantumkan `websearch` dan `webfetch` sebagai Web Tools, sedangkan daftar Workflow Capabilities secara eksplisit mencantumkan `webfetch` dan MCP tools tetapi tidak menyebut `websearch`. Karena itu, ketersediaan aktual di sesi workflow harus diperiksa; jangan menganggap tool tersedia hanya karena tersedia pada Kilo secara umum.

## 2. Jalankan pencarian dan baca sumber

1. Ambil topik dari argumen command. Jika kosong, gunakan topik pada pesan pengguna terakhir yang relevan.
2. Buat query spesifik. Untuk error, sertakan teks error persis, nama teknologi/API, versi, dan platform jika diketahui.
3. Panggil `websearch`; untuk troubleshooting atau riset teknis gunakan 2–4 query yang saling melengkapi.
4. Pilih hasil paling relevan. Utamakan dokumentasi resmi, spesifikasi, repository resmi, changelog, release notes, dan issue/PR maintainer.
5. Panggil `webfetch` pada URL sumber yang dipilih dan baca isi halaman. Untuk topik teknis penting, baca dokumentasi resmi dan sumber primer pendukung jika tersedia.
6. Setelah menerima hasil pencarian dan konten hasil fetch, baru susun kesimpulan.
7. Jika tool meminta persetujuan, tunggu dan minta pengguna menyetujui melalui Permission Dock. Jangan menganggap permintaan izin sebagai kegagalan tool.
8. Jika pencarian/fetch gagal, laporkan error sebenarnya. Jangan mengaku sudah membaca halaman yang hanya menampilkan judul, metadata, atau snippet.

Bukti riset yang sah:
- Hasil tool call `websearch` yang benar-benar dieksekusi.
- Konten sumber yang benar-benar dikembalikan oleh `webfetch`.

Menyebut nama tool, menuliskan query, mencantumkan URL, atau mengulang snippet bukan bukti bahwa riset dilakukan.

## 3. Konfigurasi Web Search Kilo

Periksa dokumentasi resmi dan konfigurasi aktual; jangan mengubah konfigurasi secara otomatis.

- `websearch` tersedia otomatis ketika menggunakan Kilo provider.
- Untuk model/provider lain, aktifkan Web Search melalui Settings → Web Tools → Web Search → Enable for All Providers atau properti `"web_search": true` di `kilo.jsonc`.
- Environment flag `KILO_ENABLE_EXA` dan `KILO_ENABLE_PARALLEL` juga dapat mengaktifkan dukungan pencarian.
- Provider pencarian dapat dipilih dengan `KILO_WEBSEARCH_PROVIDER`:
  - `exa`: menggunakan Exa; ketika login Kilo, permintaan dapat melalui Kilo proxy.
  - `parallel`: menggunakan Parallel.
  - `kilo-exa`: selalu melalui Kilo proxy dan memerlukan login Kilo.
- `EXA_API_KEY` menggunakan API key Exa milik pengguna. Jangan meminta, menampilkan, menulis, atau mengirim nilainya ke laporan atau repository.
- Permission default `websearch` dan `webfetch` adalah `ask`. Pengguna harus menyetujui melalui Permission Dock. `allow` mengizinkan tanpa persetujuan berulang; `deny` memblokir tool.
- Custom model/provider harus mendukung tool/function calling. Periksa dukungan model dan konfigurasi agent, bukan hanya nama provider.

Contoh konfigurasi project/global (gabungkan dengan konfigurasi yang ada; jangan menimpa seluruh file):

```jsonc
{
  "web_search": true,
  "permission": {
    "websearch": "ask",
    "webfetch": "ask"
  }
}
```

Untuk debugging:
1. Pastikan konfigurasi yang diedit adalah konfigurasi yang benar: global `~/.config/kilo/kilo.jsonc`, project `kilo.jsonc`, atau `.kilo/kilo.jsonc`. Konfigurasi `.kilo/kilo.jsonc` mengambil prioritas atas project `kilo.jsonc`.
2. Periksa apakah agent/mode yang menjalankan command membatasi tool web.
3. Pastikan model mendukung function calling/tool calling.
4. Jika command directory adalah symlink ke luar project, periksa izin global `permission.markdown_source` untuk path sumber yang tepat. Project config tidak dapat memberikan izin `markdown_source` untuk sumber eksternal.
5. Setelah mengubah konfigurasi, reload VS Code window atau mulai sesi Kilo baru.

Jika model menjawab langsung tanpa tool call, periksa ketersediaan tool pada runtime dan permission. Jangan terus menambah kalimat "wajib websearch" ke command karena Markdown tidak dapat membuat tool tersedia atau memaksa model/tool router.

## 4. Riset informasi terbaru

- Periksa tanggal publikasi/pembaruan, tanggal rilis/kejadian, versi, dan status berlaku.
- Untuk topik yang berubah cepat, utamakan dokumentasi dan release terbaru.
- Bandingkan tanggal artikel dengan tanggal kejadian yang dilaporkan.
- Jangan menganggap dokumentasi `latest` otomatis cocok dengan versi dependency proyek.
- Jika tidak menemukan sumber terbaru, nyatakan tanggal/rentang sumber yang berhasil ditemukan.

## 5. Jika terkait repository

- Identifikasi root repository dan branch aktif. Jika tidak ada branch `master`, gunakan `main`.
- Baca aturan proyek serta file implementasi yang relevan.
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
