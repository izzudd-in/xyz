---
fase: Fase 1
prioritas: inti
platform: [web-admin]
status: perlu-jawab
estimasi_hari: 3
tahap_owner: tidak disebut
---
# U01 Web Admin & Back-office (usulan baru)

Prototipe owner punya portal untuk tiap mitra, tapi **belum ada layar untuk tim MGI sendiri** yang menjalankan operasional sehari-hari. Di fase 1, semua pekerjaan "di belakang layar" dikumpulkan di satu web admin.

## Isi
| Bagian | Dipakai oleh | Detail di |
|---|---|---|
| Masuk admin & hak akses per peran | Semua staf | Catatan ini |
| Pengguna, peran, wilayah tugas petugas | Admin operasional | [[M01 Identitas & Akun Petani]], [[M22 Manajemen Jaringan (Petugas & Verifikasi)]] |
| Data wilayah (desa di Kab. Mojokerto) | Admin | Catatan ini |
| Verifikasi & eskalasi | Admin operasional | [[M22 Manajemen Jaringan (Petugas & Verifikasi)]] |
| Produk, stok, pesanan | Admin / kios | [[M16 Pasar Input (E-commerce)]] |
| Tabel dosis & kadar produk | Agronom | [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] |
| Materi AI & kotak rujukan | Agronom | [[M04 Asisten AI]] |
| Ringkasan & audit | Owner / manajemen | [[M25 Dasbor Pusat]] |

Estimasi di properti hanya untuk kerangka web admin (masuk, menu, hak akses, pengguna, wilayah). Layar per modul dihitung di modulnya masing-masing.

## Peran di web admin fase 1 (usulan)
| Peran | Hak akses |
|---|---|
| Super admin | Semua, termasuk memberi peran |
| Admin operasional | Pengguna, verifikasi, pesanan. Bisa melihat data per petani, dan setiap akses tercatat |
| Agronom | Materi AI, tabel dosis, rujukan. Hanya melihat kasus yang dirujuk |
| Kios (kalau Model B) | Stok & pesanan kiosnya sendiri |
| Manajemen | Ringkasan & audit, hanya baca |

## Pertanyaan
> [!question] Q-U01-1 · untuk: owner
> Siapa saja staf MGI yang akan memakai web admin, dan berapa orang?
> **Jawab:**

> [!question] Q-U01-2 · untuk: owner
> Setuju ada peran **admin operasional** yang boleh melihat data per petani (dengan audit)? Ini sedikit melonggarkan prinsip no. 11 di dokumen owner.
> **Jawab:**
