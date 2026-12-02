---
description: Lakukan riset web nyata dengan websearch dan webfetch sebelum menyimpulkan.
agent: code
---

# Mencari Informasi Web

## Aturan inti

Command ini adalah workflow riset web. **Untuk setiap pemanggilan command, lakukan pencarian web sebelum menyusun jawaban.** Jangan mengganti pencarian dengan pengetahuan internal, tebakan, atau hasil dari percakapan sebelumnya.

Tool Kilo yang digunakan:
- `websearch`: menemukan halaman/sumber di internet.
- `webfetch`: membuka URL dan membaca isi halaman.

Jangan menggunakan `browser_open` sebagai pengganti. Tool tersebut ditujukan untuk preview aplikasi lokal.

## Urutan kerja wajib

1. Ambil topik dari argumen setelah nama command. Jika tidak ada argumen, gunakan topik pada pesan pengguna terakhir yang terkait.
2. Susun query yang spesifik. Untuk troubleshooting, cari pesan error persis ditambah nama teknologi, API, versi, dan platform jika diketahui.
3. **Panggil `websearch` sebagai tindakan pertama sebelum menulis kesimpulan.** Jangan berhenti setelah menyebutkan query atau menjelaskan rencana.
4. Dari hasil pencarian, pilih sumber primer/terpercaya dan **panggil `webfetch`** untuk membaca isi URL. Jangan mengandalkan snippet, judul, atau ringkasan pencarian saja.
5. Cocokkan informasi dari web dengan konteks dan versi proyek apabila pertanyaan berkaitan dengan repository.
6. Baru susun jawaban setelah hasil pencarian dan halaman yang berhasil dibaca tersedia.

Jumlah awal pencarian:
- Topik sederhana: minimal 1 pencarian dan fetch minimal 1 sumber yang relevan.
- Topik teknis, informasi terbaru, atau troubleshooting: 2–4 query dan fetch minimal 2 sumber penting jika tersedia.
- Jangan menambah pencarian yang tidak menghasilkan bukti baru.

## Validasi sumber

Prioritaskan:
1. Dokumentasi resmi, spesifikasi/standar, dan pengumuman pembuat teknologi.
2. Repository resmi, source code, changelog, release notes, issue, dan pull request.
3. Dokumentasi maintainer atau artikel teknis yang menyertakan bukti.
4. Forum/komunitas sebagai bukti pengalaman tambahan, bukan satu-satunya dasar klaim penting.

Periksa versi, tanggal publikasi/pembaruan, tanggal rilis atau kejadian, status issue, serta apakah informasi masih berlaku. Jangan menganggap dokumentasi `latest` cocok dengan versi dependency proyek.

## Jika terkait kode proyek

- Periksa repository dan branch aktif. Jika tidak ada branch `master`, gunakan `main`.
- Baca aturan proyek dan file kode yang relevan sebelum memberi kesimpulan.
- Pastikan versi SDK/package dari manifest dan lockfile.
- Untuk submodule, ikuti SHA yang dipatok repository induk, bukan HEAD branch submodule.
- Cocokkan saran eksternal dengan implementasi aktual, log, permission, konfigurasi, dan batasan platform.
- Jangan pernah mengirim isi `.env`, token, password, private key, atau data pribadi ke mesin pencari/situs luar.

## Troubleshooting

1. Catat gejala, hasil yang diharapkan, hasil aktual, error lengkap, versi, dan platform.
2. Cari error persis melalui `websearch`.
3. Baca dokumentasi API dan issue/PR yang relevan melalui `webfetch`.
4. Periksa respons maintainer, status issue, changelog, dan versi yang memperbaiki masalah bila tersedia.
5. Bandingkan bukti eksternal dengan kode lokal.
6. Labeli temuan: **terkonfirmasi**, **sangat mungkin**, **hipotesis**, atau **belum diketahui**.
7. Berikan solusi yang sesuai versi dan langkah verifikasi yang dapat membuktikan hasilnya.

Jangan mengklaim akar masalah terkonfirmasi jika belum didukung kode/log dan bukti yang cukup.

## Protokol wajib jika tool tidak tersedia

Jika `websearch` atau `webfetch` tidak muncul/ tidak dapat dipanggil:

1. Jangan menjawab seolah-olah riset web sudah dilakukan.
2. Laporkan persis tool yang tidak tersedia/gagal dan pesan error yang diterima.
3. Minta pengguna memeriksa konfigurasi Kilo yang relevan. Jangan mengarang hasil pencarian.
4. Berhenti pada laporan keterbatasan. Jangan mengganti pencarian web dengan jawaban berbasis ingatan.

Konfigurasi yang perlu diperiksa oleh pengguna:
- Untuk model non-Kilo provider, aktifkan Web Search pada Settings → Web Tools → Web Search → Enable for All Providers, atau set `"web_search": true` di konfigurasi Kilo.
- Tool `websearch` dan `webfetch` memiliki permission masing-masing. Permission `ask` seharusnya memunculkan permintaan persetujuan; `deny` memblokir tool.
- Jika memakai custom model/provider, pastikan model mendukung tool/function calling (`tool_call: true`). Model tanpa tool-calling tidak dapat menjalankan web tools hanya karena command memintanya.
- Setelah mengubah konfigurasi proyek, reload VS Code window atau mulai sesi Kilo baru agar pengaturan proyek dimuat ulang.

**Penting:** file Markdown workflow hanya memberi instruksi kepada model; file ini tidak dapat mengaktifkan tool, mengubah provider, atau memaksa model yang tidak mendukung tool-calling untuk memanggil tool. Karena itu, bila model tetap menjawab tanpa tool call, periksa ketersediaan tool/provider/model, bukan menambah pengulangan kata "wajib" ke file command.

## Format jawaban

Mulai dengan jawaban inti. Sertakan:
- Kesimpulan dan bukti web yang ditemukan.
- Tanggal, versi, dan status terbaru jika relevan.
- Analisis serta tingkat kepastian.
- Rekomendasi, risiko, dan langkah verifikasi.
- Tautan langsung ke halaman yang benar-benar berhasil dibaca dengan `webfetch`.

Tempatkan tautan di dekat klaim yang didukung. Bedakan fakta dari hipotesis. Jika sumber bertentangan, jelaskan perbedaan versi/tanggal dan alasan memilih sumber tertentu.

Jika web tools tidak berhasil digunakan, katakan **"Riset web belum dilakukan karena ..."** dan jangan memberikan klaim seolah sudah diverifikasi.

## Batas tindakan

Command ini hanya untuk mencari informasi, membaca sumber, menganalisis, dan memberi rekomendasi.
- Jangan mengubah source code, dependency, konfigurasi, rules, skills, command, atau memori.
- Jangan commit, push, merge, deploy, atau memicu GitHub Actions.
- Jangan menjalankan build lokal.
- Implementasi perubahan hanya dilakukan setelah pengguna memintanya secara terpisah.

## Dokumentasi resmi

- Tools dan Web Search Availability: https://kilo.ai/docs/automate/tools
- How Tools Work dan permission: https://kilo.ai/docs/automate/how-tools-work
- Slash commands/workflows dan frontmatter: https://kilo.ai/docs/customize/workflows
- Custom model dan dukungan tool calling: https://kilo.ai/docs/code-with-ai/agents/custom-models
