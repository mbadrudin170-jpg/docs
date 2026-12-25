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

Mirror tabstop (pakai `$1` yang sama di beberapa baris → nilai identik):

```
"final _${1:nama}Controller = TextEditingController();",
"final _${1:nama}FocusNode = FocusNode();",
```

Inferensi tipe — bila variabel diinisialisasi langsung, cukup `final` tanpa tipe (jangan `late`):

```
"final _${1:nama}Controller = TextEditingController();"
```

Hanya bungkus bagian yang dinamis (mis. nama variabel), bukan seluruh deklarasi:

```
"final _${1:nama}Controller = TextEditingController();"   // benar
"final ${1:_namaController} = TextEditingController();"    // kurang tepat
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

## Pitfall (dari pengalaman)

Hal-hal yang sering bikin snippet rusak, wajib dihindari:

1. **Trailing comma pada JSON** — koma setelah entri/array terakhir (mis. `"description": "...",` lalu `}`, atau `"$0",` lalu `]`) membuat JSON tidak valid. Hapus koma terakhir sebelum `}`/`]` di file `.code-snippets`.
2. **Koma ganda `,,`** — terjadi bila koma ditulis di dalam default placeholder **dan** sebagai literal di luarnya (mis. `${1:  leading: ...,}` + `,`). Cukup satu koma saja.
3. **`}` di dalam default placeholder** — karakter `}` (mis. pada `() {}`) akan menutup placeholder terlalu awal sehingga output jadi `{ , }` atau terpotong. Hindari brace di default; pilih default tanpa brace (mis. `onTap: null`). Bila benar-benar perlu, escape `}` jadi `\}` (di file JSON tulis `\\}` karena `\}` adalah escape tidak valid dalam JSON).
4. **Escape JSON** — `\}` tidak valid dalam JSON; gunakan `\\}` agar string snippet berisi `\}`.
5. **Salah lokasi saat memakai snippet** — snippet widget/method ditempatkan di dalam kelas (mis. `_HomeState`), bukan di dalam `build` atau di tengah ekspresi, agar struktur kode tidak rusak.
6. **Verifikasi** — setelah mengedit, validasi JSON (mis. `python3 -c "import json;json.load(open('<file>'))"`) dan cek tidak ada `,,` atau `{ , }` pada output default.
7. **Membungkus blok ber-brace sebagai satu placeholder** — bila user minta membungkus blok yang mengandung `{}` (mis. `IconButton(... onPressed: () {...})`) jadi satu tabstop, `}` di dalamnya **wajib** di-escape (`{\}` → di JSON `\\}`), dan letakkan `$0` di luar placeholder. Ikon/nama di dalam blok tidak bisa jadi tabstop terpisah (nested tabstop hanya untuk placeholder non-brace).
8. **Nested tabstop** — tabstop bersarang di dalam placeholder non-brace diperbolehkan, mis. `${2:return ${3:Placeholder()};}` (placeholder `$3` di dalam `$2`). Output default tetap `return Placeholder();`.
9. **Default widget** — untuk snippet `Widget custom`, default widget sebaiknya `Placeholder()` (bukan `Container()`), dan seluruh `return ...;` dapat dibungkus placeholder agar mudah diganti.
10. **Jangan edit berdasarkan tampilan read yang ter-cache** — kadang tool read menampilkan isi lama; verifikasi dengan `sed -n`/`cat -A` sebelum edit agar `oldString` cocok.
11. **Hanya bungkus bagian dinamis** — bungkus nama variabel saja (mis. `_${1:nama}Controller`), bukan seluruh deklarasi atau tipe.
12. **Inferensi tipe** — untuk variabel yang diinisialisasi langsung, pakai `final` tanpa tipe dan tanpa `late`.
13. **Mirror tabstop** — pakai `$1` yang sama di beberapa baris untuk mengisi nilai identik (mis. controller + focus node dengan nama sama).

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
- Jangan meninggalkan trailing comma sebelum `}`/`]` (JSON jadi tidak valid).
- Jangan menulis koma di dalam default placeholder sekaligus literal di luarnya (menyebabkan `,,`).
- Jangan menaruh `}` di dalam default placeholder tanpa escape (output jadi `{ , }`/terpotong); pilih default tanpa brace atau escape `\\}`.
- Jangan menaruh snippet method/widget di dalam `build` atau di tengah ekspresi.
- Jangan membungkus blok ber-brace (`{}`) jadi satu placeholder tanpa escape `}` (output terpotong).
- Jangan memakai `Container()` sebagai default widget `Widget custom`; gunakan `Placeholder()`.
- Jangan membungkus seluruh deklarasi/tipe; cukup bagian dinamis (nama variabel).
- Jangan pakai `late`/tipe eksplisit bila variabel diinisialisasi langsung.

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
10. Cegah trailing comma, koma ganda `,,`, dan `}` tak-escape di dalam default placeholder.
11. Saat memakai snippet, letakkan di lokasi yang benar (dalam kelas, bukan dalam `build`/ekspresi).
12. Untuk blok ber-brace yang dibungkus placeholder, escape `}` (`\\}` di JSON) dan taruh `$0` di luar placeholder.
13. Default `Widget custom` memakai `Placeholder()`; bungkus `return ...;` sebagai placeholder bila diminta.
14. Bungkus hanya bagian dinamis (nama variabel), pakai inferensi tipe (`final` tanpa tipe/`late`), dan mirror `$1` untuk deklarasi terkait (controller + focus node).
