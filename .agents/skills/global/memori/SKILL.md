---
name: memori
description: Gunakan untuk menyimpan atau memperbarui konteks penting antar sesi dan memisahkan pengetahuan lintas repository dari pengetahuan khusus proyek.
---

# Memori Global dan Memori Repository

## Tujuan dan lokasi

Menjaga pengetahuan jangka panjang akurat dan mudah ditemukan. Prinsip utama: ringkas redaksi, bukan substansi; kelengkapan informasi penting lebih utama daripada ukuran teks.

- Memori global: MEMORI.md di root repository docs untuk preferensi, batasan, keputusan lintas repository, dan konvensi bersama.
- Memori proyek: memori/repos/<nama-repository>.md untuk arsitektur, versi, struktur, dependency, alur data, keputusan, root cause, workaround, risiko, dan status verifikasi khusus proyek. Gunakan nama repository GitHub sebenarnya.
- Jangan membuat memori proyek kosong. Saat diperlukan, gunakan memori/repos/TEMPLATE.md. Jika nama repository belum pasti, jangan menebak.
- File MEMORI.md lama di root proyek boleh dibaca sebagai konteks, tetapi jangan membuat salinan baru. Jangan memindahkan catatan lama massal tanpa audit fakta satu per satu.

## Pemicu

Gunakan saat pengguna meminta menyimpan/mengingat informasi atau pekerjaan menemukan keputusan, preferensi, batasan, akar masalah, workaround, konfigurasi, risiko, maupun status proyek yang berguna untuk sesi berikutnya. Jangan menambahkan progres rutin yang mudah diketahui dari kode/Git. Permintaan eksplisit menyimpan informasi wajib dipenuhi selama aman.

## Pembacaan dan cakupan

1. Baca memori global sebelum pekerjaan repository.
2. Identifikasi repository aktif dari workspace, metadata Git, atau remote.
3. Baca hanya memori/repos/<repo-aktif>.md jika tersedia; jangan membaca semua memori proyek lain.
4. Jika belum ada memori proyek, lanjutkan dengan sumber yang tersedia dan buat file hanya saat ada pengetahuan khusus yang layak disimpan.
5. Baca seluruh file target sebelum mengedit.

## Informasi yang dipertahankan

Simpan preferensi/batasan/keputusan dan alasannya; arsitektur, kontrak, konfigurasi, alur kerja yang tidak mudah disimpulkan dari kode; root cause, pemicu, perbaikan terbukti, alternatif gagal, dan konsekuensi; versi kritis dan nama lokasi env/secret tanpa nilai rahasia; status verifikasi, risiko, prasyarat, serta hal yang belum diuji; pengetahuan negatif yang mencegah pengulangan; dan referensi resmi yang masih berguna.

Jangan hilangkan alasan, cakupan, pengecualian, ketergantungan, path/simbol, atau status belum terverifikasi. Yang boleh dipadatkan: langkah rutin yang dapat dibangun ulang tanpa konteks, log/dump panjang, perubahan mekanis, informasi sementara tanpa dampak, dan duplikasi persis. Kode yang menunjukkan apa tidak otomatis menjelaskan mengapa, keputusan, alternatif yang ditolak, atau hal yang belum diuji.

## Prosedur pembaruan

1. Tentukan apakah fakta global atau khusus repository. Jika hanya berdampak pada beberapa proyek, simpan pada memori proyek terkait kecuali benar-benar universal.
2. Kumpulkan fakta dari keputusan pengguna, kode, konfigurasi, dokumentasi, diff/riwayat, dan hasil pemeriksaan. Bedakan fakta terverifikasi, keputusan pengguna, dan dugaan.
3. Inventarisasi fakta penting beserta alasan, cakupan, batasan/konsekuensi, lokasi sumber, dan status bila relevan.
4. Periksa duplikasi dan pemilik informasi. Prosedur teknis milik skill/dokumentasi boleh dirujuk, tetapi jangan hilangkan konteks/alasan yang tidak tersimpan di sana.
5. Padatkan pengulangan, kata pengisi, dan rincian yang mudah dibangun ulang—bukan fakta penting.
6. Verifikasi informasi baru sebelum mengganti catatan lama. Pertahankan riwayat yang menjelaskan migrasi, kompatibilitas, alasan, atau risiko. Tandai hipotesis belum terverifikasi.
7. Letakkan informasi pada kategori tepat dan perbarui waktu berdasarkan jam sistem Asia/Jakarta.
8. Audit hasil terhadap inventaris fakta; setiap penghilangan harus beralasan.
9. Verifikasi Markdown, struktur, fakta, dan ketiadaan secret.

## Format

Gunakan heading deskriptif. Setiap section/subsection berisi tepat satu paragraf; jangan gunakan bullet/daftar di isi memori. Jangan tulis tanggal pada isi paragraf. Satu penanda waktu di bawah judul utama: > Diperbarui: YYYY-MM-DD HH:mm:ss WIB (Asia/Jakarta). Gunakan Bahasa Indonesia, istilah konsisten, serta path/simbol yang membantu menemukan sumber. Cantumkan nomor baris hanya jika telah diverifikasi dan berguna. Tandai status seperti terverifikasi, belum terverifikasi, atau keputusan pengguna bila penting.

Tidak ada batas karakter, kata, kalimat, atau ukuran file. Jika panjang, hilangkan pengulangan atau pecah berdasarkan topik—jangan buang substansi. Satu paragraf bukan alasan mencampur topik berbeda.

## Larangan

Jangan mencampur informasi proyek ke memori global; membaca semua memori proyek; membuat file kosong/salinan global; meringkas massal tanpa audit; menghapus konteks hanya karena implementasi ada di kode; mengubah keputusan pengguna menjadi dugaan; mengarang fakta/hasil tes/waktu; menyimpan secret atau data sensitif yang tidak diperlukan; membuat duplikasi; atau commit tanpa instruksi.

## Aturan wajib dan checklist

- Permintaan eksplisit menyimpan informasi harus dipenuhi.
- Jika ragu apakah fakta berguna, simpan versi ringkas dan tandai statusnya.
- Jangan menimpa informasi lama yang masih valid; perbarui selektif.
- Setiap perubahan isi memperbarui penanda waktu WIB di bagian atas.
- Perubahan memori tidak memerlukan commit kecuali diminta.
- Pastikan cakupan benar, fakta/dugaan dibedakan, alasan dan batasan penting tetap ada, tidak ada secret, setiap section satu paragraf, waktu valid, dan hasil sesuai inventaris.
