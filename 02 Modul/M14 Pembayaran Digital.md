---
fase: Fase 1 (sebagian)
prioritas: pendukung
platform: [app-petani, app-petugas, web-admin, server]
status: fix
estimasi_hari: 5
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

## Isi fase 1 (2 Des, konfirmasi owner)
Tanpa kios. Uang masuk ke **rekening perusahaan** (Q-M14-2).

| Fitur | Platform | Catatan |
|---|---|---|
| Bayar online | App petani + server | QRIS / virtual account / e-wallet lewat payment gateway. Butuh dokumen PT baru. Kalau belum siap, uji coba mulai dengan tunai |
| Bayar tunai lewat petugas | App petugas | Petugas mencatat uang yang diterima dari petani, petani mendapat bukti di aplikasi |
| Setoran petugas | App petugas + web admin | Petugas menyetor tunai ke pusat, admin mengonfirmasi. Saldo yang belum disetor terlihat per petugas |
| Lunas atau DP/cicil | App + web admin | Satu pesanan bisa dibayar beberapa kali (online/tunai). Sisa tagihan terlihat. Aturan DP: Q-M16-8 |
| Riwayat bayar | App petani | |

Estimasi naik dari ±3 menjadi ±5 hari: tunai + setoran petugas dan DP/cicil.

## Pertanyaan
> [!success] Q-M14-1 · konfirmasi: owner
> Pilihan **A, B, atau C**? Rekomendasi: A untuk mulai. B kalau owner ingin pembayaran online sejak uji coba.
> **Jawab PM:** sebenarnya itu nanti saya mau mengkonsepnnya pakai payment gateway gitu, tapi opsi bayar kios ini saya perlu konfirmasi dulu, soalnya saya juga masih belum tau apakah sudah ada wirehouse di daerah mojokertonya atau belum, tapi harusnya idealnya ada warehousenya biar secara pengiriman dll tidak makan waktu lama, dan tidak menutup kemungkinan nantinya juga akan ada banyak kios, jadi opsi c itu harusnya akan masuk dalam tahap pengembangan selanjutnya
> **Analisis:** Pilihan **B**, C ditunda. Karena Model A tidak memakai kios (Q-M16-1), "bayar di kios" berubah menjadi **bayar tunai saat barang diambil atau diantar**, lalu admin menandai lunas. Rekomendasi: B + tunai, karena biayanya kecil (±1 hari) dan banyak petani belum terbiasa membayar online. Bisa tidaknya tunai bergantung pada titik ambil/gudang (Q-M16-7).
> **Konfirmasi:** jadi untuk pembayarannya itu bisa 2 cara, bisa cash yang nanti dibayarkan ke petugas, atau bisa melalui payment gateway di aplikasinya, jadi terkait cash ini nanti petugas tetap harus menyetor ke pusat untuk uangnya, dan untuk kios itu tidak ada, jadi penjualan pupuknya ini melalui orang kita2 juga bukan lewat kios
> **Hasil:** Dua cara bayar: **tunai lewat petugas** (petugas menyetor ke pusat) atau **online lewat payment gateway** di aplikasi. Tidak ada kios: penjualan lewat orang perusahaan sendiri. Bisa lunas atau DP/cicil (Q-M16-4).

> [!success] Q-M14-2 · konfirmasi: owner
> Rekening siapa yang menerima uang, PT MGI atau kios? Pendaftaran payment gateway membutuhkan dokumen badan usaha, dan pemeriksaannya bisa makan waktu, jadi perlu diurus di minggu pertama.
> **Jawab PM:** harusnya ini langsung ke pt mginya bukan kios, soalnya kalo kios nantinya akan daftarin satu2 dulu
> **Analisis:** Rekening PT MGI, sejalan dengan Model A. Pendaftaran payment gateway butuh dokumen badan usaha MGI dan harus mulai di minggu 0 → Q-U02-4.
> **Konfirmasi:** nanti langsung dari rekening perusahaan
> **Hasil:** Uang masuk ke rekening perusahaan.

## Terkait
[[M16 Pasar Input (E-commerce)]] · [[M13 Pembiayaan Bank]]
