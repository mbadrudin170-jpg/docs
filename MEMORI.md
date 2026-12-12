# Memori Pengguna dan Proyek

### Gambaran Umum

Anda berada di Indonesia dan menggunakan Chromebook tanpa Linux Development Environment. Anda mengembangkan aplikasi terutama melalui Google Cloud Shell dan menguji hasilnya pada ponsel Android. Anda banyak mengerjakan aplikasi Android dengan Expo/React Native dan Flutter, serta mengelola kode melalui GitHub.

### Alur Kerja dan Preferensi Teknis

Untuk permintaan repositori, Anda ingin repositori yang dapat dibaca diperiksa terlebih dahulu dan tidak ingin diminta izin tambahan hanya untuk membacanya. Skill, commands, dokumen, dan aturan dikelola di repo `docs`, sementara repositori proyek mengarah ke sana melalui symlink. Anda tidak lagi menggunakan repo `workspace`.

Untuk pembangunan aplikasi, Anda memilih GitHub Actions dan tidak ingin Flutter, Expo, Gradle, atau EAS dijalankan untuk build lokal di Cloud Shell. Anda juga meminta workflow tidak dipicu otomatis dan file workflow tidak diubah kecuali diminta. Saat menganalisis perubahan repo, Anda menginginkan pemeriksaan aturan, riwayat commit, serta bukti yang relevan; jangan mengubah kode kecuali Anda memintanya.

### Komunikasi dan Bantuan Kode

Anda menginginkan jawaban dalam bahasa Indonesia, ringkas tetapi jelas, tanpa penjelasan yang terlalu panjang. Untuk analisis kode, Anda menyukai rujukan file dan nomor baris seperti `src/file.tsx:50`, bukan tautan webview.

Anda meminta nama variabel dan kode berbahasa Indonesia bila terasa wajar. Hindari `// eslint-disable-next-line` sebagai jalan pintas, jangan mengedit paket Expo secara manual bila tersedia perintah instalasi yang menjaga kompatibilitas SDK, dan gunakan alat Kilo untuk mengedit alih-alih Python. Perubahan aturan, skill, atau commands harus dilakukan di repo `docs`.

### Proyek `scan_wifi`

Anda mengembangkan aplikasi pemindai dan penganalisis Wi-Fi berbasis Expo, React Native, TypeScript, dan Expo Router di `mbadrudin170-jpg/scan_wifi`. Konteks proyek mencakup Expo SDK 58, React 19.3.0, tab bawah di `src/components/app-tabs.tsx`, layar utama `src/app/index.tsx`, serta tema Light, Dark, dan Auto.

Anda ingin aplikasi memiliki UI sendiri, menyimpan jaringan dan riwayat di sisi aplikasi, dan sebisa mungkin tidak bergantung pada prompt kredensial sistem. Proyek menggunakan Zustand, SQLite, dan validasi Zod; modul native yang disebut adalah `WifiScanner` di `src/lib/wifi-scanner.native.ts`.

Anda membangun APK melalui workflow GitHub Actions `android-debug.yml`, dengan skrip `docs/script/build_apk`, pilihan “Development Debug”, dan ref `main`. Anda sedang memperkuat pemeriksaan TypeScript, ESLint, Kotlin, dan ProGuard secara bertahap; fokus lint yang Anda sebut meliputi keamanan runtime, performa, kondisi yang tidak perlu, dan penggunaan `any`.

### Proyek Aplikasi Lain

Anda juga pernah mengembangkan `admin_wifi` dengan Flutter, Riverpod generator, Supabase, dotenv, dan `sqflite_common_ffi_web`; salah satu tujuan fiturnya adalah daftar perangkat yang terhubung ke Wi-Fi dengan informasi seperti IP, MAC, vendor, dan RSSI.

Untuk `apk_scope`, Anda membuat aplikasi Expo pendeteksi pustaka APK dengan nama dan slug `apk_scope`, skema `apkscope`, serta analisis lokal maupun server; area yang disebut mencakup `modules/installed-apps`, `src/app/detail-kode.tsx`, dan `src/app/analysis/[analysisId].tsx`.

Anda juga mengeksplorasi `music-r` dan `music-f` untuk aplikasi musik pribadi: YouTube untuk menemukan musik dan pemutaran offline untuk mendengarkan, dengan pemutaran latar belakang sebagai kebutuhan.

### Desain dan Pemilihan Pustaka

Anda membandingkan pendekatan Expo/React Native dan Flutter, termasuk cara membuat widget serta komponen UI kustom, dan pernah mengevaluasi React Native Paper, Tamagui, FlashList, serta Expo Native Tabs.

Anda ingin navigasi yang konsisten dan mudah dibaca, komponen yang mudah dipelihara, serta pemeriksaan yang membantu mencegah masalah runtime. Anda juga tertarik pada pola komponen seperti `SizedBox`, AppBar, Column, dan Card di React Native.

### Riset dan Referensi Teknis

Saat meneliti kode atau pustaka, Anda menginginkan sumber resmi ketika perilaku teknis belum pasti dan lebih memilih paket yang masih dipelihara daripada yang sudah lama tidak diperbarui.

Untuk referensi GitHub, alur yang Anda minta mencakup membaca README, mencari dengan beberapa kata kunci, menyaring berdasarkan kategori, framework, dan bahasa yang relevan—misalnya TypeScript, Java, Kotlin, Objective-C++, dan Ruby untuk Expo—serta mengurutkan hasil berdasarkan jumlah bintang. Anda juga pernah meminta agar folder `referensi_github` dibaca.
