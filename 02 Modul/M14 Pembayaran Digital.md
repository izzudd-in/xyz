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

**Arah sementara (PM):** pilihan **B** lewat payment gateway, uang masuk ke **rekening PT MGI**. Pilihan C masuk tahap pengembangan berikutnya kalau nanti ada banyak kios.

## Pertanyaan
> [!todo] Q-M14-1 · konfirmasi: owner
> Pilihan **A, B, atau C**? Rekomendasi: A untuk mulai. B kalau owner ingin pembayaran online sejak uji coba.
> **Jawab PM:** sebenarnya itu nanti saya mau mengkonsepnnya pakai payment gateway gitu, tapi opsi bayar kios ini saya perlu konfirmasi dulu, soalnya saya juga masih belum tau apakah sudah ada wirehouse di daerah mojokertonya atau belum, tapi harusnya idealnya ada warehousenya biar secara pengiriman dll tidak makan waktu lama, dan tidak menutup kemungkinan nantinya juga akan ada banyak kios, jadi opsi c itu harusnya akan masuk dalam tahap pengembangan selanjutnya
> **Analisis:** Pilihan **B**, C ditunda. Karena Model A tidak memakai kios (Q-M16-1), "bayar di kios" berubah menjadi **bayar tunai saat barang diambil atau diantar**, lalu admin menandai lunas. Rekomendasi: B + tunai, karena biayanya kecil (±1 hari) dan banyak petani belum terbiasa membayar online. Bisa tidaknya tunai bergantung pada titik ambil/gudang (Q-M16-7).
> **Konfirmasi:**

> [!todo] Q-M14-2 · konfirmasi: owner
> Rekening siapa yang menerima uang, PT MGI atau kios? Pendaftaran payment gateway membutuhkan dokumen badan usaha, dan pemeriksaannya bisa makan waktu, jadi perlu diurus di minggu pertama.
> **Jawab PM:** harusnya ini langsung ke pt mginya bukan kios, soalnya kalo kios nantinya akan daftarin satu2 dulu
> **Analisis:** Rekening PT MGI, sejalan dengan Model A. Pendaftaran payment gateway butuh dokumen badan usaha MGI dan harus mulai di minggu 0 → Q-U02-4.
> **Konfirmasi:**

## Terkait
[[M16 Pasar Input (E-commerce)]] · [[M13 Pembiayaan Bank]]
