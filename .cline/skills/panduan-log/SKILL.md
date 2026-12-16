---
name: panduan-log
description: Gunakan wajib pada setiap pekerjaan yang membuat atau mengubah fungsi, aksi store, handler, atau komponen, serta saat perlu menambah, mengubah, atau meninjau log diagnostik, termasuk kewajiban memakai logger bersama `log` dari `shared_react_native/src/log/logger.ts` pada setiap file yang ditambah log (bukan `console.*` baru), memakai `ambilPesanKesalahan` dari file yang sama untuk pesan error hasil tangkapan alih-alih derivasi manual atau pencatatan objek Error utuh, kewajiban menjadikan hanya nilai yang belum tersedia sebagai variabel sebagai variabel terlebih dahulu sebelum memasukkannya ke log tanpa membuat salinan variabel yang sudah ada, bentuk object shorthand berisi variabel saja dengan pengecualian sempit satu baris berkunci eksplisit untuk panjang variabel yang sudah ada atas permintaan eksplisit pengguna demi menghindari variabel antara khusus log, pemilihan variabel yang relevan, perlindungan data sensitif, dan larangan mengubah log lama tanpa izin.
---

# Panduan Log

## Tujuan

Menstandarkan log diagnostik pada kode proyek agar:

- setiap log langsung menunjukkan variabel dan nilai yang relevan dengan kejadian yang dicatat;
- setiap nilai yang akan dicatat yang belum tersedia sebagai variabel dijadikan variabel terlebih dahulu — termasuk nilai hasil ekspresi seperti akses properti, panjang array/string, konversi boolean, hasil panggilan helper/fungsi, dan nilai ternary — lalu variabel itulah yang dimasukkan ke log, sedangkan nilai yang sudah tersedia sebagai variabel dipakai langsung tanpa dibuatkan salinan, dengan pengecualian sempit satu baris untuk panjang variabel yang sudah ada hanya bila pengguna secara eksplisit meminta bentuk tanpa variabel antara pada titik log tersebut seperti diatur pada bagian Pola;
- bentuk log konsisten dan mudah ditelusuri kembali ke variabel aslinya di kode;
- tidak ada data sensitif, isi payload penuh, atau dump objek/array besar yang ikut tercetak;
- log lama yang sudah ada tidak berubah diam-diam saat log baru ditambahkan di sekitarnya;
- setiap file TypeScript/TSX yang ditambah log wajib mengimpor logger bersama `log` dari `shared_react_native/src/log/logger.ts` dan memakainya langsung — bukan `console.*` baru, bukan logger buatan sendiri per file — tanpa mengubah bentuk variabel yang dicatat, dan pesan error hasil tangkapan wajib diturunkan lewat `ambilPesanKesalahan` dari file yang sama, bukan ditulis manual per titik log;
- log lama yang sudah ada tidak ikut dimigrasi ke logger bersama tanpa izin eksplisit pengguna untuk log dan lokasi tersebut.

## Format yang dipakai

Setiap file yang ditambah log wajib mengimpor logger bersama dari `shared_react_native/src/log/logger.ts` (ekspor `log` di `shared_react_native/src/log/logger.ts:13`, berbasis `react-native-logs` di `shared_react_native/src/log/logger.ts:11`), lalu memanggilnya langsung dengan satu argumen object shorthand berisi variabel asli dalam scope pemanggil:

```ts
import { log } from '<jalur-relatif-dari-file-pemanggil-ke-root-proyek>/shared_react_native/src/log/logger';

// `namaVariabel` sudah tersedia sebagai variabel sehingga dipakai langsung.
// Nilai yang masih berupa ekspresi dijadikan variabel bantu terlebih dahulu.
const jumlahHasil = hasilGabungan.length;
const punyaUrl = !!track.url;

// Variabel yang sudah tersedia dan variabel bantu itu dimasukkan ke log.
log.info({ namaVariabel, jumlahHasil, punyaUrl });
```

Ketentuan bentuk ini:

- Impor memakai path relatif langsung ke file tersebut, disesuaikan dengan kedalaman folder file pemanggil (mis. `../../shared_react_native/src/log/logger` dari `src/app/pemutar-musik.tsx:17`, `../../../shared_react_native/src/log/logger` dari `src/app/(tabs)/explore.tsx:12`); jangan memakai alias `@shared` karena alias tersebut tidak terdaftar pada `tsconfig.json:5` (hanya `@/*` yang terdaftar), dan jangan mengimpor `react-native-logs` langsung untuk membuat logger sendiri per file.
- Logger dipakai langsung sebagai `log.debug(...)`/`log.info(...)`/`log.warn(...)`/`log.error(...)` sesuai cabang kejadian (`info` untuk hasil normal, `error` untuk cabang gagal seperti `src/app/(tabs)/explore.tsx:77`); jangan membuat namespace per area (`const log<Area> = log('...')`), helper `logUtama`, atau helper `log(namaNamespace)` baru — pola tersebut sudah tidak berlaku mengikuti entri logger bersama pada `MEMORI.md:119`, dan contoh namespace pada komentar `shared_react_native/src/log/logger.ts:4` jangan diikuti.
- Hanya variabel — tanpa string label, tanpa prefix titik seperti `[Modul.fungsi]`, dan tanpa metadata buatan seperti `tipe`, `fungsi`, atau `alasan`. Jangan menulis argumen kedua berupa string/label.
- Setiap nilai yang akan dicatat wajib sudah menjadi variabel sebelum panggilan log. Batasnya tegas: variabel bantu hanya dibuat bila nilai yang dimaksud **belum tersedia sebagai variabel** di dalam scope titik log. Bila nilai itu masih berupa ekspresi — akses properti (`track.id`), panjang (`hasil.length`, `streamUrl.length`), konversi (`!!track.url`, `String(...)`), hasil helper/fungsi (`ambilPesanKesalahan(e)`), ternary, literal bermakna, atau template string — buat variabel bantu untuknya pada pernyataan tersendiri sebelum log, lalu masukkan variabel itu ke object shorthand. Argumen log dilarang berisi nilai inline berbentuk `kunci: ekspresi`, akses properti, panggilan fungsi/helper, operator, ternary, ataupun literal, di luar pengecualian sempit panjang berkunci eksplisit atas permintaan eksplisit pengguna pada bagian Pola. Nilai yang sudah tersedia sebagai variabel sederhana dalam scope (misalnya parameter `peran` atau props `terlihat`) dipakai langsung apa adanya, misalnya `log.info({ peran, punyaHandler })`; dilarang membuat variabel salinan langsung yang hanya mengganti nama tanpa mengubah nilai, seperti `const peranTombol = peran;` atau `const tampilTerlihat = terlihat;`, hanya untuk mematuhi bentuk ini. Pengecualian hanya berlaku bila penyalinan langsung itu benar-benar menambah makna, misalnya nilai yang sama perlu dicatat dengan nama yang berbeda dari nama variabel aslinya karena nama aslinya ambigu pada titik log tersebut, dan alasan itu harus tampak dari konteks pemanggilan log.
- Nama properti pada objek adalah nama variabel aslinya, sehingga pembaca langsung tahu nilai variabel mana yang tercatat.
- Error hasil tangkapan (`catch`) wajib diturunkan menjadi variabel string lewat `ambilPesanKesalahan(e)` dari `shared_react_native/src/log/logger.ts:35` sebelum dicatat (mis. `const pesanKesalahan = ambilPesanKesalahan(e);` lalu `log.error({ pesanKesalahan })`); jangan mencatat objek error utuh seperti `{ e }` — objek `Error` selalu terserialisasi menjadi `{}` oleh logger sehingga pesannya hilang — dan jangan menulis ulang derivasi manualnya (ternary `instanceof Error`, konversi `String(...)`, pemeriksaan bentuk) di tiap titik log. Helper yang sama mencakup `Error` (message kosong memakai name), objek bermessage ala `DOMException` dari timeout yang tidak selalu `instanceof Error`, string, dan fallback `String(...)`. Panggil helper sebagai pernyataan tersendiri, bukan inline di dalam object literal log: `{ ambilPesanKesalahan(e) }` bukan sintaks properti yang valid, dan `{ pesanKesalahan: ambilPesanKesalahan(e) }` melanggar bentuk shorthand berisi variabel saja. Pengecualian: objek event non-error yang memang plain dan terserialisasi baik (mis. event error `expo-image` di `src/components/artwork.tsx:44`) tetap dicatat apa adanya bersama variabel relevan yang menyertainya.
- Satu log berisi hanya variabel yang diperlukan untuk menjelaskan titik tersebut; jangan mencetak seluruh variabel dalam scope, objek/array besar, payload lengkap, atau dump data sekaligus.
- Jangan menulis properti `lokasi` secara manual: plugin Babel lokal `babel-plugin-lokasi-log.js:1` (terdaftar di `babel.config.js:5`) menyisipkan `lokasi: "namaFile:baris"` untuk panggilan `debug`/`info`/`warn`/`error` pada variabel berawalan `log` — nama `log` dari logger bersama sudah memenuhi syarat itu.
- `console.log`/`console.error`/`console.warn`/`console.info` baru untuk log diagnostik dilarang pada file yang ditambah log; aturan ini berlaku untuk log yang ditambahkan, bukan izin memigrasi log lama (lihat Langkah dan Aturan wajib).

### Plugin Babel untuk Lokasi Log

Plugin Babel lokal `babel-plugin-lokasi-log.js` di root proyek menyisipkan properti `lokasi: "path/file.tsx:baris"` secara otomatis pada setiap pemanggilan `log.debug`/`log.info`/`log.warn`/`log.error` pada variabel `log`, sehingga tidak perlu menulis properti `lokasi` secara manual. Plugin ini didaftarkan di `babel.config.js` bersama preset `babel-preset-expo`. Opsi `printFileLine` bawaan `react-native-logs` versi 5.6.0 tidak berfungsi karena hanya muncul pada default konfigurasi internal tanpa pernah dibaca, sehingga plugin Babel adalah solusi yang tepat. Plugin membungkus argumen non-objek menjadi `{ nilai, lokasi }` dan tidak mengubah kode sumber lain. Properti `lokasi` disisipkan di akhir (bawah) semua properti objek log, bukan di awal, sehingga `lokasi` selalu muncul di bawah variabel lain dalam output log — perilaku ini diterapkan dengan operasi `push` pada `babel-plugin-lokasi-log.js:58`. Perubahan konfigurasi Babel memerlukan restart Metro bundler, bukan hanya reload JavaScript, dan tidak memerlukan rebuild native. Verifikasi dapat dilakukan dengan `@babel/core` transformSync untuk memastikan `lokasi` muncul pada baris pemanggilan yang benar dan berada di posisi paling bawah properti objek log.

## Pola

Contoh bentuk yang benar pada titik hasil pencarian (impor `log` dari `shared_react_native/src/log/logger.ts` sudah ada di kepala file):

```ts
const hasilGabungan = await cariLaguSemua(q);
const jumlahHasil = hasilGabungan.length;
log.info({ q, jumlahHasil });
```

Contoh bentuk yang benar pada handler ketukan lagu, termasuk penyamaran URL stream:

```ts
const { id, title, provider, youtubeId } = track;
const punyaUrl = !!track.url;
log.info({ id, title, provider, youtubeId, punyaUrl });

const streamUrl = await ambilUrlStreamYT(track.youtubeId);
const panjangStreamUrl = streamUrl.length;
log.info({ youtubeId, panjangStreamUrl });
```

Contoh bentuk yang benar untuk error hasil tangkapan (impor `ambilPesanKesalahan` dari `shared_react_native/src/log/logger.ts` bersama `log`):

```ts
catch (e) {
  const pesanKesalahan = ambilPesanKesalahan(e);
  log.error({ provider, pesanKesalahan });
  return;
}
```

Pengecualian sempit satu baris untuk panjang variabel, hanya bila pengguna secara eksplisit meminta bentuk satu baris tanpa variabel antara pada titik log tersebut demi menghindari variabel bantu yang hanya dipakai untuk log:

```ts
const daftarApk = daftarBaris.map(petakanBarisApk);
log.info({ jumlahApk: daftarApk.length });
```

Syarat pengecualian ini seluruhnya wajib terpenuhi: nilai yang dicatat hanya pembacaan panjang dari variabel lokal yang sudah ada pada titik log; kunci properti ditulis eksplisit dengan nama yang jelas seperti `jumlahApk`; nilai itu tidak dipakai lagi di tempat lain sehingga tidak perlu menjadi variabel biasa; dan tidak ada panggilan fungsi atau helper, konversi, operator, ternary, literal, atau template string di dalam argumen. Bentuk singkatan berisi akses properti seperti menulis nama variabel diikuti titik dan nama properti dalam satu kunci object shorthand tidak pernah valid, jadi jangan menuliskannya — bentuk berkunci eksplisit di atas itulah padanannya. Pengecualian ini tidak berlaku untuk akses properti lain, tidak berlaku tanpa permintaan eksplisit pengguna pada titik log tersebut, dan tidak memberi izin mengubah log lama lain. Contoh terpasang sebagai bukti, bukan syarat bagi repository lain: `log.info({ jumlahApk: daftarApk.length })` di `src/repo/apk-repo.ts:62`, diterapkan atas permintaan eksplisit pengguna untuk menghindari variabel antara khusus log dan terverifikasi lewat gerbang statis serta tes repo terkait pada saat diterapkan. Bila nilai panjang itu juga dipakai untuk cabang atau hasil fungsi, tetap buat variabel biasa dan masukkan variabelnya ke object shorthand.

Bentuk yang tidak dipakai:

```ts
// Console baru untuk log diagnostik — dilarang; log baru wajib lewat logger bersama.
console.log({ q, jumlahHasil });
console.error({ e });

// Label teks dan nilai yang dipisah argumen — selain variabel, dibuang.
log.info('[Explore.ketukLagu] mulai', { id: track.id });

// Nilai masih ekspresi inline di dalam argumen log — dilarang; jadikan variabel dulu.
// (Yang benar: const id = track.id; const punyaUrl = !!track.url; lalu log.info({ id, punyaUrl }).)
// Bentuk berkunci eksplisit untuk panjang saja mengikuti pengecualian sempit di atas.
log.info({ id: track.id, punyaUrl: !!track.url });

// Namespace/helper logger per area dan logger buatan sendiri per file — dilarang.
const logExplore = log('EXPLORE');

// Error tangkapan dicatat sebagai objek Error utuh — selalu terserialisasi {}, pesannya hilang.
log.error({ e });

// Derivasi pesan error ditulis manual berulang — wajib lewat ambilPesanKesalahan(e).
const pesanKesalahan = e instanceof Error ? e.message : String(e);
log.error({ provider, pesanKesalahan });

// Panggilan helper inline di dalam object literal — bukan properti valid / bukan variabel.
log.error({ provider, ambilPesanKesalahan(e) });

// Dump objek utuh / payload besar — dapat berisi URL bertanda tangan dan data berlebih.
log.info({ track });
log.info({ hasilGabungan });
```

## Log Kotlin/Java yang Diteruskan ke TypeScript

Log native Kotlin/Java yang perlu terlihat di terminal Metro wajib **diteruskan ke TypeScript**, bukan hanya ditulis ke logcat lewat `Log.d`/`Timber`/`println`, karena sesi pengembangan berjalan lewat tunnel Metro tanpa emulator/adb. Pola wajibnya mengikuti skill `expo-modules-native-integration` bagian **Meneruskan Log Native ke TypeScript**:

1. **Kelas pembantu tidak mengenal Expo.** Kelas non-`Module` menerima callback log lewat constructor dan memanggilnya di titik-titik penting; default callback no-op hanya boleh dipakai bila titik konstruksi satu-satunya benar-benar meneruskan callback modul.
2. **Kotlin `Module()` meneruskan callback ke `sendEvent`.** Daftarkan `Events("onLog")` di `ModuleDefinition`, kirim payload `{ titik, pesan }` yang sama persis dengan kunci yang didengarkan TypeScript, dan pastikan kegagalan pengiriman tidak menggagalkan fitur utama.
3. **TypeScript mendengarkan sekali di level modul.** Tipe payload dan listener `addListener('onLog', ...)`/`onNativeLog` yang sama didaftarkan satu kali saat wrapper dimuat, sebelum fungsi native mana pun dipanggil, lalu dicetak lewat logger bersama `log` (bukan `console.*` baru). Subscription listener log ini bersifat global selama aplikasi berjalan dan tidak dipasang ulang per panggilan.

Setiap fungsi Kotlin/Java baru atau yang diubah wajib berlog pada titik-titik berikut, dengan variabel relevan (nama dan nilai) pada setiap pesan:

- titik masuk fungsi dan ringkasan argumen yang aman;
- tepat sebelum operasi native/I/O yang dapat gagal (pembacaan field, pembuatan efek/objek sistem, buka berkas, panggilan SDK/library);
- hasil sesudah operasi dan cabang sukses, gagal, serta tanpa data/null/kosong;
- setiap blok `catch`/exception, termasuk exception yang semula ditelan diam-diam — exception tersebut wajib dicatat (pesan dan, bila aman, jenis/penyebabnya), tidak boleh dilewati dalam blok kosong.

Data sensitif wajib disamarkan sebelum diteruskan: token, cookie, header otorisasi, sandi, URL bertanda tangan, dan isi payload penuh diganti boolean ada/tidak, panjang nilai, jumlah item, atau marker. Log `Log.d`/`Timber` lokal boleh tetap ada sebagai pelengkap logcat, tetapi **tidak menggantikan** kewajiban penerusan ke TypeScript untuk diagnosis lewat Metro. Perubahan Kotlin dan pendaftaran `Events` hanya berlaku setelah APK/development build dibuat ulang; reload Metro/JavaScript saja tidak cukup.

## Langkah

1. **Baca konteks sebelum menulis log.** Baca aturan log proyek (mis. butir logging pada `AGENTS.md`), file target, dan log yang sudah ada di sekitar titik yang akan disentuh (`grep -nF -e "console." -e "log.debug" -e "log.info" -e "log.warn" -e "log.error" <file>`). Catat bentuk log existing dan apakah file target sudah mengimpor `log` dari `shared_react_native/src/log/logger.ts`; log lama tidak ikut berubah.
2. **Tentukan titik log yang memberi informasi baru.** Tempatkan log pada perubahan state, hasil akhir sebuah operasi, dan cabang sukses/gagal yang penting. Hindari log pada setiap langkah atau setiap ketikan jika isinya hanya mengulang nilai yang sama tanpa informasi baru.
3. **Jadikan hanya nilai yang belum tersedia sebagai variabel sebagai variabel, dari scope titik log tersebut.** Utamakan variabel asli yang sudah tersedia di tempat panggilan (parameter, hasil operasi, variabel status) dan pakai langsung apa adanya tanpa membuat salinan langsung; bila nilai yang ingin dicatat masih berupa ekspresi — bukan merekonstruksi nilai dari objek besar di dalam log — turunkan variabel bantu untuknya sebelum titik log (mis. `const id = track.id`, `const jumlahHasil = hasil.length`, `const punyaUrl = !!track.url`, `const panjangStreamUrl = streamUrl.length`, `const pesanKesalahan = ambilPesanKesalahan(e)` untuk error hasil tangkapan, variabel marker untuk ternary, hasil konversi `String(...)`). Variabel bantulah yang masuk ke log; ekspresinya tidak ditulis inline di dalam argumen log. Jangan membuat alias langsung seperti `const peranTombol = peran;` hanya untuk mengganti nama properti log. Bila pengguna secara eksplisit meminta satu baris tanpa variabel antara untuk panjang variabel yang sudah ada, ikuti pengecualian sempit pada bagian Pola untuk titik tersebut dan bukan langkah ini.
4. **Samarkan data sensitif sebelum mencatat, sebagai variabel.** Jangan mencetak kata sandi, token, cookie, atau URL bertanda tangan secara penuh. Ganti dengan bentuk yang tetap dapat ditelusuri perilakunya: boolean ada/tidak (`punyaUrl`), panjang string (`panjangStreamUrl`), atau marker (`'provided'`/`'missing'`) — hasil samaran itu pun dibuat menjadi variabel terlebih dahulu, bukan ditulis sebagai literal/ekspresi inline di dalam argumen log.
5. **Impor logger bersama bila belum ada.** Tambahkan atau pastikan `import { log } from '<jalur-relatif-sesuai-kedalaman-file>/shared_react_native/src/log/logger';` pada file target (tanpa alias `@shared` yang tidak terdaftar pada `tsconfig.json:5`), lalu pakai `log` itu langsung. Bila file `shared_react_native/src/log/logger.ts` tidak tersedia di checkout, laporkan hambatan tersebut — jangan diam-diam membuat logger lokal pengganti atau kembali ke `console.*` baru.
6. **Tulis log lewat logger bersama dalam bentuk object shorthand berisi variabel saja, kecuali pengecualian sempit pada langkah 3.** Sebelum memanggil log, pastikan setiap nilai yang akan dicatat sudah menjadi variabel (langkah 3; variabel yang sudah tersedia dipakai langsung tanpa salinan) — tidak ada ekspresi, akses properti, panggilan fungsi/helper, ternary, literal, atau template string yang ditulis inline sebagai nilai di dalam argumen. Panggil `log.info({...})`/`log.error({...})`/`log.debug({...})`/`log.warn({...})` dengan satu argumen object shorthand; setiap properti hanya berisi variabel, buang semua string label dan metadata buatan, dan jangan menulis properti `lokasi` manual (plugin Babel `babel-plugin-lokasi-log.js:1` yang menyisipkannya).
7. **Jangan mengubah log lama tanpa izin eksplisit.** Menambah log baru di dekat log lama tidak mengubah teks, bentuk, maupun keberadaan log lama, dan tidak memigrasi `console.*` lama ke `log.*`. Bila log lama dinilai tidak diperlukan atau bentuknya harus diubah, jelaskan alasannya dan minta persetujuan pengguna untuk log dan lokasi yang spesifik terlebih dahulu; izin mengedit kode di sekitarnya bukan persetujuan mengubah log.
8. **Verifikasi** sesuai bagian Verifikasi di bawah, lalu laporkan log baru yang ditambahkan beserta variabelnya.

## Pemicu penggunaan

- Setiap pekerjaan yang membuat atau mengubah fungsi, aksi store, handler, atau komponen TypeScript/JavaScript, Kotlin, atau Java — skill ini menjadi kandidat wajib pada pemindaian Skills-First untuk pekerjaan tersebut, bukan hanya bila tugas menyebut kata log.
- Pengguna meminta menambah log diagnostik pada suatu file/fungsi/handler — termasuk file TypeScript/TSX mana pun, yang wajib lewat logger bersama `shared_react_native/src/log/logger.ts`.
- Pengguna meminta log yang sudah ada dirapikan bentuknya menjadi variabel saja.
- Pengguna meminta setiap nilai yang masuk ke log dijadikan variabel terlebih dahulu bila belum tersedia sebagai variabel, atau meninjau log baru/lama agar tidak ada nilai ekspresi inline (properti, panjang, panggilan helper, ternary) di dalam argumen log dan tidak ada salinan variabel langsung yang memakai nama lain.
- Pengguna secara eksplisit meminta log satu baris tanpa variabel antara khusus log demi menghindari boilerplate, khususnya untuk panjang variabel yang sudah ada.
- Hasil operasi penting (pencarian, navigasi, pemuatan, jaringan, penyimpanan) perlu ditelusuri dari terminal/log runtime.
- Terjadi kegagalan yang penyebabnya hanya dapat dibedakan dari nilai variabel pada titik cabang tertentu.
- Meninjau apakah log pada kode yang disentuh sudah memenuhi standar logging proyek.

## Yang tidak dilakukan

- Jangan memakai `console.log`/`console.error`/`console.warn`/`console.info` untuk log diagnostik baru pada file TypeScript/TSX; jangan mengimpor `react-native-logs` langsung atau membuat `logger.createLogger` sendiri per file; jangan membuat namespace per area (`const log<Area> = log('...')`), helper `logUtama`, atau helper namespace baru.
- Jangan menulis ulang derivasi pesan error secara manual (ternary `instanceof Error`, konversi `String(...)`, atau pemeriksaan bentuk error) di tiap titik log dan jangan mencatat objek `Error` utuh (`{ e }`) untuk error hasil tangkapan; turunkan selalu lewat `ambilPesanKesalahan(e)` dari `shared_react_native/src/log/logger.ts:35`.
- Jangan menulis properti `lokasi` secara manual pada argumen log; plugin Babel lokal yang menyisipkannya.
- Jangan memigrasi log lama `console.*` ke `log.*` hanya karena skill ini mewajibkan logger bersama untuk log baru; migrasi tetap memerlukan izin eksplisit per log/lokasi.
- Jangan menambahkan string label, prefix titik, atau metadata buatan ke log baru.
- Jangan menulis nilai inline sebagai isi argumen log di luar pengecualian sempit panjang berkunci eksplisit atas permintaan eksplisit pengguna pada bagian Pola — bentuk `kunci: ekspresi`, akses properti (`track.id`), `.length`, panggilan fungsi/helper (`ambilPesanKesalahan(e)`), operator (`!!x`), ternary, literal bermakna (termasuk penanda hasil seperti `ditandai: false`), atau template string; jadikan setiap nilai yang **belum tersedia sebagai variabel** tersebut variabel pada pernyataan tersendiri sebelum panggilan log, lalu masukkan variabelnya sebagai object shorthand, dan pakai variabel yang sudah tersedia secara langsung tanpa membuat salinan langsung beralias lain. Log kosong `log.info({})` dilarang untuk log baru; bila titik masuk belum punya nilai, pasang log pada hasil bermakna terdekat yang sudah punya variabel (log kosong lama dibiarkan karena mengubahnya memerlukan izin khusus).
- Jangan mencetak seluruh isi scope, objek/array besar, payload respons penuh, atau daftar hasil sekaligus hanya agar log terlihat lengkap.
- Jangan mencetak nilai sensitif secara penuh: kata sandi, token, cookie, header otorisasi, atau URL bertanda tangan.
- Jangan menghapus, mengubah, memindahkan, atau merapikan log yang sudah ada tanpa izin eksplisit pengguna untuk log dan lokasi tersebut.
- Jangan mengganti negatif pembersihan log dengan sekadar memindahkannya ke file/lokasi lain; laporkan penilaian dan minta persetujuan bila penghapusan memang diusulkan.
- Jangan menambahkan log pada setiap baris atau setiap ketikan pengguna bila nilainya tidak berubah dan tidak memberi informasi baru. Pada kode Kotlin/Java, kewajiban log mencakup titik masuk, sebelum/sesudah operasi native/I/O, cabang sukses/gagal/tanpa data, dan setiap catch — bukan setiap baris pernyataan biasa; log yang hanya masuk logcat (`Log.d`/`Timber`/`println`) tanpa diteruskan ke TypeScript tidak memenuhi kewajiban diagnosis lewat Metro untuk modul yang lognya perlu terlihat di terminal Metro.
- Log yang hanya mencatat konstanta literal tetap — misalnya judul layar yang selalu sama — tidak memberi informasi diagnostik baru sehingga tidak perlu dipasang; bila konstanta itu hanya dipakai oleh log tersebut dan judul layar, tulis teks judul langsung pada tampilan dan hapus konstanta beserta lognya, hanya dengan izin eksplisit pengguna untuk log dan lokasi itu. Contoh terpasang sebagai bukti, bukan syarat bagi repository lain: teks Profil langsung pada `src/app/(tabs)/profil.tsx:133` sesudah penghapusan log judul statis atas permintaan eksplisit pengguna pada pekerjaan itu, sedangkan log lain di berkas yang sama tetap utuh.
- Jangan memakai log sebagai pengganti penanganan error; cabang gagal tetap harus ditangani (mis. kembali, menampilkan alert, atau meneruskan error sesuai kontrak fungsi).

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill. Nama resmi API/identifier existing dipertahankan apa adanya.
2. Setiap log baru pada file TypeScript/TSX wajib memakai logger bersama `{ log }` dari `shared_react_native/src/log/logger.ts`, diimpor dengan path relatif langsung ke file tersebut dan dipanggil langsung sebagai `log.debug(...)`/`log.info(...)`/`log.warn(...)`/`log.error(...)`; `console.*` baru untuk log diagnostik dilarang. Bila file logger bersama tidak tersedia di checkout, laporkan hambatannya — jangan membuat logger lokal pengganti atau fallback `console.*` tanpa izin pengguna.
3. Setiap log baru wajib menyertakan nama variabel dan nilainya, dalam bentuk object shorthand berisi variabel saja, dengan satu argumen — kecuali pengecualian sempit satu baris berkunci eksplisit untuk panjang variabel yang sudah ada atas permintaan eksplisit pengguna pada bagian Pola, yang syaratnya wajib terpenuhi seluruhnya.
4. Setiap nilai yang akan dicatat yang belum tersedia sebagai variabel wajib dijadikan variabel terlebih dahulu sebelum panggilan log, lalu variabel itulah yang dimasukkan ke log. Nilai yang masih berupa ekspresi — akses properti, `.length`, konversi (`!!x`, `String(...)`), hasil panggilan helper/fungsi, ternary/marker, literal bermakna termasuk penanda hasil (`ditandai: false`), atau template string — wajib diturunkan menjadi variabel bantu pada pernyataan tersendiri sebelum titik log; dilarang menulis nilai inline dalam argumen log dalam bentuk apa pun (`kunci: ekspresi`, `objek.properti`, panggilan fungsi, operator, ternary, literal). Nilai yang sudah tersedia sebagai variabel sederhana dalam scope dipakai langsung tanpa variabel salinan langsung; salinan langsung yang hanya mengganti nama (mis. `const peranTombol = peran;`) dilarang kecuali penyalinan itu terbukti menambah makna pada konteks titik log tersebut. Pengecualian sempit pada aturan ketiga di atas hanya mencakup pembacaan panjang dari variabel lokal yang sudah ada dengan kunci eksplisit atas permintaan eksplisit pengguna, dan tidak mencakup akses properti lain, panggilan fungsi, konversi, ternary, atau literal. Log kosong `log.info({})` dilarang untuk log baru; bila titik masuk belum punya nilai, pasang log pada hasil bermakna terdekat yang sudah punya variabel.
5. Error hasil tangkapan wajib dicatat lewat variabel string `pesanKesalahan` yang diturunkan dengan `ambilPesanKesalahan(e)` dari `shared_react_native/src/log/logger.ts:35` (diimpor bersama `log`); dilarang mencatat objek error utuh (`{ e }`), menulis ulang derivasi manualnya per titik, atau memanggil helper inline di dalam object literal log. Pengecualian hanya untuk objek event non-error yang plain dan terserialisasi baik, yang tetap boleh dicatat apa adanya bersama variabel relevan.
6. Pilih hanya variabel yang diperlukan pada titik log tersebut; jangan mencetak seluruh variabel dalam scope, objek/array besar, payload lengkap, atau dump data.
7. Data sensitif wajib disamarkan menjadi boolean, panjang nilai, atau marker sebagai variabel; nilai penuhnya tidak boleh masuk log.
8. Log lama dilarang diubah, dihapus, atau dimigrasi ke logger bersama tanpa izin eksplisit pengguna; bila dinilai tidak diperlukan, jelaskan alasannya dan minta persetujuan sebelum mengubahnya.
9. Identifier baru yang dibuat untuk keperluan log (mis. `jumlahHasil`, `punyaUrl`, `panjangStreamUrl`, `pesanKesalahan`) wajib berbahasa Indonesia yang alami mengikuti konvensi bahasa pemrograman.
10. Log ditempatkan pada titik perubahan/hasil/cabang penting dan bersifat singkat; hindari log berulang yang tidak memberi informasi baru.
11. Setiap perubahan log wajib diverifikasi dengan audit bentuk log file target dan pemeriksaan statis yang diwajibkan aturan repository.
12. Setiap fungsi Kotlin/Java baru atau yang diubah pada modul native wajib berlog pada titik masuk, sebelum/sesudah operasi native/I/O, cabang sukses/gagal/tanpa data, dan setiap catch, lalu meneruskan log tersebut ke TypeScript lewat pola `onLog` pada skill `expo-modules-native-integration` agar bug terlihat dari terminal Metro dalam satu APK — bukan hanya `Log.d`/`Timber`/`println` di logcat. Penerusan yang gagal tidak boleh menggagalkan fitur utama, dan data sensitif wajib disamarkan.

## Verifikasi

Setelah menambah atau mengubah log, jalankan pemeriksaan non-build yang relevan:

1. **Audit bentuk log:** `grep -nF -e "console." -e "log.debug" -e "log.info" -e "log.warn" -e "log.error" -e "shared_react_native/src/log/logger" <file-target>` — pastikan (a) file mengimpor `{ log }` dari `shared_react_native/src/log/logger.ts` dengan path relatif yang benar, (b) log baru hanya lewat `log.*` berisi object shorthand variabel tanpa label teks dan tanpa properti `lokasi` manual, tidak ada nilai ekspresi inline di dalam argumen log (bentuk `kunci: ekspresi`, akses properti, `.length`, panggilan fungsi/helper, operator, ternary, literal bermakna, atau template string) di luar pengecualian sempit panjang berkunci eksplisit atas permintaan eksplisit pengguna yang syaratnya terpenuhi seluruhnya menurut bagian Pola — setiap nilai yang berasal dari ekspresi sudah menjadi variabel sebelum panggilan dan variabel yang sudah tersedia dipakai langsung tanpa salinan langsung beralias lain, error tangkapan lewat `pesanKesalahan` dari `ambilPesanKesalahan(e)`, (c) tidak ada `console.*` baru, dan (d) log lama yang tidak disetujui perubahannya tetap utuh.
2. **Lint dan tipe:** jalankan pemeriksaan statis yang diwajibkan aturan repository untuk file yang diubah (mis. ESLint pada file target dan `tsc --noEmit` untuk proyek TypeScript).
3. **Runtime bila relevan:** bila log dimaksudkan untuk diagnosis runtime (mis. terminal Metro), sebutkan rangkaian variabel yang akan muncul pada tiap cabang (sukses, gagal, tanpa data) agar pengguna dapat mencocokkannya dengan output nyata. Jangan mengklaim cabang tertentu sudah teruji runtime bila pengguna belum menjalankannya.

## Checklist

- [ ] Konteks dibaca: aturan logging proyek, file target, log existing di sekitar titik perubahan, dan status impor logger bersama pada file target.
- [ ] File target mengimpor `{ log }` dari `shared_react_native/src/log/logger.ts` dengan path relatif yang benar (tanpa alias `@shared`), log baru memakainya langsung tanpa namespace/helper baru, dan tidak ada `console.*` baru.
- [ ] Log baru hanya berisi satu argumen object shorthand variabel asli; setiap nilai yang berasal dari ekspresi (properti, `.length`, konversi, panggilan helper/fungsi, ternary/marker, literal) sudah dijadikan variabel sebelum panggilan, nilai yang sudah tersedia sebagai variabel dipakai langsung tanpa salinan langsung, dan tidak ada nilai inline `kunci: ekspresi` di dalam argumen — kecuali pengecualian sempit panjang berkunci eksplisit atas permintaan eksplisit pengguna yang syaratnya terpenuhi seluruhnya menurut bagian Pola; tidak ada label teks, metadata buatan, argumen kedua, atau properti `lokasi` manual.
- [ ] Error hasil tangkapan dicatat lewat `pesanKesalahan` dari `ambilPesanKesalahan(e)`; tidak ada `{ e }`, derivasi ternary manual, atau panggilan helper inline di dalam object literal log.
- [ ] Variabel yang dicatat relevan dan minimal; tidak ada dump objek/array/payload utuh.
- [ ] Data sensitif disamarkan (boolean, panjang, atau marker), bukan nilai penuh.
- [ ] Log lama tidak berubah atau dimigrasi tanpa izin eksplisit pengguna.
- [ ] Audit `grep` bentuk log (`console.`/`log.`/impor logger) dan pemeriksaan statis relevan lolos.

## Rujukan di repository ini

- Logger bersama yang wajib dipakai: ekspor `log` di `shared_react_native/src/log/logger.ts:13` (impor `react-native-logs` di `shared_react_native/src/log/logger.ts:11`, `severity` `debug` saat `__DEV__` dan `error` di production di `shared_react_native/src/log/logger.ts:23`); contoh namespace pada komentar `shared_react_native/src/log/logger.ts:4` sudah tidak berlaku mengikuti `MEMORI.md:119`. Helper pesan error: ekspor `ambilPesanKesalahan` di `shared_react_native/src/log/logger.ts:35` (menangani `Error`, objek bermessage ala `DOMException`, string, dan fallback `String(...)`; diuji di `test/pesan-kesalahan.test.ts`). Plugin Babel lokal `babel-plugin-lokasi-log.js:1` (terdaftar di `babel.config.js:5`) menyisipkan properti `lokasi` untuk panggilan pada variabel berawalan `log`.
- Penerapan pada handler Explore: impor `{ ambilPesanKesalahan, log }` di `src/app/(tabs)/explore.tsx:12`, lalu `log.info`/`log.error` object shorthand di `src/app/(tabs)/explore.tsx:44`, `src/app/(tabs)/explore.tsx:52`, `src/app/(tabs)/explore.tsx:68`, `src/app/(tabs)/explore.tsx:73`, `src/app/(tabs)/explore.tsx:77`, `src/app/(tabs)/explore.tsx:90`, `src/app/(tabs)/explore.tsx:94`, `src/app/(tabs)/explore.tsx:102`, dan `src/app/(tabs)/explore.tsx:109` — termasuk penyamaran URL stream lewat `punyaUrl` dan `panjangStreamUrl`, serta pesan error tangkapan lewat `pesanKesalahan` dari `ambilPesanKesalahan(e)` di `src/app/(tabs)/explore.tsx:76` dan `src/app/(tabs)/explore.tsx:93`.
- Penerapan pada Pemutar Musik: impor `log` di `src/app/pemutar-musik.tsx:17`, lalu `log.info` object shorthand di `src/app/pemutar-musik.tsx:162`, `src/app/pemutar-musik.tsx:171`, `src/app/pemutar-musik.tsx:191`, dan `src/app/pemutar-musik.tsx:255`.
- Sisa `console.*` lama (bila ditemukan pada file target) adalah log lama: tidak diubah atau dimigrasi ke logger bersama tanpa izin eksplisit pengguna untuk log dan lokasi tersebut; kewajiban logger bersama pada skill ini berlaku untuk log yang ditambahkan.
- Preseden pola yang sama pada log diagnostik Wi-Fi/daftar sandi: object shorthand variabel asli tanpa metadata buatan, dengan data sensitif disamarkan marker — tercatat pada `MEMORI.md` entri log diagnostik 2026-12-07.
- Aturan global yang menjadi dasar skill ini: butir logging pada `AGENTS.md` repository (variabel relevan pada setiap log, larangan mencetak dump besar, dan larangan mengubah log lama tanpa izin eksplisit).
