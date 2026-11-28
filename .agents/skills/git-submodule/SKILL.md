---
name: git-submodule
description: Gunakan saat perlu membuat, memeriksa, memperbarui, sinkronisasi, atau menghapus git submodule (gitmodul) di proyek ini, termasuk submodule `docs`, pointer commit, dan status working tree.
---

# Git Submodule (Gitmodul)

## Tujuan

Menstandarkan pengelolaan git submodule agar pointer commit, konfigurasi `.gitmodules`, dan working tree tetap konsisten serta mudah diaudit.

## Lokasi file

- `.gitmodules` di root proyek (konfigurasi submodule).
- Direktori submodule (contoh: `docs/`).
- Metadata git internal: `.git/modules/<nama>/`.

## Submodule proyek ini

- `docs` → `https://github.com/mbadrudin170-jpg/docs.git`
  - Path: `docs/`
  - Branch yang dilacak: `main`
  - Berisi memori, skill, dan konfigurasi pendukung proyek.

## Perintah dasar

Status:
- `git submodule status`
- `git status --short`

Inisialisasi/clone:
- `git submodule update --init --recursive`

Sinkronisasi konfigurasi (setelah edit `.gitmodules`):
- `git submodule sync --recursive`

Pelacakan branch:
- Set branch yang dilacak: `git submodule set-branch --branch main docs` atau tambahkan `branch = main` di `.gitmodules` lalu `git submodule sync`.
- Perbarui ke commit terbaru branch yang dilacak: `git submodule update --remote --merge` (atau `--rebase`).

Perbarui pointer ke commit tertentu:
- `cd <path> && git checkout <commit> && cd .. && git add <path>`

## Aturan penanganan perubahan

- Submodule yang berada di commit berbeda dari yang tercatat di parent akan tampil sebagai modified (` M <path>`).
- Untuk merekam commit submodule baru di parent: `git add <path>` (jangan commit otomatis kecuali diminta).
- Untuk mengembalikan submodule ke commit tercatat: `git submodule update --init <path>` (tidak menghapus commit lokal).
- Jangan hapus direktori submodule secara manual; gunakan `git submodule deinit -f <path>` lalu `git rm -f <path>` bila benar-benar perlu.

## Pemicu penggunaan

Gunakan skill ini saat:
- Pengguna meminta menambah/mengubah/menghapus git submodule.
- Status menunjukkan submodule modified (` M docs`).
- Perlu sinkronisasi atau inisialisasi submodule baru.
- Perlu memperbarui pointer commit submodule di parent.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi.
2. Cek status dengan `git submodule status` dan `git status` sebelum bertindak.
3. Jangan commit otomatis; hanya stage bila diminta atau bila diperlukan untuk konsistensi.
4. Jangan menyalin isi submodule ke parent repo; pertahankan sebagai submodule.
5. Pastikan perubahan pointer submodule konsisten dengan commit yang di-checkout.
