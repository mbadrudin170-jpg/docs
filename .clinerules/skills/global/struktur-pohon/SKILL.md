---
name: struktur-pohon
description: Gunakan saat perlu membuat, menampilkan, atau memperbarui struktur folder (pohon) dengan link yang bisa ditekan dan komentar ringkas di samping setiap folder (mis. untuk referensi proyek).
---

# Struktur Pohon

## Tujuan

Menstandarkan pembuatan struktur folder berbentuk pohon dengan tautan yang bisa ditekan dan komentar ringkas, agar mudah dinavigasi dan dipahami.

## Format yang dipakai

- Gunakan HTML `<pre>` agar tautan `<a href>` bisa ditekan (markdown code block tidak merender tautan).
- Komentar diletakkan setelah tautan dengan padding agar sejajar.
- Maksimal kedalaman 3 level agar tidak terlalu panjang (sesuaikan bila perlu).
- Hanya folder (tanpa file) agar ringkas; tambahkan file jika diminta.

## Pola (Python)

Gunakan skrip Python untuk menghasilkan pohon secara otomatis:

```python
import os, html
root = '.'
maxdepth = 3
prefix = 'lx-music-mobile'  # sesuaikan
comments = { 'src': 'Source', 'android': 'Android native', }  # isi sesuai kebutuhan
lines = ['.']
def build(path, depth, rel, prefix_indent):
    if depth > maxdepth: return
    try:
        entries = sorted(e for e in os.listdir(path) if e not in ('node_modules','.git','.bundle'))
    except OSError:
        return
    dirs = [e for e in entries if os.path.isdir(os.path.join(path, e))]
    for i, d in enumerate(dirs):
        last = i == len(dirs) - 1
        full = f"{prefix}/{rel+'/'+d if rel else d}".replace('//', '/')
        c = comments.get(d, '')
        connector = '└── ' if last else '├── '
        visible = prefix_indent + connector + d
        TARGET = 46
        pad = ' ' * max(1, TARGET - len(visible))
        suffix = (pad + '// ' + c) if c else ''
        lines.append(prefix_indent + connector + f'<a href="./{full}">{html.escape(d)}</a>{suffix}')
        child_indent = prefix_indent + ('    ' if last else '│   ')
        build(os.path.join(path, d), depth + 1, (rel+'/'+d if rel else d).lstrip('/'), child_indent)
build(root, 1, '', '')
html_doc = '<pre>\n' + '\n'.join(lines) + '\n</pre>\n'
open('struktur_file_referensi.md', 'w').write('# Struktur: ' + prefix + '\n\n' + html_doc)
```

## Langkah

1. Tentukan root folder dan prefix (path relatif dari file markdown).
2. Siapkan kamus `comments` untuk folder utama (opsional).
3. Jalankan skrip, periksa hasilnya.
4. Jika ingin menyertakan file, ubah `dirs` menjadi `entries` (semua) dan tampilkan file tanpa tautan.

## Pemicu penggunaan

- Pengguna meminta struktur/pohon folder.
- Perlu dokumentasi navigasi folder (referensi).
- Menambahkan link ke folder agar mudah dibuka.

## Yang tidak dilakukan

- Jangan ubah kode aplikasi; hanya file dokumentasi (.md).
- Jangan sertakan `node_modules`, `.git`, `.bundle`.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia.
2. Pastikan tautan relatif benar (relatif ke file markdown).
3. Jaga kedalaman maksimal agar tidak terlalu panjang.
