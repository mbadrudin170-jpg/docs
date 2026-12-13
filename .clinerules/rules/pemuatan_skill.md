# Aturan Fallback Pemuatan Skill

## Tujuan

Memastikan agent tetap membaca dan menerapkan instruksi skill ketika mekanisme pemuatan skill gagal, selama file `SKILL.md` masih dapat diakses.

## Cakupan

Berlaku global untuk semua skill, repository, framework, bahasa, dan kategori proyek yang menggunakan konfigurasi Kilo ini.

## Aturan wajib

1. **Bedakan kegagalan loader dari kegagalan akses file.** Error dari tool `skill`—misalnya binary `rg` tidak ditemukan, timeout, atau kegagalan internal loader—bukan bukti bahwa file `SKILL.md` tidak ada atau tidak dapat dibaca.
2. Setelah tool `skill` gagal, jangan berhenti, jangan langsung melaporkan skill tidak dapat dimuat, dan jangan mengulang pemanggilan loader yang sama tanpa mengatasi penyebab kegagalannya.
3. Ambil path persis dari metadata skill, daftar skill, indeks, atau konfigurasi. Gunakan tool `Read` untuk membaca seluruh file `SKILL.md` secara langsung. Jika path file sudah diketahui, jangan gunakan `rg` hanya untuk menemukan atau membaca ulang file tersebut.
4. Jika tool `Read` tidak tersedia atau gagal, gunakan metode pembacaan file lain yang tersedia. Melalui terminal, gunakan `cat` atau `sed` pada path yang sama. Pastikan seluruh isi terbaca; lanjutkan pembacaan jika output terpotong.
5. Jika path skill belum diketahui, cari melalui indeks, metadata, atau daftar skill. Bila pencarian berbasis `rg` gagal, gunakan metode pencarian alternatif seperti `find`, `grep`, atau `grep -r`.
6. **Kasus bootstrap skill ripgrep:** jika tool `skill` gagal saat memuat skill `ripgrep` karena binary `rg` hilang atau masalah loader sejenis, baca langsung file `SKILL.md` pada path yang tercantum di indeks menggunakan `Read` (atau `cat`/`sed`). Jangan meminta loader yang sama memuat skill ripgrep untuk memperbaiki loader yang sedang gagal. Setelah file terbaca, ikuti fallback pencarian yang dijelaskan oleh skill tersebut.
7. Jika pembacaan langsung berhasil, anggap skill berhasil dimuat dan patuhi seluruh instruksinya, termasuk referensi atau file pendukung yang diwajibkan. Catat metode pemuatan sebagai **Fallback Read**, bukan **Gagal**.
8. Nyatakan skill tidak dapat dimuat hanya jika file tidak ditemukan atau seluruh metode pembacaan langsung yang tersedia gagal. Sertakan path dan error nyata dari metode yang sudah dicoba.
9. Kegagalan memuat satu skill tidak boleh menghentikan pemuatan skill relevan lainnya. Lanjutkan proses untuk skill lain yang sudah dipilih.

## Verifikasi

Sebelum menyatakan skill berhasil dimuat, pastikan isi `SKILL.md` telah dibaca lengkap. Jika pembacaan terpotong, lanjutkan dari bagian yang belum terbaca. Jangan menyamakan metadata/deskripsi skill dengan isi instruksinya.
