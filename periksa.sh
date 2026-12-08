#!/bin/bash
# Mencocokkan berkas di https://ofisku.id/unduh dengan daftar di repo ini.
#   bash periksa.sh cepat  → ukuran berkas (HEAD), sidik jari yang tampil di halaman unduh, tujuan tautan unduh
#   bash periksa.sh penuh  → seperti cepat + unduh setiap berkas dan hitung SHA-256-nya
set -u
MODE=${1:-cepat}
B=https://ofisku.id
gagal=0
salah(){ echo "::error::$*"; gagal=1; }
C(){ curl -fsSL --retry 3 --retry-delay 5 -m 600 -A "ofisku-checksums-monitor" "$@"; }

HAL=$(C "$B/unduh") || { salah "halaman $B/unduh tidak bisa dibuka"; exit 1; }
# semua tombol unduh harus menuju berkas di ofisku.id/unduh/
while read -r u; do
  case "$u" in /unduh/*) ;; *) salah "tautan unduh menuju tempat lain: $u";; esac
done < <(grep -o 'href="[^"]*" download' <<<"$HAL" | sed 's/^href="//; s/" download$//')
# manifest pembaruan aplikasi hanya boleh menunjuk ke ofisku.id/unduh/
M=$(C "$B/update/shell-stable.json") || salah "manifest pembaruan tidak bisa dibuka"
grep -o '"url": *"[^"]*"' <<<"$M" | grep -v '"https://ofisku.id/unduh/' && salah "manifest pembaruan menunjuk ke tempat lain"

while read -r h f; do
  [ -n "$f" ] || continue
  # sidik jari yang tampil di halaman unduh
  if grep -qF "<code>$f</code>" <<<"$HAL" && ! grep -qF "$h" <<<"$HAL"; then salah "$f: sidik jari di halaman unduh berbeda"; fi
  n=$(awk -v f="$f" '$1==f{print $2}' UKURAN)
  s=$(curl -sIL -m 60 -A "ofisku-checksums-monitor" "$B/unduh/$f" | tr -d '\r' | awk 'tolower($1)=="content-length:"{v=$2} END{print v}')
  if [ -z "$s" ]; then salah "$f: tidak tersedia di $B/unduh"; continue; fi
  [ "$s" = "$n" ] || { salah "$f: ukuran $s byte, seharusnya $n"; continue; }
  if [ "$MODE" = penuh ]; then
    g=$(C "$B/unduh/$f" | sha256sum | cut -d' ' -f1)
    [ "$g" = "$h" ] && echo "cocok: $f" || salah "$f: SHA-256 $g, seharusnya $h"
  else echo "ukuran cocok: $f"; fi
done < SHA256SUMS
[ $gagal = 0 ] && echo "Semua berkas cocok ($MODE)."
exit $gagal
