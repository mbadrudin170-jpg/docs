# APK Scope Docs

Dokumentasi dan konfigurasi workspace proyek APK Scope (aplikasi pemutar musik lokal Flutter di root, serta dokumentasi terkait React Native Expo di `docs/`).

## Isi folder docs

| Path | Keterangan |
|------|------------|
| `AGENTS.md` | Aturan wajib untuk agent/asisten saat bekerja di proyek ini. |
| `MEMORI.md` | Catatan memori proyek (keputusan, konvensi, batasan, konfigurasi, referensi). |
| `.agents/rules` | Aturan kustom yang harus dipatuhi (baca sebelum mengedit file). |
| `.agents/skills/*/SKILL.md` | Skill khusus (musik-lokal, memori-proyek, data-dummy, pubspec-flutter, setup-tabs-expo-router, setup-tema-expo, musik-artwork, git-submodule, ripgrep, pencari-paket, struktur-pohon, penyiapan-workflow-android). |
| `.kilo/` | Konfigurasi Kilo (commands, agents, kilo.json). |
| `flutter/` | Konfigurasi Flutter (mis. `analysis_options.yaml`). |
| `musik/` | Referensi musik (jika ada). |
| `react_expo/` | Konfigurasi React Native Expo (eslint config, dll.). |
| `script/` | Script pembantu (mis. `buat_symlink.sh`, `build_apk`, `unduh-repo-github.sh`). |
| `skills/` | Salinan skill yang tersedia. |
| `.vscode/` | Konfigurasi VS Code. |
| `.gitignore`, `.prettierrc`, `keybinding.json` | Konfigurasi tooling. |

## Tujuan

Folder ini berisi dokumentasi, konfigurasi, dan skill yang digunakan untuk mengelola dan mengembangkan proyek APK Scope agar konsisten antar sesi.
