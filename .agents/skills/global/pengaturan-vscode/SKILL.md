---
name: pengaturan-vscode
description: Gunakan saat mengonfigurasi pengaturan VS Code untuk proyek, terutama pengaturan Git (git.autofetch dan git.autofetchPeriod) serta pengaturan workspace lainnya di .vscode/settings.json.
---

# Pengaturan VS Code

## Tujuan

Menstandarkan cara mengonfigurasi pengaturan VS Code untuk proyek, khususnya pengaturan Git auto-fetch (`git.autofetch` dan `git.autofetchPeriod`) serta pengaturan workspace lainnya yang disimpan di `.vscode/settings.json`.

## Format yang dipakai

Pengaturan disimpan dalam file JSON `.vscode/settings.json`:

```json
{
  "git.autofetch": true,
  "git.autofetchPeriod": 180
}
```

## Pola

| Pengaturan | Tipe | Nilai default | Keterangan |
|---|---|---|---|
| `git.autofetch` | boolean | `false` | Saat `true`, VS Code akan otomatis mengambil perubahan dari remote secara background. |
| `git.autofetchPeriod` | number (detik) | `180` | Durasi antara setiap automatic git fetch saat `git.autofetch` diaktifkan. |

## Langkah

1. Buka file `.vscode/settings.json` di root proyek.
   - Di proyek ini, `.vscode` adalah symlink ke `docs/.vscode` (submodule git).
2. Tambahkan atau perbarui baris berikut:

```json
{
  "git.autofetch": true,
  "git.autofetchPeriod": 180
}
```

3. Simpan file. VS Code akan otomatis menjalankan `git fetch` sesuai interval yang ditetapkan.
4. Jika `.vscode` adalah symlink ke submodule (`docs/.vscode`), pastikan perubahan di-commit di submodule `docs` terlebih dahulu, bukan hanya di repo induk.

## Pemicu penggunaan

- Pengguna ingin mengaktifkan auto-fetch Git di VS Code.
- Pengguna ingin mengatur interval auto-fetch (`git.autofetchPeriod`) dalam detik.
- Pengguna ingin menyimpan pengaturan workspace proyek di `.vscode/settings.json`.

## Yang tidak dilakukan

- `git.autofetch` hanya menjalankan `git fetch`, **tidak** melakukan `git pull` atau `git push`.
- Jangan mengubah nilai `git.autofetchPeriod` ke angka terlalu kecil (di bawah 60 detik) karena dapat memicu autentikasi berulang jika remote membutuhkan kredensial.
- Jangan menempatkan secret, token, atau kredensial di `.vscode/settings.json`.

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill.
2. File `.vscode/settings.json` harus valid JSON (tanpa trailing comma).
3. Jika `.vscode` adalah symlink ke submodule, perbarui dan commit di submodule tersebut.
4. `git.autofetchPeriod` berisi durasi dalam **detik**, bukan menit.

## Referensi

- VS Code docs — Fetch commits: https://code.visualstudio.com/docs/sourcecontrol/repos-remotes
- Default `git.autofetchPeriod`: 180 detik
