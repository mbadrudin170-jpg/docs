# Aturan Penamaan Identifier Bahasa Indonesia

## Tujuan
Menjaga agar nama variabel dan identifier yang dibuat Kilo mudah dipahami oleh pengguna berbahasa Indonesia, konsisten, dan tetap alami secara teknis.

## Cakupan
Berlaku global untuk seluruh repository, bahasa pemrograman, framework, platform, dan mode kerja Kilo (Ask, Code, dan mode lain yang menggunakan instruksi workspace).

## Aturan Wajib
1. Setiap variabel, parameter, konstanta, properti internal, dan identifier baru yang dibuat Kilo wajib menggunakan bahasa Indonesia yang alami dan jelas.
2. Gunakan bahasa Inggris hanya jika padanan bahasa Indonesia terdengar janggal, tidak tepat secara makna, terlalu panjang, atau justru membuat kode lebih sulit dipahami.
3. Jangan menerjemahkan secara kaku istilah teknis yang sudah lazim dan lebih jelas dalam bahasa Inggris. Pengecualian ini harus berdasarkan kewajaran istilah, bukan kebiasaan menulis semua identifier dalam bahasa Inggris.
4. Pertahankan nama resmi API, package, framework, tipe eksternal, properti library, protocol, event, serta identifier yang diwajibkan kontrak teknologi. Jangan mengubah identifier eksternal demi menerjemahkannya.
5. Ikuti konvensi penamaan bahasa pemrograman, seperti `camelCase`, `PascalCase`, atau `snake_case`; aturan bahasa Indonesia tidak mengubah format tersebut.
6. Utamakan nama yang menjelaskan maksud dan peran data, bukan singkatan yang sulit dimengerti.
7. Jangan mengganti nama identifier lama hanya untuk menerjemahkannya. Perubahan nama yang sudah ada harus memiliki alasan teknis atau permintaan pengguna, serta memperhitungkan seluruh pemakaiannya.
8. Saat menambah kode di sekitar implementasi yang sudah ada, prioritaskan konsistensi bahasa Indonesia. Jika pola lama seluruhnya berbahasa Inggris, jangan otomatis menyalin pola tersebut; gunakan bahasa Indonesia untuk identifier baru kecuali ada alasan kompatibilitas atau konsistensi API yang kuat.
9. Sebelum menyelesaikan perubahan, periksa identifier baru yang dibuat dan pastikan semuanya mengikuti aturan ini. Jika ada nama bahasa Inggris, pastikan pengecualiannya memang beralasan.

## Contoh
| Hindari jika padanan Indonesia alami | Utamakan |
|---|---|
| `userName` | `namaPengguna` |
| `userList` | `daftarPengguna` |
| `isLoading` | `sedangMemuat` |
| `totalPrice` | `totalHarga` |
| `currentIndex` | `indeksSaatIni` |
| `selectedItem` | `itemTerpilih` |
| `password` | `kataSandi` |
| `isConnected` | `terhubung` |

Bahasa Inggris tetap tepat untuk istilah yang tidak memiliki padanan Indonesia yang wajar atau merupakan istilah teknis mapan, misalnya `callback`, `middleware`, `widget`, `provider`, atau nama API resmi.

## Verifikasi
- Periksa semua identifier baru pada diff.
- Pastikan penamaan Indonesia mudah dipahami dan konsisten dengan gaya bahasa pemrograman.
- Pastikan tidak ada API atau identifier eksternal yang diterjemahkan.
- Jangan mengubah identifier lama yang tidak terkait hanya demi memenuhi aturan ini.
