---
name: musik-artwork
description: Gunakan saat menangani artwork/cover album pada pemutar musik React Native Expo, termasuk ekstraksi embedded cover, cache file, fallback placeholder, dan batasan expo-media-library bucket id.
---

# Skill Musik Artwork (React Native Expo)

## Masalah utama

- `Asset.getAlbums()` mengembalikan **bucket id**, bukan MediaStore album id.
- URI `content://media/external/audio/albumart/<bucketId>` tidak valid dan memicu `FileNotFoundException: No media for album ...`.
- `expo-image` sering gagal membaca content URI tersebut.

## Solusi benar

1. Ekstrak cover embedded dari file audio via native `MediaMetadataRetriever.getEmbeddedPicture()`.
2. Simpan bytes ke cache aplikasi, gunakan URI `file://`.
3. Gunakan URI file lokal di state `artwork`.
4. Tambahkan fallback placeholder di UI.
5. Log error (jangan telan) untuk debugging.

## Pola kode

Salah:
```ts
const albums = await new Asset(a.id).getAlbums();
const albumId = albums[0]?.id;
albumArtUri = `content://media/external/audio/albumart/${albumId}`;
```

Benar:
```ts
const fileUri = await getEmbeddedArtwork(audioUri); // native module
albumArtUri = fileUri ?? undefined;
```

UI:
```ts
<Image
  source={artwork ? { uri: artwork } : require("@/assets/placeholder.png")}
  onError={(e) => console.log("img err", e)}
/>
```

## Catatan

- Pertahankan `expo-media-library` untuk daftar lagu dan `react-native-track-player` untuk pemutaran.
- Ganti hanya lapisan artwork.
- Jangan mock `expo-image` di test; uji artwork nyata.
```
