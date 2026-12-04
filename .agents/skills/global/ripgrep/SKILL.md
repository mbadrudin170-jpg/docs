---
name: ripgrep
description: Gunakan saat perlu mencari teks atau kode di repositori dengan ripgrep (rg), termasuk pola, filter file/tipe, konteks output, dan optimasi performa. Jika ripgrep gagal atau tidak terpasang, gunakan tool pencarian bawaan (`grep` / `grep -r`) sebagai fallback.
---

# Ripgrep

## Tujuan

Menstandarkan penggunaan ripgrep (`rg`) untuk pencarian teks/kode di proyek ini agar cepat, akurat, dan tidak membanjiri output.

## Pemuatan skill (penting)

Skill ini **tidak dimuat otomatis** saat tool pencarian gagal. Model hanya membaca skill ketika secara eksplisit memanggil `skill(name: "ripgrep")`. Sebelum mencari, pastikan skill sudah dimuat terlebih dahulu.

## Pemeriksaan dan instalasi

- Pastikan `rg` terpasang: `rg --version`.
- Jika tidak tersedia (Ubuntu/Debian): `sudo apt-get update && sudo apt-get install -y ripgrep`.
- Alternatif: `cargo install ripgrep` (memerlukan Rust toolchain).
- Catatan: perubahan system-wide di Cloud Shell bersifat ephemeral; instal ulang bila sesi baru.
- Jika tidak bisa instal, gunakan tool pencarian bawaan (`grep`).

## Pemecahan masalah tool (Kilo)

- Tool pencarian (glob/grep) memanggil binary `rg` di `~/.cache/kilo/bin/rg`.
- Jika binary hilang: `mkdir -p ~/.cache/kilo/bin && ln -sf /usr/bin/rg ~/.cache/kilo/bin/rg`.
- Jika tool tetap gagal meskipun `rg` terpasang, gunakan `rg` langsung via bash atau fallback `grep`.
- Selalu cek `which rg` dan `ls -la ~/.cache/kilo/bin/rg` sebelum menyalahkan skill.

## Pola perintah dasar

- `rg "pattern"` — cari di direktori kerja.
- `rg -n "pattern" path` — tampilkan nomor baris.
- `rg -i "pattern"` — case-insensitive.
- `rg -w "word"` — whole word.
- `rg -F "literal"` — string literal (tanpa regex).
- `rg -e "p1" -e "p2"` — beberapa pola (OR).
- `rg -v "pattern"` — invert match.

## Filter file

- `rg "pattern" -g "*.dart"` — glob include.
- `rg "pattern" -g "!*.g.dart"` — exclude file generated.
- `rg "pattern" -t dart` — filter tipe file.
- `rg "pattern" --hidden` — sertakan file hidden.
- `rg "pattern" -u` / `-uu` — abaikan sebagian/penuh aturan ignore.
- `rg --files` — daftar file yang akan dicari.

## Konteks dan output

- `-A N`, `-B N`, `-C N` — konteks baris.
- `-l` — hanya nama file.
- `-c` — jumlah match per file.
- `-o` — hanya bagian yang cocok.
- `--max-count N` — batasi match per file.
- `--json` — output JSON.
- `--sortr modified` — urutkan berdasarkan waktu modifikasi.

## Performa dan batasan

- Batasi path pencarian; hindari root besar tanpa filter.
- Gunakan `--max-filesize` untuk melewati file besar.
- Hormati `.gitignore`; gunakan `-u` hanya saat perlu.
- Batasi output dengan `--max-count` atau pipe ke `head`.

## Pemicu penggunaan

- Pengguna meminta pencarian teks/kode.
- Analisis atau debugging codebase.
- Menemukan referensi simbol/variabel.

## Yang tidak dilakukan

- Jangan gunakan `rg` untuk mengedit file.
- Jangan jalankan pada binary tanpa kebutuhan; gunakan `-a` jika perlu.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi.
2. Utamakan `rg` untuk pencarian teks di repositori.
3. Batasi output agar tidak membanjiri.
4. Jangan tambahkan komentar kecuali diminta.
