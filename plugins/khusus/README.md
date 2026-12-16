# Sumber skill plugin Khusus

Folder ini menyimpan sumber skill yang dikemas ke plugin ChatGPT **Khusus**. Folder ini terpisah dari `.agents/skills/` yang digunakan Kilo Code, sehingga file di sini tidak didaftarkan pada indeks skill Kilo dan tidak disalin oleh generator Cline.

## Berkas

- `manifest-sinkronisasi.json` — pemetaan eksplisit antara sumber skill di repo `docs` dan tujuan di plugin.
- `skills/asisten-custom/SKILL.md` — pengarah skill ChatGPT Khusus.
- `skills/sinkronisasi-skill-plugin/SKILL.md` — prosedur membandingkan dan menyinkronkan sumber repo ke plugin.

Enam skill teknis yang sudah ada di plugin menggunakan sumber dasar dari `.agents/skills/global/` atau `skills/react_expo/` dan strategi adaptasi ChatGPT. Skill lain yang belum memiliki pemetaan tetap dipertahankan sebagai skill plugin-native/legacy; sinkronisasi tidak menghapus atau menimpanya.

## Aturan pemeliharaan

1. Ubah sumber di repo ini terlebih dahulu, bukan langsung mengedit salinan plugin.
2. Saat menambah skill ke plugin, daftarkan sumber dan tujuan tepatnya pada `manifest-sinkronisasi.json`.
3. Gunakan strategi `copy` untuk skill ChatGPT-native yang bisa disalin langsung dan `adapt` untuk skill Kilo Code yang perlu disesuaikan dengan kemampuan ChatGPT.
4. Setelah memperbarui plugin, baca ulang file plugin dan pastikan hasilnya sesuai sumber serta seluruh file di luar cakupan tetap dipertahankan.
5. Jangan menghapus skill atau pemetaan tanpa permintaan eksplisit.
