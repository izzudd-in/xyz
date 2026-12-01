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
| Tinjauan rekomendasi (materi AI & kotak rujukan ditunda) | Agronom | [[M04 Asisten AI]] |
| Ringkasan & audit | Owner / manajemen | [[M25 Dasbor Pusat]] |

Estimasi di properti hanya untuk kerangka web admin (masuk, menu, hak akses, pengguna, wilayah). Layar per modul dihitung di modulnya masing-masing.

## Peran di web admin fase 1 (usulan)
| Peran | Hak akses |
|---|---|
| Super admin | Semua, termasuk memberi peran. Dipegang **developer**, yang sementara berperan sebagai tim IT MGI (Q-U01-1) |
| Admin operasional | Pengguna, verifikasi, pesanan. Bisa melihat data per petani, dan setiap akses tercatat |
| Agronom | Tabel dosis, kadar produk, tinjauan rekomendasi ([[M04 Asisten AI]]) |
| Kios (kalau Model B) | Stok & pesanan kiosnya sendiri. Tidak dipakai kalau Model A |
| Manajemen | Ringkasan & audit, hanya baca |

## Pertanyaan
> [!question] Q-U01-3 · untuk: owner
> Siapa staf MGI yang mengerjakan **operasional harian** di web admin: memproses pesanan, menyiapkan barang, dan memutuskan eskalasi? Developer cukup memegang sisi teknis, atau juga diminta menjalankan operasional?
> Rekomendasi: operasional dipegang minimal 1 staf MGI. Kalau developer juga diminta menjalankannya, itu perlu masuk penawaran sebagai layanan bulanan (lihat [[Estimasi & Harga]]).
> **Jawab:**

> [!todo] Q-U01-1 · konfirmasi: owner
> Siapa saja staf MGI yang akan memakai web admin, dan berapa orang?
> **Jawab PM:** belum dikonfirmasi lebih lanjut, tapi yang pasti itu tim developernya akan memegang web adminnya langsung, karena dari companya ini masih belum ada tim ITnya, jadi secara ga langsung developernya ini juga tim ITnya
> **Analisis:** Developer memegang **super admin** (sisi teknis). Yang belum jelas adalah siapa yang mengerjakan operasional harian → Q-U01-3. Perlu juga dibahas: dukungan teknis setelah rilis (perbaikan bug, server, akun) masuk penawaran atau kontrak pemeliharaan terpisah.
> **Konfirmasi:**

> [!todo] Q-U01-2 · konfirmasi: owner
> Setuju ada peran **admin operasional** yang boleh melihat data per petani (dengan audit)? Ini sedikit melonggarkan prinsip no. 11 di dokumen owner.
> **Jawab PM:** lihat dari urgensitasnya saja, jikalau memang sangat perlu ga masalah asal data dll bisa tetap aman dan tidak disalahgunakan, jika memang tidak perlu ya gaush gapapa
> **Analisis:** **Perlu.** Memproses dan mengantar pesanan butuh nama, nomor HP, dan alamat per petani, begitu juga verifikasi. Usulan: peran admin operasional dengan setiap akses tercatat di audit, dan yang terlihat hanya data yang diperlukan. NIK tidak ada karena tidak dikumpulkan di fase 1.
> **Konfirmasi:**
