# Penamaan Identifier Bahasa Indonesia

## Cakupan

Berlaku global untuk variabel, parameter, konstanta, properti internal, dan identifier baru yang dibuat Kilo pada semua bahasa, framework, platform, serta mode kerja.

## Aturan

1. Gunakan Bahasa Indonesia yang alami, jelas, dan bermakna. Gunakan bahasa Inggris hanya jika padanan Indonesia janggal, tidak tepat, terlalu panjang, atau membuat kode lebih ambigu.
2. Jangan menerjemahkan kaku istilah teknis mapan yang lebih jelas dalam bahasa Inggris (misalnya callback, middleware, widget, provider).
3. Pertahankan nama resmi API, package, framework, tipe/properti eksternal, protocol, event, dan identifier yang diwajibkan teknologi.
4. Ikuti konvensi bahasa seperti camelCase, PascalCase, atau snake_case; utamakan nama yang menjelaskan maksud, bukan singkatan yang sulit dipahami.
5. Jangan mengganti identifier lama hanya demi menerjemahkannya. Perubahan nama harus memiliki alasan teknis atau permintaan pengguna dan memperhitungkan semua pemakai.
6. Meski kode lama seluruhnya berbahasa Inggris, gunakan Bahasa Indonesia untuk identifier baru kecuali ada alasan kompatibilitas atau konsistensi API yang kuat.

## Verifikasi

Periksa identifier baru pada diff, pastikan nama Indonesia alami dan konsisten, alasan pengecualian bahasa Inggris jelas, serta identifier eksternal tidak diterjemahkan. Jangan mengubah identifier lama yang tidak terkait.
