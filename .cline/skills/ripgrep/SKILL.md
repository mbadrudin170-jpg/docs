---
name: ripgrep
description: Gunakan saat mencari teks atau kode di repository dengan ripgrep (rg), termasuk pola, filter file/tipe, konteks output, dan performa. Jika rg gagal atau tidak terpasang, gunakan grep/grep -r sebagai fallback. Muat saat pencarian simbol, teks, referensi, atau file menjadi bagian dari analisis dan debugging.
---

# Ripgrep

## Tujuan

Menstandarkan pencarian repository agar cepat, akurat, dan output terkendali.

## Pemeriksaan dan fallback

- Periksa rg dengan rg --version dan which rg.
- Jika tidak tersedia pada Ubuntu/Debian, instal ripgrep sesuai izin; instalasi system-wide Cloud Shell dapat hilang saat sesi baru.
- Kilo dapat memakai ~/.cache/kilo/bin/rg. Jika binary hilang, periksa lokasi /usr/bin/rg dan symlink yang digunakan. Jika tool tetap gagal, jalankan rg langsung melalui terminal atau gunakan grep/grep -r.
- Jangan mengulang tool yang gagal tanpa memeriksa penyebabnya.

## Perintah penting

- rg "pola" — cari dari direktori kerja.
- rg -n "pola" path — tampilkan nomor baris.
- rg -i "pola" — abaikan kapitalisasi.
- rg -w "kata" — cocokkan kata utuh.
- rg -F "teks" — pencarian literal.
- rg -e "pola1" -e "pola2" — beberapa pola OR.
- rg -v "pola" — keluarkan baris yang cocok.
- rg "pola" -g "*.dart" atau -t dart — filter file/tipe.
- rg "pola" -g "!*.g.dart" — kecualikan file.
- rg --hidden — sertakan file tersembunyi; -u/-uu melonggarkan aturan ignore.
- rg --files — daftar file yang dicakup.
- -A/-B/-C N — tampilkan konteks; -l nama file; -c jumlah match; -o bagian cocok; --max-count N batas per file; --json output JSON.

## Performa

Batasi direktori dan tipe file; hormati .gitignore; gunakan -u hanya jika perlu. Untuk file besar, gunakan --max-filesize. Batasi hasil dengan --max-count atau head. Jangan mencari di seluruh root besar tanpa filter.

## Pemicu

Gunakan untuk pencarian teks/kode, referensi simbol/variabel, analisis codebase, dan debugging.

## Jangan dilakukan

Jangan gunakan rg untuk mengedit file. Hindari binary kecuali memang perlu; gunakan -a hanya bila sesuai.

## Aturan wajib

- Gunakan Bahasa Indonesia.
- Utamakan rg untuk pencarian repository.
- Batasi output dan gunakan path/filter yang relevan.
- Jika rg gagal, gunakan fallback yang aman; jangan berhenti hanya karena tool pencarian tidak tersedia.
