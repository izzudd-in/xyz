#!/usr/bin/env bash
# Cetak ulang "PrimePhos Tani - Ringkasan Rancangan Fase 1.pdf" dari catatan vault.
# Pakai Git Bash: bash "06 Penawaran/sumber pdf/buat-pdf-ringkasan.sh"
# Butuh pandoc dan Google Chrome. Tanggal di sampul/kaki halaman ada di ringkasan-template.html.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp="${TMPDIR:-/tmp}/ringkasan-fase1"
mkdir -p "$tmp"

# Buang judul & baris versi (diganti sampul), bagian "Rujukan di vault", dan ubah [[tautan]] jadi teks biasa.
sed -e '1,/^>/{/^>/!d}' -e '/^## Rujukan di vault/,$d' \
    -e 's/\[\[\([^]|]*\)|\([^]]*\)\]\]/\2/g' -e 's/\[\[\([^]]*\)\]\]/\1/g' \
    "Ringkasan Rancangan Fase 1.md" |
  pandoc -f markdown -t html --template "sumber pdf/ringkasan-template.html" \
    --metadata pagetitle="PrimePhos Tani — Ringkasan Rancangan Fase 1" -o "$tmp/ringkasan.html"

"/c/Program Files/Google/Chrome/Application/chrome.exe" --headless=new --disable-gpu --no-pdf-header-footer \
  --user-data-dir="$(cygpath -w "$tmp/chrome")" \
  --print-to-pdf="$(cygpath -w "$PWD/PrimePhos Tani - Ringkasan Rancangan Fase 1.pdf")" \
  "file:///$(cygpath -m "$tmp/ringkasan.html")"
echo "PDF: $PWD/PrimePhos Tani - Ringkasan Rancangan Fase 1.pdf"
