# Vault Rancangan PrimePhos Tani — aturan untuk Claude

Vault Obsidian ini adalah ruang kerja perencanaan **fase 1** PrimePhos Tani (owner: PT Madura Guano Industri).
Pemilik vault berperan sebagai PM sekaligus analis sistem. Semua isi berbahasa Indonesia.

## Mulai sesi
1. Baca `00 Log Keputusan.md` (keputusan yang sudah fix).
2. Cari pertanyaan yang sudah dijawab tapi belum diproses: callout `[!question]` yang baris `**Jawab:**`-nya sudah berisi.

## Struktur
- `00 Beranda.md` — pintu masuk & peta isi.
- `00 Log Keputusan.md` — keputusan bertanggal.
- `Peta Modul.base` — tabel otomatis dari properti catatan di `02 Modul`.
- `01 Sumber Owner/` — prototipe HTML & dokumen rancangan asli owner. **Jangan diubah.**
- `02 Modul/` — satu catatan per modul. `M01–M25` dari owner, `U01…` usulan baru.
- `03 Platform & Arsitektur/`, `04 Celah & Usulan Baru/`, `05 Rencana & Biaya/`, `06 Penawaran/`.

## Properti catatan modul
| Properti | Nilai |
|---|---|
| fase | `Fase 1` / `Fase 1 (sebagian)` / `Nanti` |
| prioritas | `inti` / `pendukung` / kosong untuk Nanti |
| platform | list: `app-petani`, `app-petugas`, `web-admin`, `web-mitra`, `server` |
| status | `draf` / `perlu-jawab` / `fix` |
| estimasi_hari | hari kerja 1 developer (dibantu Claude Code); kosong untuk Nanti |
| tahap_owner | tahap di dokumen owner §11: `"1"`–`"4"` atau `tidak disebut` |

## Format pertanyaan
```
> [!question] Q-<kode>-<n> · untuk: owner
> Pertanyaan. Rekomendasi: ...
> **Jawab:**
```
- `untuk: owner` = dibawa ke rapat dengan owner. `untuk: Anda` = dijawab PM sendiri.
- Memproses jawaban: catat di `00 Log Keputusan.md` (tanggal + Q-id), perbarui isi catatan, ganti callout menjadi `[!success]`, perbarui `status`.

## Aturan isi
- Rate dan harga hanya diisi dari jawaban PM, jangan dikarang.
- Harga layanan pihak ketiga diberi tanda "cek ulang" sampai diverifikasi.
- Tulis singkat. Tabel lebih baik daripada paragraf panjang.
