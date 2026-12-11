---
name: panduan-log
description: Gunakan saat perlu menambah, mengubah, atau meninjau log diagnostik pada kode proyek, termasuk bentuk object shorthand berisi variabel saja, pemilihan variabel yang relevan, perlindungan data sensitif, larangan mengubah log lama tanpa izin, serta pemakaian logger bersama react-native-logs per namespace (logUtama/helper log, variabel berawalan log, dan lokasi file:baris dari plugin Babel) bila tersedia di proyek.
---

# Panduan Log

## Tujuan

Menstandarkan log diagnostik pada kode proyek agar:

- setiap log langsung menunjukkan variabel dan nilai yang relevan dengan kejadian yang dicatat;
- bentuk log konsisten dan mudah ditelusuri kembali ke variabel aslinya di kode;
- tidak ada data sensitif, isi payload penuh, atau dump objek/array besar yang ikut tercetak;
- log lama yang sudah ada tidak berubah diam-diam saat log baru ditambahkan di sekitarnya;
- bila proyek menyediakan logger bersama, log baru memakai namespace logger area tersebut tanpa mengubah bentuk variabel yang dicatat.

## Format yang dipakai

Bentuk baku log baru adalah object shorthand berisi variabel asli dalam scope pemanggil:

```js
console.log({ namaVariabel, variabelLain });
```

Ketentuan bentuk ini:

- Hanya variabel — tanpa string label, tanpa prefix titik seperti `[Modul.fungsi]`, dan tanpa metadata buatan seperti `tipe`, `fungsi`, atau `alasan`.
- Nama properti pada objek adalah nama variabel aslinya, sehingga pembaca langsung tahu nilai variabel mana yang tercatat.
- Satu log berisi hanya variabel yang diperlukan untuk menjelaskan titik tersebut; jangan mencetak seluruh variabel dalam scope, objek/array besar, payload lengkap, atau dump data sekaligus.

## Pola

Contoh bentuk yang benar pada titik hasil pencarian:

```ts
const hasilGabungan = await cariLaguSemua(q);
const jumlahHasil = hasilGabungan.length;
console.log({ q, jumlahHasil });
```

Contoh bentuk yang benar pada handler ketukan lagu, termasuk penyamaran URL stream:

```ts
const { id, title, provider, youtubeId } = track;
const punyaUrl = !!track.url;
console.log({ id, title, provider, youtubeId, punyaUrl });

const streamUrl = await ambilUrlStreamYT(track.youtubeId);
const panjangStreamUrl = streamUrl.length;
console.log({ youtubeId, panjangStreamUrl });
```

Contoh bentuk yang benar untuk error hasil tangkapan:

```ts
catch (e) {
  console.error({ e });
  return;
}
```

Bentuk yang tidak dipakai:

```ts
// Label teks dan nilai yang dipisah argumen — selain variabel, dibuang.
console.log('[Explore.ketukLagu] mulai id=', track.id, 'title=', track.title);

// Dump objek utuh / payload besar — dapat berisi URL bertanda tangan dan data berlebih.
console.log({ track });
console.log({ hasilGabungan });
```

## Langkah

1. **Baca konteks sebelum menulis log.** Baca aturan log proyek (mis. butir logging pada `AGENTS.md`), file target, dan log yang sudah ada di sekitar titik yang akan disentuh (`grep -n "console\." <file>`). Catat bentuk log existing agar log baru konsisten dan log lama tidak ikut berubah.
2. **Tentukan titik log yang memberi informasi baru.** Tempatkan log pada perubahan state, hasil akhir sebuah operasi, dan cabang sukses/gagal yang penting. Hindari log pada setiap langkah atau setiap ketikan jika isinya hanya mengulang nilai yang sama tanpa informasi baru.
3. **Pilih variabel yang relevan dari scope titik tersebut.** Utamakan variabel asli yang tersedia di tempat panggilan (parameter, hasil operasi, variabel status), bukan merekonstruksi nilai dari objek besar. Turunkan variabel bantu seperlunya bila nilai yang dicatat adalah simpulan langsung (mis. `jumlahHasil = hasil.length`, `punyaUrl = !!track.url`, `panjangStreamUrl = streamUrl.length`).
4. **Samarkan data sensitif sebelum mencatat.** Jangan mencetak kata sandi, token, cookie, atau URL bertanda tangan secara penuh. Ganti dengan bentuk yang tetap dapat ditelusuri perilakunya: boolean ada/tidak (`punyaUrl`), panjang string (`panjangStreamUrl`), atau marker (`'provided'`/`'missing'`).
5. **Tulis log dalam bentuk object shorthand.** Setiap properti hanya berisi variabel; buang semua string label dan metadata buatan dari log baru tersebut.
6. **Jangan mengubah log lama tanpa izin eksplisit.** Menambah log baru di dekat log lama tidak mengubah teks, bentuk, maupun keberadaan log lama. Bila log lama dinilai tidak diperlukan atau bentuknya harus diubah, jelaskan alasannya dan minta persetujuan pengguna untuk log dan lokasi yang spesifik terlebih dahulu; izin mengedit kode di sekitarnya bukan persetujuan mengubah log.
7. **Verifikasi** sesuai bagian Verifikasi di bawah, lalu laporkan log baru yang ditambahkan beserta variabelnya.

## Pemicu penggunaan

- Pengguna meminta menambah log diagnostik pada suatu file/fungsi/handler.
- Pengguna meminta log yang sudah ada dirapikan bentuknya menjadi variabel saja.
- Hasil operasi penting (pencarian, navigasi, pemuatan, jaringan, penyimpanan) perlu ditelusuri dari terminal/log runtime.
- Terjadi kegagalan yang penyebabnya hanya dapat dibedakan dari nilai variabel pada titik cabang tertentu.
- Meninjau apakah log pada kode yang disentuh sudah memenuhi standar logging proyek.

## Yang tidak dilakukan

- Jangan menambahkan string label, prefix titik, atau metadata buatan ke log baru.
- Jangan mencetak seluruh isi scope, objek/array besar, payload respons penuh, atau daftar hasil sekaligus hanya agar log terlihat lengkap.
- Jangan mencetak nilai sensitif secara penuh: kata sandi, token, cookie, header otorisasi, atau URL bertanda tangan.
- Jangan menghapus, mengubah, memindahkan, atau merapikan log yang sudah ada tanpa izin eksplisit pengguna untuk log dan lokasi tersebut.
- Jangan mengganti negatif pembersihan log dengan sekadar memindahkannya ke file/lokasi lain; laporkan penilaian dan minta persetujuan bila penghapusan memang diusulkan.
- Jangan menambahkan log pada setiap baris atau setiap ketikan pengguna bila nilainya tidak berubah dan tidak memberi informasi baru.
- Jangan memakai log sebagai pengganti penanganan error; cabang gagal tetap harus ditangani (mis. kembali, menampilkan alert, atau meneruskan error sesuai kontrak fungsi).

## Aturan wajib

1. Selalu gunakan bahasa Indonesia dalam komunikasi dan isi skill. Nama resmi API/identifier existing dipertahankan apa adanya.
2. Setiap log baru wajib menyertakan nama variabel dan nilainya, dalam bentuk object shorthand berisi variabel saja.
3. Pilih hanya variabel yang diperlukan pada titik log tersebut; jangan mencetak seluruh variabel dalam scope, objek/array besar, payload lengkap, atau dump data.
4. Data sensitif wajib disamarkan menjadi boolean, panjang nilai, atau marker; nilai penuhnya tidak boleh masuk log.
5. Log lama dilarang diubah atau dihapus tanpa izin eksplisit pengguna; bila dinilai tidak diperlukan, jelaskan alasannya dan minta persetujuan sebelum mengubahnya.
6. Identifier baru yang dibuat untuk keperluan log (mis. `jumlahHasil`, `punyaUrl`, `panjangStreamUrl`) wajib berbahasa Indonesia yang alami mengikuti konvensi bahasa pemrograman.
7. Log ditempatkan pada titik perubahan/hasil/cabang penting dan bersifat singkat; hindari log berulang yang tidak memberi informasi baru.
8. Setiap perubahan log wajib diverifikasi dengan audit bentuk log file target dan pemeriksaan statis yang diwajibkan aturan repository.

## Verifikasi

Setelah menambah atau mengubah log, jalankan pemeriksaan non-build yang relevan:

1. **Audit bentuk log:** `grep -n "console\." <file-target>` — pastikan log baru hanya berisi variabel (object shorthand) tanpa label teks, dan log lama yang tidak disetujui perubahannya tetap utuh.
2. **Lint dan tipe:** jalankan pemeriksaan statis yang diwajibkan aturan repository untuk file yang diubah (mis. ESLint pada file target dan `tsc --noEmit` untuk proyek TypeScript).
3. **Runtime bila relevan:** bila log dimaksudkan untuk diagnosis runtime (mis. terminal Metro), sebutkan rangkaian variabel yang akan muncul pada tiap cabang (sukses, gagal, tanpa data) agar pengguna dapat mencocokkannya dengan output nyata. Jangan mengklaim cabang tertentu sudah teruji runtime bila pengguna belum menjalankannya.

## Checklist

- [ ] Konteks dibaca: aturan logging proyek, file target, dan log existing di sekitar titik perubahan.
- [ ] Log baru hanya berisi object shorthand variabel asli; tidak ada label teks atau metadata buatan.
- [ ] Variabel yang dicatat relevan dan minimal; tidak ada dump objek/array/payload utuh.
- [ ] Data sensitif disamarkan (boolean, panjang, atau marker), bukan nilai penuh.
- [ ] Log lama tidak berubah tanpa izin eksplisit pengguna.
- [ ] Audit `grep console.` dan pemeriksaan statis relevan lolos.

## Rujukan di repository ini

- Penerapan bentuk ini pada handler Explore: `src/app/(tabs)/explore.tsx:42`, `src/app/(tabs)/explore.tsx:50`, `src/app/(tabs)/explore.tsx:66`, `src/app/(tabs)/explore.tsx:71`, `src/app/(tabs)/explore.tsx:74`, `src/app/(tabs)/explore.tsx:78`, dan `src/app/(tabs)/explore.tsx:85` — seluruhnya object shorthand variabel, termasuk penyamaran URL stream lewat `punyaUrl` dan `panjangStreamUrl`.
- Preseden pola yang sama pada log diagnostik Wi-Fi/daftar sandi: object shorthand variabel asli tanpa metadata buatan, dengan data sensitif disamarkan marker — tercatat pada `MEMORI.md` entri log diagnostik 2026-12-07.
- Aturan global yang menjadi dasar skill ini: butir logging pada `AGENTS.md` repository (variabel relevan pada setiap log, larangan mencetak dump besar, dan larangan mengubah log lama tanpa izin eksplisit).
