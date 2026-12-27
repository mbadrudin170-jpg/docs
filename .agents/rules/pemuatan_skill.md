# Pemuatan Skill Berdasarkan Scope

## Tujuan

Sebelum menerapkan skill, baca metadata-nya (scope, category, dan deskripsi) untuk memastikan kesesuaian dengan cakupan pekerjaan.

Memilih indeks skill berdasarkan cakupan pekerjaan agar panduan umum, panduan pemrograman, dan panduan teknologi tidak tercampur.

## Arti scope

- `global`: skill yang dapat berlaku pada aktivitas apa pun dan lintas teknologi. Evaluasi indeks ini pada setiap pekerjaan repository, lalu muat hanya skill yang relevan.
- `global-code`: skill untuk pekerjaan pemrograman lintas bahasa dan framework, seperti membaca atau menulis kode, debugging, refactor, pengujian, analisis statis, dan pemeliharaan source code. Evaluasi hanya ketika permintaan mencakup pekerjaan pemrograman.
- Scope teknologi seperti `flutter` dan `react_expo`: skill yang hanya berlaku ketika teknologi tersebut digunakan atau disentuh.
- Scope domain lain: evaluasi indeks domain saat tugas menyentuh domain tersebut, misalnya `.agents/rules/skill_index/video-production.md` untuk produksi video. Scope domain hanya berlaku jika folder skill dan indeks resminya tersedia.

## Pemilihan indeks

1. Selalu evaluasi `.agents/rules/skill_index/global.md` untuk pekerjaan repository.
2. Jika ada pekerjaan pemrograman, evaluasi juga `.agents/rules/skill_index/global-code.md`.
3. Jika pekerjaan menggunakan atau menyentuh teknologi tertentu, evaluasi indeks teknologinya, misalnya `flutter.md` atau `react_expo.md`.
4. Jika pekerjaan termasuk domain khusus yang memiliki indeks, evaluasi indeks domain tersebut, misalnya `video-production.md` untuk ide, riset, naskah, storyboard, animasi, dan evaluasi video.
5. Untuk pekerjaan lintas teknologi atau domain, gabungkan semua indeks yang relevan. Jangan memilih satu indeks hanya karena file utama berada pada teknologi tersebut.
6. Untuk pekerjaan non-koding, jangan memuat indeks `global-code` hanya karena pekerjaan dilakukan di repository; pemicunya adalah aktivitas pemrograman, bukan lokasi file.
7. Setelah indeks dipilih, evaluasi seluruh entri dan baca penuh setiap skill yang relevan sesuai prosedur **Wajib Skills-First** di `AGENTS.md`.

## Hubungan scope dan category

`scope` menentukan kapan/di lingkungan pekerjaan mana skill dipertimbangkan. `category` menjelaskan bidang keahliannya, misalnya `coding`, `debugging`, `documentation`, `research`, atau `video-production`. Jangan menggunakan category sebagai pengganti scope: `coding` bukan scope, sedangkan `global-code` adalah scope.

## Konsistensi folder dan indeks

- Setiap skill baru harus ditempatkan pada `.agents/skills/<scope>/<nama-skill>/SKILL.md`.
- Setiap scope harus memiliki indeks `.agents/rules/skill_index/<scope>.md`.
- Nilai scope, nama folder sumber, path pada indeks, dan mirror harus konsisten.
- Scope baru hanya boleh ditambahkan jika folder sumber dan indeksnya dibuat bersamaan.
- Setiap penambahan, penggantian nama, atau perubahan deskripsi skill wajib memperbarui entri yang sesuai pada `.agents/rules/skill_index/<scope>.md` (dan mirror terkait) agar indeks tetap sinkron.
- Jangan memindahkan semua skill lama secara massal hanya karena indeks baru tersedia. Saat skill lama diperbarui, periksa apakah scope-nya masih tepat; pemindahan harus memperbarui path, indeks, dan seluruh mirror terkait.

## Fallback dan verifikasi

Sebelum memuat skill dari indeks, verifikasi bahwa setiap path yang akan digunakan benar-benar tersedia pada sumber kanonis repository (ikuti symlink bila berlaku). Jika path tidak ditemukan, tandai sebagai referensi rusak, laporkan path dan indeks asalnya, lalu jangan mengklaim skill tersebut tersedia atau telah dimuat. Jangan mengarang path pengganti. Lanjutkan dengan skill relevan lain yang valid bila memungkinkan.

Jika pemuat skill gagal, baca langsung file `SKILL.md` yang tercantum pada indeks sesuai aturan repository. Jangan mengaku skill telah dimuat jika isi lengkapnya belum berhasil dibaca. Sebelum bekerja, pastikan semua indeks yang sesuai sudah dievaluasi dan semua skill relevan sudah dibaca penuh.
