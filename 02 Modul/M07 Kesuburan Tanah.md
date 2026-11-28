---
fase: Fase 1 (sebagian)
prioritas: pendukung
platform: [app-petani, app-petugas, web-admin]
status: perlu-jawab
estimasi_hari: 2
tahap_owner: tidak disebut
---
# M07 Kesuburan Tanah (Uji Tanah)

Menyimpan hasil uji tanah per petak sebagai masukan rekomendasi pupuk.

## Yang sudah ada di prototipe owner
- Tabel hasil uji: parameter, nilai, satuan, metode, status (contoh: agak masam, rendah, sedang).
- Info sampel: tanggal, kedalaman 0–20 cm, nama lab.
- "Metode dan satuan selalu dicatat agar tidak dibandingkan dengan metode lain tanpa sadar."
- Tombol "Minta uji tanah baru".

## Usulan isi fase 1
| Fitur | Platform | Catatan |
|---|---|---|
| Isi hasil uji lab | App petugas / web admin | Parameter minimal: pH, P-tersedia (+ metode), K, C-organik. Metode dan satuan wajib diisi |
| Isi hasil uji cepat (PUTS) | App petugas | Cukup kategori rendah / sedang / tinggi |
| Foto lembar hasil lab | App | Disimpan privat |
| Lihat hasil uji | App petani | Per petak, dengan tanggal dan metode |

## Ditunda
"Minta uji tanah baru", karena butuh lab mitra (lihat [[M24 Jasa Pertanian]]).

## Pertanyaan
> [!question] Q-M07-1 · untuk: owner
> Siapa yang boleh mengisi hasil uji tanah? Rekomendasi: petugas atau admin saja supaya angkanya terjaga. Petani cukup mengunggah foto.
> **Jawab:**

> [!question] Q-M07-2 · untuk: owner
> Ada lab atau alat uji cepat (PUTS) yang dipakai MGI di uji coba Kemlagi?
> **Jawab:**

## Terkait
[[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] · [[M02 Manajemen Lahan]]
