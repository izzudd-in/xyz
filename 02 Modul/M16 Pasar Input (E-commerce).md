---
fase: Fase 1
prioritas: inti
platform: [app-petani, web-admin, web-mitra]
status: perlu-jawab
estimasi_hari: 7
tahap_owner: "3"
---
# M16 Pasar Input (E-commerce)

Petani membeli PrimePhos dan input pertanian lain lewat aplikasi.

## Yang sudah ada di prototipe owner
- Satu toko: "Toko Tani Makmur, Kemlagi · stok & harga per 24 Nov · 1,2 km".
- Produk contoh: PrimePhos 50 kg Rp350.000 (unggulan), Urea, ZA, KCl, benih cabai.
- Tombol tambah/kurang jumlah dan total harga. "Harga dikunci saat pesanan dibuat. Tidak ada kewajiban membeli merek tertentu."
- Pesanan dikirim ke toko. Pembayaran: **"Bayar di toko"**.
- Portal toko (web): stok (produk, kemasan, harga, unggulan; stok dikunci saat pesanan dibuat) dan pesanan (status *Baru*, *Siap diambil*, *Dibatalkan*).
- Di dokumen owner, modul ini ada di **Tahap 3**.

Jadi model di prototipe adalah **pesan dulu, lalu ambil dan bayar di kios**, belum toko online penuh.

## Dua model yang mungkin
| | Model A: satu penjual | Model B: banyak kios (sesuai prototipe) |
|---|---|---|
| Penjual | PT MGI / distributor resmi | Kios tani mitra, masing-masing mengelola stok & harga |
| Yang mengelola stok | Admin MGI di web admin | Tiap kios lewat portal toko (2 layar: stok & pesanan) |
| Pembayaran online | Sederhana, satu rekening | Uang harus dibagi ke banyak rekening (lihat [[M14 Pembayaran Digital]] pilihan C) |
| Tambahan kerja | — | ±3 hari (portal toko + akun kios) |
| Cocok kalau | MGI menjual langsung | Penjualan PrimePhos memang lewat jaringan kios |

Estimasi di properti memakai **Model A**.

## Usulan isi fase 1
| Fitur | Platform | Catatan |
|---|---|---|
| Katalog produk | App | Kadar, nomor pendaftaran pupuk, cara pakai, foto |
| Keranjang & checkout | App | Harga dikunci saat pesan. Bisa terisi otomatis dari rekomendasi [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] |
| Pilih cara ambil | App | Ambil di kios (fase 1). Diantar: lihat Q-M16-3 |
| Pembayaran | App | Lihat [[M14 Pembayaran Digital]] |
| Riwayat & status pesanan + notifikasi | App | Baru → Diproses → Siap diambil → Selesai / Dibatalkan |
| Kelola produk, harga, stok | Web admin (atau portal kios) | Stok dikunci saat pesanan dibuat |
| Kelola pesanan | Web admin (atau portal kios) | Ubah status, cetak bukti pesanan |
| Laporan penjualan sederhana | Web admin | Per produk, per kios, per minggu |

## Ditunda
Promo/voucher, ulasan produk, pengiriman lewat kurir dengan pelacakan, harga grosir kelompok.

## Celah yang belum dikonsep owner
- **Pengiriman:** prototipe hanya mengenal ambil di toko. Apakah pesanan petani perlu diantar?
- **Kebijakan batal & retur** belum ada.
- **Pupuk bersubsidi** (Urea, ZA, dll.) dijual dengan aturan khusus. Pastikan yang dijual lewat aplikasi hanya produk nonsubsidi.
- **Bukti pesanan / faktur** dan urusan pajaknya.
- Apakah petani harus terverifikasi dulu sebelum bisa memesan? (lihat Q-M22-2)

## Pertanyaan
> [!question] Q-M16-1 · untuk: owner
> Siapa penjualnya: **Model A** (PT MGI langsung) atau **Model B** (kios-kios mitra)?
> **Jawab:**

> [!question] Q-M16-2 · untuk: owner
> Produk apa saja di fase 1? Hanya PrimePhos, atau juga pupuk dan benih lain?
> **Jawab:**

> [!question] Q-M16-3 · untuk: owner
> Ambil di kios saja, atau juga **diantar**? Kalau diantar, siapa yang mengantar dan bagaimana ongkirnya?
> **Jawab:**

> [!question] Q-M16-4 · untuk: owner
> Bagaimana aturan **pembatalan dan retur**?
> **Jawab:**

> [!question] Q-M16-5 · untuk: owner
> Ada **harga khusus** untuk kelompok tani, koperasi, atau pembelian dalam jumlah besar?
> **Jawab:**

> [!question] Q-M16-6 · untuk: owner
> Konfirmasi: **produk bersubsidi tidak dijual** lewat aplikasi?
> **Jawab:**

## Terkait
[[M14 Pembayaran Digital]] · [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] · [[U01 Web Admin & Back-office]] · [[M19 Logistik]]
