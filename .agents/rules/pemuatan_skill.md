# Fallback Pemuatan Skill

## Tujuan dan cakupan
Memastikan instruksi skill tetap dibaca dan diterapkan saat loader gagal, selama file dan referensi wajibnya masih dapat diakses. Berlaku untuk semua skill, repository, teknologi, dan kategori proyek.

## Prosedur fallback
1. Bedakan kegagalan loader (misalnya `rg` hilang, timeout, atau error internal) dari kegagalan akses file; error loader bukan bukti `SKILL.md` tidak ada.
2. Setelah loader gagal, jangan berhenti, mengklaim skill tidak tersedia, atau mengulang loader yang sama tanpa memperbaiki penyebabnya.
3. Ambil path persis dari indeks/metadata/daftar skill. Baca seluruh `SKILL.md` dengan `Read`; jika tidak tersedia/gagal, gunakan `cat` atau `sed`. Jika path belum diketahui, cari lewat indeks/metadata; bila `rg` gagal gunakan `find`, `grep`, atau `grep -r`.
4. Kasus bootstrap `ripgrep`: jika loader skill ripgrep gagal karena `rg` atau loader, baca langsung skill pada path indeks; jangan gunakan loader yang sama untuk memperbaikinya, lalu ikuti fallback pencarian di skill.
5. Setelah membaca skill penuh, inventarisasi seluruh path lokal, tautan, URL, dokumen, dan rujukan yang menjadi dasar prosedur/persyaratan. Bedakan rujukan pendukung dari endpoint, contoh, kode, dan data ilustratif.
6. Baca penuh semua rujukan pendukung wajib dan yang syaratnya terpenuhi. Selesaikan path relatif terhadap file yang merujuknya; untuk URL ambil isi halaman dengan `webfetch` atau pembaca halaman lain. Jangan menganggap cuplikan, judul, metadata, atau sekadar membuka tautan sebagai pembacaan.
7. Telusuri rujukan wajib secara berantai sampai tuntas. Catat yang sudah dibaca agar tidak berulang/siklus; rujukan SKILL.md lain dievaluasi melalui indeks dan aturan Skills-First.
8. Jika suatu rujukan gagal, coba metode pembacaan alternatif yang tersedia. Kegagalan loader tidak membuktikan rujukan gagal diakses.
9. Jika SKILL.md terbaca tetapi rujukan wajib tetap tidak dapat diakses, laporkan status **SKILL.md terbaca, referensi belum lengkap**, sertakan path/URL dan error nyata, lalu lanjutkan skill relevan lain. Jangan mengklaim skill ditinjau sepenuhnya.
10. Laporkan skill tidak dapat dimuat hanya bila file tidak ditemukan atau seluruh metode pembacaan langsung gagal. Pembacaan langsung yang berhasil disebut **Fallback Read**, bukan gagal.
11. Pembacaan langsung yang berhasil dihitung sebagai satu kali pemuatan penuh pada sesi berjalan. Jangan memuat/membaca ulang skill yang sudah lengkap, kecuali skill sedang diubah atau pembacaan sebelumnya terpotong. Batas ini tidak boleh dipakai untuk melewatkan skill relevan yang belum pernah dibaca.

## Verifikasi
Pastikan SKILL.md terbaca dari awal sampai akhir; inventarisasikan rujukan dengan status sudah dibaca penuh, bersyarat tidak terpicu, contoh/opsional, atau tidak dapat diakses; pastikan semua rujukan wajib yang berlaku telah dibaca. Jangan menyamakan metadata atau daftar nama rujukan dengan pembacaan isi. Klaim tinjauan penuh hanya jika skill dan seluruh referensi wajib yang berlaku sudah dibaca.
