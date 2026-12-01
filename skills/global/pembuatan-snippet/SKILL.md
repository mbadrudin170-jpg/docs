---
name: pembuatan-snippet
description: Gunakan saat perlu membuat, memperbarui, atau memeriksa snippet editor (VS Code .code-snippets) untuk Dart/Flutter maupun TypeScript/JavaScript/Expo, termasuk format JSON, tabstop, choice, dan transform nama file.
---

# Pembuatan Snippet

## Tujuan

Menstandarkan cara membuat dan memperbarui snippet editor (`.code-snippets`) di proyek ini agar konsisten, mudah dipakai, dan sesuai konvensi yang sudah ada (Flutter maupun Expo).

## Format yang dipakai

Snippet proyek ini memakai format JSON `.code-snippets` (VS Code), dengan struktur tiap entri:

```json
{
  "Judul Snippet": {
    "scope": "dart",
    "prefix": "/prefix",
    "body": ["baris1", "baris2", "$0"],
    "description": "deskripsi singkat snippet"
  }
}
```

Aturan format:

- `scope` — bahasa/tipe file target. Contoh: `dart`, `typescript`, `javascript`, `md`, `snippets`, atau gabungan dipisah koma. **Wajib ada pada setiap snippet.**
- `prefix` — teks pemicu; proyek ini memakai awalan `/` (mis. `/freezed_model`, `/widget`).
- `body` — array string; setiap elemen satu baris. Gunakan tabstop `$1`, `$2`, … dan `$0` sebagai kursor akhir. Bagian yang bisa berubah (mis. nama variabel, tipe, judul) **wajib** memakai tabstop `$1`/`$2`/… agar snippet bisa dipakai di berbagai situasi. Setiap tabstop **wajib** diberi nilai default/contoh, mis. `${1:variabel}`, `${2:Container()}`, agar snippet langsung punya contoh yang bisa diisi ulang.
- `description` — deskripsi singkat satu kalimat.
- Setiap entri dipisah koma; file dibungkus `{ ... }`.

## Pola

Tabstop dan placeholder (wajib beri nilai default/contoh):

```
"${1:variabel}", "${2:Container()}", "$0"
```

Hindari tabstop kosong tanpa default (mis. `$1`) — selalu tulis `${1:contoh}`.

Pilihan (choice) — memakai `|`:

```
"\"scope\": \"${2|dart,typescript,javascript,md|}\""
```

Transform nama file (PascalCase dari nama file):

```
"${TM_FILENAME_BASE/(?:^|_)([a-z])/${1:/upcase}/g}"
```

Transform untuk mengambil bagian depan nama file (mis. `foo_state` → `Foo`):

```
"${TM_FILENAME_BASE/^(.*?)_state$/${1:/capitalize}/g}"
```

Snippet pembuat snippet (meta) yang sudah ada di `docs/.vscode/custom.code-snippets`:

```json
"Buat Snippet Baru": {
  "scope": "snippets",
  "prefix": "/buat_snippet",
  "body": [
    "\"${1:nama_snippet}\": {",
    "  \"scope\": \"${2|dart,typescript,javascript,md|}\",",
    "  \"prefix\": \"/${3:prefix}\",",
    "  \"body\": [",
    "    \"$4\",",
    "    \"$0\"",
    "  ],",
    "  \"description\": \"${5:deskripsi snippet}\"",
    "}"
  ],
  "description": "Membuat definisi snippet baru di file .code-snippets"
}
```

## Langkah

1. Tentukan file tujuan. Snippet proyek ini berada di `docs/.vscode/` (mis. `flutter.code-snippets`, `freezed.code-snippets`, `custom.code-snippets`). Jika belum ada, buat file baru dengan ekstensi `.code-snippets`.
2. Baca file tujuan terlebih dahulu agar tidak menimpa entri yang sudah ada.
3. Tentukan `scope` sesuai bahasa target (Dart untuk Flutter, `typescript`/`javascript` untuk Expo). `scope` wajib diisi, jangan dikosongkan.
4. Tentukan `prefix` dengan awalan `/` agar konsisten.
5. Susun `body` sebagai array baris; gunakan `$1`, `$2`, … untuk tabstop dan `$0` untuk kursor akhir. Setiap bagian yang dapat berubah (nama variabel, tipe, judul, dsb.) wajib jadi tabstop **dan diberi nilai default/contoh**, mis. `${1:variabel}`, `${2:Container()}`.
6. Gunakan choice `${n|a,b|}` bila ada beberapa opsi, dan transform `TM_FILENAME_BASE` bila snippet perlu mengikuti nama file.
7. Tambahkan `description` singkat.
8. Pastikan sintaks JSON valid (koma antar entri, tanda kutip, penutup kurung).
9. Simpan file.

## Pemicu penggunaan

- Pengguna meminta membuat snippet baru.
- Pengguna meminta memperbarui atau memperbaiki snippet yang sudah ada.
- Perlu memeriksa konsistensi format snippet (scope, prefix, tabstop, transform).

## Yang tidak dilakukan

- Jangan menaruh snippet di luar `docs/.vscode/` tanpa alasan yang jelas.
- Jangan membuat snippet tanpa `scope`.
- Jangan menulis nilai yang seharusnya dinamis (nama variabel, tipe, judul) sebagai teks tetap; jadikan tabstop `$1`/`$2`/….
- Jangan memakai tabstop kosong tanpa nilai default/contoh (mis. `$1`); selalu `${1:contoh}`.
- Jangan memakai prefix tanpa `/` (jaga konsistensi dengan snippet yang ada).
- Jangan menghasilkan JSON yang tidak valid (koma/kutip/kurung).
- Jangan menimpa entri snippet yang sudah ada tanpa membaca file terlebih dahulu.
- Jangan memakai tabstop tanpa `$0` sebagai kursor akhir pada snippet interaktif.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi snippet (deskripsi/komentar).
2. Baca file `.code-snippets` tujuan sebelum mengedit.
3. Setiap snippet **wajib** memiliki `scope`; snippet tanpa `scope` tidak valid.
4. `scope` harus sesuai bahasa target (Flutter → `dart`; Expo → `typescript`/`javascript`).
5. `prefix` diawali `/`.
6. `body` berupa array string, satu elemen per baris, diakhiri `$0` bila interaktif.
7. Bagian yang bisa berubah (nama variabel, tipe, judul) wajib memakai tabstop `$1`/`$2`/… **dan diberi nilai default/contoh** (mis. `${1:variabel}`, `${2:Container()}`) agar snippet dapat dipakai di berbagai situasi.
8. Gunakan choice `${n|a,b|}` dan transform `TM_FILENAME_BASE` sesuai kebutuhan.
9. Pastikan JSON valid setelah diedit.