---
fase: Fase 1 (sebagian)
prioritas: pendukung
platform: [app-petani, web-admin, server]
status: perlu-jawab
estimasi_hari: 3
tahap_owner: "4"
---
# M14 Pembayaran Digital

Di fase 1 hanya untuk **membayar pesanan toko** ([[M16 Pasar Input (E-commerce)]]). Pembayaran hasil panen, rekonsiliasi dengan mitra keuangan, dan kredit ditunda.

## Yang sudah ada di prototipe owner
- Riwayat pembayaran: "Pesanan PrimePhos #T-221 · Bayar di toko".
- Prinsip: **aplikasi tidak memegang uang.** Pembayaran lewat bank atau mitra pembayaran berizin. Status hanya berubah setelah ada konfirmasi resmi dari mitra.
- Rekonsiliasi: kejadian ganda diabaikan, tidak dihitung dobel.

## Pilihan untuk fase 1
| Pilihan | Isi | Estimasi | Catatan |
|---|---|---|---|
| A. Bayar di kios saja | Sesuai prototipe. Admin atau kios menandai lunas | ±1 hari | Paling cepat. Tidak ada uang yang lewat aplikasi |
| B. A + bayar online | QRIS / virtual account / e-wallet lewat payment gateway berizin BI | ±3 hari | Uang masuk ke rekening penjual lewat payment gateway, sesuai prinsip owner. Ada biaya per transaksi |
| C. B untuk banyak kios | Uang dibagi otomatis ke rekening tiap kios | ±6 hari | Hanya perlu untuk model multi-kios (Q-M16-1). Sebaiknya ditunda |

Estimasi di properti memakai pilihan **B**.

## Pertanyaan
> [!question] Q-M14-1 · untuk: owner
> Pilihan **A, B, atau C**? Rekomendasi: A untuk mulai. B kalau owner ingin pembayaran online sejak uji coba.
> **Jawab:**

> [!question] Q-M14-2 · untuk: owner
> Rekening siapa yang menerima uang, PT MGI atau kios? Pendaftaran payment gateway membutuhkan dokumen badan usaha, dan pemeriksaannya bisa makan waktu, jadi perlu diurus di minggu pertama.
> **Jawab:**

## Terkait
[[M16 Pasar Input (E-commerce)]] · [[M13 Pembiayaan Bank]]
