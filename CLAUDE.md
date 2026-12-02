# Vault Rancangan PrimePhos Tani — aturan untuk Claude

Vault Obsidian ini adalah ruang kerja perencanaan **fase 1** PrimePhos Tani (owner: PT Madura Guano Industri).
Pemilik vault berperan sebagai PM sekaligus analis sistem. Semua isi berbahasa Indonesia.

## Mulai sesi
1. Baca `00 Log Keputusan.md` (keputusan yang sudah fix).
2. Cari pertanyaan yang sudah dijawab tapi belum diproses: callout `[!question]` yang baris `**Jawab:**`-nya sudah berisi, dan callout `[!todo]` yang baris `**Konfirmasi:**`-nya sudah berisi.

## Struktur
- `00 Beranda.md` — pintu masuk & peta isi.
- `00 Log Keputusan.md` — keputusan bertanggal.
- `00 Pertanyaan Terbuka.md` — daftar manual semua pertanyaan yang belum dijawab atau dikonfirmasi (dibaca juga lewat GitHub). **Perbarui setiap kali memproses jawaban.**
- `Peta Modul.base` — tabel otomatis dari properti catatan di `02 Modul`.
- `01 Sumber Owner/` — prototipe HTML & dokumen rancangan asli owner. **Jangan diubah.**
- `02 Modul/` — satu catatan per modul. `M01–M25` dari owner, `U01…` usulan baru.
- `03 Platform & Arsitektur/`, `04 Celah & Usulan Baru/`, `05 Rencana & Biaya/`, `06 Penawaran/`.
- `06 Penawaran/Rincian Fase 1 untuk Owner.md` — dokumen owner: fitur per layanan, jadwal, harga per layanan. **Perbarui kalau rancangan berubah**, lalu cetak ulang PDF-nya: `bash "06 Penawaran/sumber pdf/buat-pdf-rincian.sh"`.
- `06 Penawaran/Ringkasan Rancangan Fase 1.md` — bahan rapat 1 Des, arsip. Tidak diperbarui lagi.
- Layanan digital ini milik **PT baru** (bukan PT MGI), nama PT dan nama aplikasi menyusul. "PrimePhos Tani" hanya nama kerja.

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
- **Jawaban sementara.** Kalau PM menjawab pertanyaan `untuk: owner` (atau jawaban PM masih perlu diputuskan), callout menjadi:
  ```
  > [!todo] Q-<kode>-<n> · konfirmasi: owner
  > Pertanyaan asli.
  > **Jawab PM:** jawaban PM apa adanya
  > **Analisis:** tanggapan Claude, singkat
  > **Konfirmasi:**
  ```
  Baris `**Konfirmasi:**` diisi setelah rapat. Baru setelah itu callout menjadi `[!success]` dan dicatat di log.

## Aturan isi
- Yang menjawab pertanyaan di vault adalah **PM, bukan owner**. Jawaban PM atas pertanyaan `untuk: owner` belum fix sampai dikonfirmasi owner.
- Prototipe HTML owner hanya acuan konsep dan alur, **bukan acuan produksi**. Semua layanan dibangun baru, dan rancangan boleh berbeda dari prototipe.
- Rate dan harga hanya diisi dari jawaban PM, jangan dikarang.
- Harga layanan pihak ketiga diberi tanda "cek ulang" sampai diverifikasi.
- Tulis singkat. Tabel lebih baik daripada paragraf panjang.
