# ShaderGue

Shader pack ringan dan sederhana untuk Minecraft Java Edition, memakai format shader pack Iris/OptiFine.

> **Status:** versi awal. Sintaks shader sudah dicek compile di browser (WebGL, dengan penyesuaian), tetapi **belum dites di dalam game**.

## Fitur

- Bayangan matahari dan bulan
- Warna cahaya mengikuti waktu (oranye saat matahari terbit/terbenam, kebiruan saat malam)
- Cahaya obor yang hangat
- Daun, rumput, bunga, dan tanaman bergoyang
- Saturasi, kontras, dan vignette

## Kebutuhan

- Minecraft Java Edition 26.3
- [Fabric Loader](https://fabricmc.net/use/)
- [Sodium](https://modrinth.com/mod/sodium) dan [Iris](https://modrinth.com/mod/iris) versi 26.3

Tidak mendukung Bedrock Edition.

## Instalasi

1. Pasang Fabric Loader untuk 26.3.
2. Masukkan Sodium dan Iris ke folder `mods`.
3. Unduh [shaders.zip](shaders) dan masukkan ke folder `shaderpacks` (jangan diekstrak).
4. Di game, buka **Options → Video Settings → Shader Packs**, lalu pilih `ShaderGue`.

## Pengaturan

Bisa diubah lewat menu pengaturan shader di game.

| Opsi | Fungsi | Default | Pilihan |
| --- | --- | --- | --- |
| `SUN_STRENGTH` | Kekuatan cahaya matahari | 0.75 | 0.25 – 1.25 |
| `TORCH_STRENGTH` | Kekuatan cahaya obor | 1.0 | 0.5 – 1.5 |
| `WAVE_STRENGTH` | Kekuatan goyangan tanaman | 1.0 | 0.0 – 2.0 |
| `SATURATION` | Saturasi warna | 1.15 | 0.8 – 1.5 |
| `VIGNETTE` | Gelap di tepi layar | 0.25 | 0.0 – 0.4 |

## Struktur

```
shaders/
├── common.glsl               # fungsi goyang dan distorsi bayangan
├── gbuffers_terrain.vsh/.fsh # pencahayaan blok
├── shadow.vsh/.fsh           # peta bayangan
├── final.vsh/.fsh            # warna akhir
├── block.properties          # daftar blok yang bergoyang
└── shaders.properties        # menu pengaturan
```

## Keterbatasan

- Air, langit, dan awan belum punya efek khusus.
- Dasar air kemungkinan terlihat gelap karena air ikut menghasilkan bayangan.
- Sebagian tanaman, termasuk yang tinggi dua blok, belum bergoyang.
- Iris 1.12.x menambahkan dukungan Vulkan. Kalau shader gagal dimuat, coba ganti **Graphics API** ke **OpenGL**.

## Melaporkan bug

Buka issue dan sertakan versi Minecraft, Iris, dan Sodium, kartu grafis, screenshot, serta `logs/latest.log`.
