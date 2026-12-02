#!/usr/bin/env bash
# Cetak ulang "PrimePhos Tani - Rincian Fase 1.pdf" dari catatan vault.
# Pakai Git Bash: bash "06 Penawaran/sumber pdf/buat-pdf-rincian.sh"
# Butuh pandoc dan Google Chrome. Tanggal di sampul/kaki halaman ada di rincian-template.html.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp="${TMPDIR:-/tmp}/rincian-fase1"
mkdir -p "$tmp"
pdf="PrimePhos Tani - Rincian Fase 1.pdf"

# Buang judul & baris versi (diganti sampul), bagian "Rujukan di vault", dan ubah [[tautan]] jadi teks biasa.
sed -e '1,/^>/{/^>/!d}' -e '/^## Rujukan di vault/,$d' \
    -e 's/\[\[\([^]|]*\)|\([^]]*\)\]\]/\2/g' -e 's/\[\[\([^]]*\)\]\]/\1/g' \
    "Rincian Fase 1 untuk Owner.md" |
  pandoc -f markdown -t html --template "sumber pdf/rincian-template.html" \
    --metadata pagetitle="PrimePhos Tani — Rincian Fase 1" -o "$tmp/rincian.html"

"/c/Program Files/Google/Chrome/Application/chrome.exe" --headless=new --disable-gpu --no-pdf-header-footer \
  --user-data-dir="$(cygpath -w "$tmp/chrome")" \
  --print-to-pdf="$(cygpath -w "$PWD/$pdf")" \
  "file:///$(cygpath -m "$tmp/rincian.html")"
echo "PDF: $PWD/$pdf"
