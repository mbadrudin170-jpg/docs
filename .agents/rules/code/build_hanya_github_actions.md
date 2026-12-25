# Build Hanya melalui GitHub Actions

## Cakupan

Berlaku untuk semua repository, bahasa, framework, dan jenis aplikasi.

## Aturan

1. Jangan menjalankan build, compile, bundle, packaging, atau menghasilkan artefak aplikasi secara lokal, termasuk Flutter, Gradle/Android, Expo/EAS, Xcode, web, desktop, backend, maupun script/task IDE yang memicunya.
2. Jangan memulai, menjalankan, rerun, membatalkan, atau mengendalikan workflow GitHub Actions secara langsung, termasuk melalui CLI, API, atau connector.
3. Commit/push yang secara eksplisit diminta pengguna boleh dilakukan sesuai aturan Git. Workflow yang terpicu otomatis merupakan efek samping tindakan yang disetujui; jangan meminta persetujuan ulang hanya karena itu. Jika trigger dapat diverifikasi, beri tahu workflow yang mungkin berjalan.
4. Jangan mengubah workflow atau konfigurasi build tanpa permintaan eksplisit. Jika perintah diragukan memicu build/workflow, periksa dahulu dan jangan jalankan sebelum jelas.
5. Pemeriksaan non-build yang aman diperbolehkan, seperti analisis statis, lint, typecheck tanpa output, format, serta pembacaan source/config/log. Pastikan test/check tidak memicu build atau proses berat.

## Alur dan pelaporan

Kerjakan perubahan, jalankan pemeriksaan non-build yang relevan, lalu lakukan hanya tindakan Git yang diminta. Laporkan pemeriksaan yang dilakukan/gagal/tidak dijalankan, status workflow hanya jika telah diperiksa, dan nyatakan bahwa build/artefak belum terbukti berhasil sampai hasil Actions diverifikasi. Jangan mengklaim build berhasil tanpa bukti run.
