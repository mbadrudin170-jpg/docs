---
name: pengaturan-vscode
description: Gunakan saat mengonfigurasi pengaturan workspace VS Code, terutama Git auto-fetch dan pengaturan di .vscode/settings.json. Skill ini menjelaskan field git.autofetch dan git.autofetchPeriod, format JSON, serta dampak symlink/submodule pada penyimpanan perubahan. Muat ketika pengguna meminta mengaktifkan auto-fetch, mengubah interval fetch, atau menata pengaturan workspace. Skill ini tidak mengatur operasi Git pull/push atau autentikasi remote.
---

# Pengaturan VS Code

## Tujuan dan lokasi

Pengaturan workspace proyek disimpan di .vscode/settings.json. Pada proyek ini, .vscode dapat berupa symlink ke docs/.vscode dalam submodule; periksa target sebelum mengedit.

## Pengaturan Git

- git.autofetch: boolean, default false. Jika true, VS Code menjalankan git fetch otomatis di latar belakang.
- git.autofetchPeriod: angka dalam detik, default 180, yaitu interval auto-fetch saat fitur diaktifkan.

Contoh pengaturan: git.autofetch = true dan git.autofetchPeriod = 180.

## Langkah

1. Periksa root workspace, keberadaan .vscode, dan apakah folder merupakan symlink.
2. Baca settings.json sebelum mengedit; pertahankan pengaturan yang sudah ada.
3. Ubah hanya field yang diminta dan pastikan JSON valid tanpa trailing comma.
4. Ingat bahwa auto-fetch hanya mengambil perubahan remote; tidak menjalankan pull atau push.
5. Jika file berada di docs/.vscode melalui submodule, perubahan menjadi bagian dari submodule docs dan pointer parent perlu ditangani sesuai instruksi Git proyek.
6. Verifikasi nilai, format JSON, dan lokasi aktual file.

## Pemicu

Gunakan saat mengaktifkan/mematikan auto-fetch, mengubah interval, atau mengelola settings.json workspace.

## Jangan dilakukan

Jangan mengartikan auto-fetch sebagai pull/push; jangan mengatur interval terlalu kecil (di bawah 60 detik) tanpa alasan karena dapat memicu autentikasi berulang; jangan menyimpan secret, token, atau kredensial di settings.json.

## Aturan wajib

- Gunakan Bahasa Indonesia.
- settings.json harus valid JSON.
- git.autofetchPeriod selalu dalam detik.
- Periksa symlink/submodule dan simpan perubahan pada target sebenarnya.
- Referensi: https://code.visualstudio.com/docs/sourcecontrol/repos-remotes
