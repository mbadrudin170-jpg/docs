---
name: kerapian-kode
description: Gunakan saat menulis, meninjau, atau merapikan kode lintas bahasa dan framework agar penamaan, struktur, alur, modularitas, dan keterbacaannya konsisten serta mudah dipelihara tanpa mengubah perilaku aplikasi.
---

# Kerapian Kode

## Tujuan

Menstandarkan kualitas penulisan dan struktur kode agar mudah dibaca, dipahami, diuji, dan dikembangkan. Skill ini berlaku lintas bahasa dan framework, termasuk Flutter/Dart, React Native Expo/TypeScript, JavaScript, Kotlin, dan Java.

Kerapian bukan berarti kode harus sesingkat mungkin, memiliki jumlah file tertentu, atau mengikuti selera pribadi AI. Prioritaskan kejelasan maksud, kesesuaian dengan konvensi proyek, dan kemudahan pemeliharaan.

## Ruang lingkup

Skill ini menangani kualitas struktur dan cara penulisan kode, meliputi:

- Penamaan identifier yang menggambarkan maksud dan domain.
- Pengelompokan kode serta urutan deklarasi yang mudah diikuti.
- Fungsi, kelas, komponen, dan modul dengan tanggung jawab yang jelas.
- Pengendalian kompleksitas dan kedalaman percabangan.
- Keterbacaan alur data, kondisi, dan penanganan error.
- Pengurangan duplikasi logika yang benar-benar setara.
- Komentar dan dokumentasi yang relevan.
- Refactoring kecil yang mempertahankan kontrak dan perilaku.

Skill ini tidak menggantikan linter, formatter, testing, code review, atau skill pengelolaan boilerplate. Gunakan skill khusus yang relevan untuk pekerjaan tersebut.

## Prinsip

### 1. Ikuti konteks dan konvensi proyek

- Baca aturan proyek, dokumentasi, konfigurasi formatter/linter, serta file sejenis sebelum mengubah kode.
- Ikuti pola penamaan, struktur folder, arsitektur, dan gaya yang sudah konsisten dipakai proyek.
- Gunakan idiom yang lazim dan direkomendasikan untuk bahasa atau framework terkait; jangan memaksakan pola satu bahasa ke bahasa lain.
- Pertahankan nama API, tipe, anotasi, dan simbol resmi dari library/framework.
- Jangan mengganti identifier publik atau istilah domain hanya karena preferensi penamaan pribadi.
- Bila belum ada konvensi, pilih nama yang jelas, konsisten, dan sesuai bahasa serta konteks domain.

### 2. Gunakan nama yang menjelaskan maksud

- Pilih nama yang menyampaikan peran, makna, atau hasil, bukan sekadar bentuk teknis.
- Hindari nama terlalu umum atau ambigu seperti `data`, `value`, `item`, `temp`, atau singkatan yang tidak dikenal, kecuali konteksnya benar-benar jelas dan lokal.
- Pengecualian sempit untuk singkatan satu huruf: parameter selector store, yang konteksnya jelas dan lokal, boleh memakai huruf `s` saja, misalnya `(s) => s.namaBidang`, karena makna parameternya langsung terbaca dari bentuk pemanggil store dan hasil aksinya. Batasnya hanya parameter selector store pada titik kode yang bersangkutan; nama satu huruf tidak menjadi izin umum untuk variabel lain, dan keputusan ini bukan kewajiban mengganti penamaan selector di seluruh repository tanpa permintaan. Penerapan urutan deklarasinya mengikuti pola selector store pada skill `pengelolaan-boilerplate`.
- Gunakan nama boolean yang mudah dibaca sebagai kondisi.
- Gunakan nama fungsi berupa tindakan yang menjelaskan apa yang dikerjakan atau dikembalikan.
- Hindari nama yang menyesatkan, termasuk nama fungsi yang menyiratkan operasi asynchronous, mutasi, atau validasi yang sebenarnya tidak dilakukan.
- Jangan memperpanjang nama secara berlebihan hingga justru sulit dibaca.

### 3. Jaga tanggung jawab dan ukuran unit kode

- Setiap fungsi, method, kelas, komponen, atau modul sebaiknya memiliki tujuan yang dapat dijelaskan dengan ringkas.
- Pecah unit kode ketika terdapat bagian dengan tanggung jawab, aturan, atau alasan perubahan yang benar-benar berbeda.
- Jangan memecah fungsi hanya untuk mencapai batas jumlah baris tertentu.
- Jangan membuat fungsi pembungkus yang hanya meneruskan argumen tanpa memberi makna, validasi, reuse, atau batas abstraksi yang berguna.
- Hindari kelas atau modul yang menggabungkan banyak urusan yang tidak berkaitan.
- Jangan memindahkan kode ke file baru hanya demi mengecilkan file; pertimbangkan kohesi, dependensi, dan kemudahan menemukan implementasi.

### 4. Sederhanakan alur tanpa menghilangkan kejelasan

- Utamakan alur yang mudah dibaca dari awal hingga akhir.
- Gunakan early return atau guard clause ketika membuat alur lebih datar dan jelas.
- Kurangi nested condition, callback bertingkat, dan percabangan berulang bila dapat disederhanakan tanpa mengaburkan aturan bisnis.
- Beri nama pada kondisi atau perhitungan yang kompleks jika nama tersebut memperjelas maksud.
- Gunakan struktur data atau pola kontrol yang paling sederhana dan sesuai dengan kasus.
- Jangan menggabungkan beberapa ekspresi menjadi satu baris hanya untuk menghemat baris kode.
- Pertahankan validasi, urutan operasi, penanganan error, dan batas efek samping yang memang dibutuhkan.

### 5. Kelola duplikasi secara tepat

- Bedakan duplikasi teks dari duplikasi perilaku. Dua blok yang mirip belum tentu memiliki kontrak yang sama.
- Satukan logika hanya ketika perilaku, validasi, efek samping, dan kebutuhan perubahannya memang sejalan.
- Pilih abstraksi terkecil yang memberi manfaat nyata dan mudah ditemukan oleh pemanggilnya.
- Jangan membuat helper, base class, generic, hook, service, atau layer tambahan hanya untuk menghindari beberapa baris kode.
- Jangan mengubah logika yang kebetulan mirip menjadi satu implementasi jika perbedaan kasusnya akan membuat abstraksi penuh kondisi khusus.
- Untuk boilerplate, template, snippet, generator, atau komponen bersama, gunakan skill `pengelolaan-boilerplate`.

### 6. Tulis nilai statis sekali pakai langsung di tempat pakai

- Literal statis berupa teks label, teks kosong, atau nilai tetap lain yang hanya dipakai tepat satu kali dalam satu unit kode ditulis langsung di tempat pakai; jangan dibuatkan konstanta pembungkus hanya untuk menamai satu kemunculan tersebut.
- Konstanta bernama tetap layak dibuat bila nilainya dipakai dua kali atau lebih, perlu dijaga konsisten antar-tempat, dihitung, bergantung pada nilai runtime, atau memikul makna domain khusus yang tidak terbaca dari tempat pakainya.
- Pola lama yang harus dihindari: konstanta label teks statis sekali pakai yang hanya memindahkan literal dari tempat pakai ke deklarasi bernama tanpa pemakaian ulang, perhitungan, atau makna tambahan; pembaca harus melompat ke deklarasi untuk mengetahui isi teksnya. Penggantinya yang diinginkan adalah teks itu sendiri ditulis langsung di tempat pakai.
- Batas penerapan: pola lama dan penggantinya dicatat sebagai keputusan pada titik kode yang bersangkutan; ambang pastinya adalah tepat satu kali pemakaian. Nilai yang dipakai ulang walau hanya dua kali, nilai yang dihitung, dan nilai runtime tetap mengikuti aturan butir sebelumnya, bukan keputusan ini.
- Contoh terpasang (ilustrasi, bukan norma khusus satu repository): pada layar profil pengguna, tiga label teks statis dipakai masing-masing satu kali dan kemudian ditulis langsung pada JSX di tempat tampilnya, yaitu teks keadaan kosong daftar aplikasi, judul bagian kelola aplikasi, dan label tombol form. Sebelumnya ketiganya berada pada konstanta bernama terpisah di dekat deklarasi komponen, dan konstanta itu dihapus oleh pengguna; pola penggantinya adalah literal teks pada JSX di `src/app/detail-profil.tsx:131`, `src/app/detail-profil.tsx:141`, dan `src/app/detail-profil.tsx:153` pada repository asal contoh ini.

### 7. Tulis komentar yang menambah informasi

- Utamakan kode yang menjelaskan dirinya melalui nama dan struktur.
- Tulis komentar untuk menjelaskan alasan, batasan, keputusan non-obvious, workaround, atau perilaku eksternal yang tidak tampak dari kode.
- Jangan menulis komentar yang hanya mengulang instruksi kode di baris berikutnya.
- Perbarui atau hapus komentar yang sudah tidak sesuai dengan implementasi, tetapi jangan menghapus komentar lama tanpa memastikan bahwa informasinya memang usang.
- Jangan menggunakan komentar untuk menyembunyikan diagnostic linter, masalah tipe, atau kode yang belum dipahami.

### 8. Pertahankan keamanan dan perilaku

- Jangan mengorbankan type safety, null safety, validasi input, penanganan error, atau cleanup resource demi kode yang lebih singkat.
- Jangan menambahkan `any`, cast paksa, suppression linter, ignore warning, atau nilai default palsu sebagai jalan pintas.
- Jangan menghapus log diagnostik, validasi, pemeriksaan batas, atau fallback tanpa izin dan bukti bahwa perubahan aman.
- Pertahankan kontrak fungsi, visibilitas API, format data tersimpan, urutan efek samping, serta perilaku asynchronous.
- Periksa lifecycle resource seperti timer, listener, subscription, koneksi, dan request saat memindahkan atau menyederhanakan kode.
- Jangan menambahkan optimasi seperti memoization atau cache tanpa kebutuhan yang jelas; jangan menganggap kode lebih rapi otomatis lebih cepat.

### 9. Bedakan export screen dan non-screen

- Pada modul TypeScript/JavaScript, file yang bukan screen atau route memakai named export berupa deklarasi fungsi (`export function Nama() {}`), bukan `export default`.
- Hasil pembungkus komponen (misalnya `memo(...)`) diekspor sebagai named export const, bukan default export.
- Hanya file screen atau route yang boleh memakai `export default`; sebagai contoh terpasang pada proyek Expo Router, file tersebut adalah file di dalam folder `src/app`.
- Deklarasi modul, plugin, dan file konfigurasi yang kontrak alatnya mewajibkan bentuk export lain tetap mengikuti kontrak tersebut.
- Aturan ini berlaku untuk kode baru dan kode yang sedang diubah; jangan mengubah bentuk export file lama di luar ruang lingkup tugas hanya demi aturan ini.

## Langkah

1. **Pahami ruang lingkup.** Tentukan file, fungsi, fitur, dan jenis pekerjaan yang diminta. Jangan memperluas perubahan ke seluruh proyek tanpa alasan.
2. **Baca konteks.** Periksa aturan proyek, struktur file, pemanggil, dependensi, tes, konfigurasi formatter/linter, dan implementasi sejenis.
3. **Pahami perilaku awal.** Catat tanggung jawab, input/output, efek samping, kondisi batas, penanganan error, dan kontrak yang harus dipertahankan.
4. **Temukan masalah konkret.** Tunjukkan bagian yang membingungkan, terlalu kompleks, memiliki penamaan buruk, atau menggandakan perilaku yang setara. Jangan merapikan sesuatu hanya karena berbeda dari selera pribadi.
5. **Pilih perubahan terkecil.** Utamakan perubahan lokal yang meningkatkan kejelasan tanpa membuat abstraksi atau memindahkan file yang tidak diperlukan.
6. **Terapkan secara bertahap.** Pertahankan diff tetap terfokus dan jangan mencampur refactoring kosmetik dengan perubahan fitur atau perbaikan bug yang tidak diminta.
7. **Periksa hasil.** Tinjau diff, pemanggil, kontrak, dan kemungkinan dampak pada alur lain. Pastikan tidak ada kode atau import yang tertinggal.
8. **Verifikasi.** Jalankan formatter, linter, pemeriksaan tipe, dan tes yang relevan menggunakan perintah serta lingkungan yang telah ditetapkan proyek. Jangan menjalankan build lokal jika aturan proyek melarangnya.
9. **Laporkan secara tepat.** Sebutkan bagian yang dirapikan, alasan perubahan, pemeriksaan yang benar-benar dijalankan, serta pemeriksaan yang belum dapat dilakukan.

## Pemicu penggunaan

- Pengguna meminta merapikan, menyederhanakan, atau meningkatkan keterbacaan kode.
- Pengguna meminta refactoring tanpa mengubah perilaku.
- Saat implementasi fitur, kode yang sedang dikerjakan mulai sulit dibaca atau memiliki struktur yang tidak konsisten.
- Code review menemukan masalah penamaan, kompleksitas, pembagian tanggung jawab, atau duplikasi logika.
- Pengguna meminta evaluasi apakah suatu abstraksi, pemecahan file, atau struktur fungsi sudah layak dipelihara.

## Yang tidak dilakukan

- Jangan melakukan refactoring massal tanpa permintaan atau alasan teknis yang kuat.
- Jangan mengubah perilaku, kontrak API, skema penyimpanan, navigasi, atau aturan bisnis ketika tugasnya hanya merapikan kode.
- Jangan mengejar jumlah baris minimum, batas panjang fungsi yang arbitrer, atau jumlah file tertentu.
- Jangan membuat abstraksi, helper, wrapper, interface, generic, atau layer baru tanpa manfaat yang dapat dijelaskan.
- Jangan menggabungkan logika yang hanya tampak mirip tetapi memiliki perilaku atau kebutuhan perubahan berbeda.
- Jangan mengganti gaya penamaan atau arsitektur proyek yang sudah konsisten tanpa alasan kuat.
- Jangan menghapus kode, komentar, log, atau validasi yang belum terbukti tidak diperlukan.
- Jangan mengubah konfigurasi formatter/linter atau menambahkan dependensi hanya untuk kepentingan kosmetik.
- Jangan menyatakan kode lebih aman, cepat, atau bebas bug hanya karena sudah dirapikan.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill.
2. Muat aturan proyek dan konvensi file terkait sebelum mulai merapikan kode.
3. Prioritaskan keterbacaan, maksud yang jelas, kohesi, dan kemudahan pemeliharaan daripada keringkasan.
4. Ikuti idiom bahasa, framework, dan konvensi proyek; jangan memaksakan satu gaya lintas teknologi.
5. Pastikan setiap perubahan memiliki alasan konkret dan tetap berada dalam ruang lingkup tugas.
6. Pertahankan perilaku, kontrak, validasi, type safety, null safety, penanganan error, log, dan lifecycle resource.
7. Hindari abstraksi berlebihan dan penggabungan logika yang perilakunya tidak benar-benar sama.
8. Gunakan formatter dan pemeriksaan statis yang sudah disediakan proyek; jangan menggantikan hasil alat dengan penilaian visual semata.
9. Tinjau diff dan jalankan pemeriksaan relevan sebelum menyatakan pekerjaan selesai. Laporkan pemeriksaan yang tidak dapat dijalankan secara jujur.
10. Bila pekerjaan utamanya menyangkut boilerplate atau konfigurasi linter tertentu, gunakan juga skill khusus yang sudah tersedia dan hindari menduplikasi tanggung jawabnya.
