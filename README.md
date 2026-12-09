# Sidik jari unduhan Ofisku

Daftar sidik jari (SHA-256) resmi untuk berkas di **https://ofisku.id/unduh**.
Daftar ini sengaja disimpan di luar server ofisku.id. Jadi, bila suatu saat server dibobol dan installer diganti,
sidik jari berkas palsu tidak akan cocok dengan daftar di sini. Kolom "Pindai antivirus" menautkan hasil pemindaian
berkas yang sama persis (berdasarkan SHA-256) oleh sekitar 70 antivirus di VirusTotal; 0 berarti tidak ada temuan.

Versi terbaru: **Ofisku 1.3.0**. Daftar lengkap ada di [SHA256SUMS](SHA256SUMS), versi lama di folder [versi/](versi/).

| Berkas | SHA-256 | Pindai antivirus |
|---|---|---|
| `EmailQu_1.1.0_amd64.deb` | `4a3c59c8866c35d2e62b2d6955f1c0d6f7f17a5cefa656128a3a409083d02714` | - |
| `EmailQu_1.1.0_x64-setup.exe` | `cf7d8f2153ee96213b0c18302cb399b3c48ad711577c6b8c7cb0ee31292e40c6` | - |
| `Ofisku_1.3.0_amd64.AppImage` | `5a12e857713c1374bdbfd8b29ed1fbd2e8cdde0e0d67082c5f5f05f844e1f9a6` | - |
| `Ofisku_1.3.0_amd64.deb` | `c9d031d53f6baa72dd55b7983e88a06a8020ec477ae445e152ae9e0eb85e3c1c` | - |
| `Ofisku_1.3.0_android.apk` | `e43952d8e9a3ff9fd83370c5aa3cd35a266ff0716447c8515377bbf1e44568c6` | - |
| `Ofisku_1.3.0_universal.app.tar.gz` | `415e6532f4838b15ed279d669a8c4544df651d9a5ce1e61a344db9a32dc74568` | - |
| `Ofisku_1.3.0_universal.dmg` | `c404c4f60a6a3bbe54df8ce417fc5c554d0f1e3a8506120c4a1daaa5767a62d9` | - |
| `Ofisku_1.3.0_x64-setup.exe` | `ee389a8fb2d64840c6c7c29f83859165175fae1df378b81481994c9be6f7142a` | - |
| `PDFTool_1.0.0_amd64.AppImage` | `b19b901e2e8c94320f502740249f6ca3e5468f933ac8ffc558e500f53db38eef` | - |
| `PDFTool_1.0.0_amd64.deb` | `21bfb58088fa52c79a487d8bdefba196292a245bd8199ee26c7c35a26b291364` | - |
| `PDFTool_1.0.0_universal.dmg` | `31b337c08b0324f13814e0a5628f36d2d0529613cb4427d7c0de883a91c2a41b` | - |
| `PDFTool_1.0.0_x64-setup.exe` | `82419ce7e43a97df6f75404929f8299a3f6b6712a0f6173fa5747d74159c6d1f` | - |

## Cara mencocokkan

Hitung sidik jari berkas yang Anda unduh, lalu bandingkan dengan tabel di atas. **Semua huruf dan angkanya harus sama persis.**
Bila berbeda, jangan pasang berkas itu dan kabari kami lewat https://ofisku.id.

**Windows** (PowerShell, di folder Downloads):

```powershell
Get-FileHash .\Ofisku_*_x64-setup.exe
```

**macOS** (Terminal):

```sh
shasum -a 256 ~/Downloads/Ofisku_*_universal.dmg
```

**Linux** (unduh juga berkas SHA256SUMS dari repo ini ke folder yang sama):

```sh
sha256sum --ignore-missing -c SHA256SUMS
```

**Android.** APK Ofisku selalu ditandatangani dengan sertifikat yang sama. Sidik jari SHA-256 sertifikatnya:

`b221f12f1e9e283ce4a71d1953793dd2b9eeb8842b5614ebfbd89b82b1c14ce4`

Android sendiri menolak memasang pembaruan yang ditandatangani sertifikat lain di atas Ofisku yang sudah terpasang.

## Pemeriksaan otomatis

[![Periksa unduhan ofisku.id](https://github.com/idedugame/ofisku-checksums/actions/workflows/periksa.yml/badge.svg)](https://github.com/idedugame/ofisku-checksums/actions/workflows/periksa.yml)

GitHub Actions di repo ini mencocokkan berkas di ofisku.id dengan daftar ini: tiap jam (ukuran berkas, sidik jari di halaman unduh,
dan tujuan tautan unduh) dan tiap hari (mengunduh setiap berkas dan menghitung SHA-256-nya).
