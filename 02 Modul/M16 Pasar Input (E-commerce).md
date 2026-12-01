---
fase: Fase 1
prioritas: inti
platform: [app-petani, web-admin, web-mitra]
status: perlu-jawab
estimasi_hari: 7
tahap_owner: "3"
---
# M16 Pasar Input (E-commerce)

Petani membeli PrimePhos lewat aplikasi. Input pertanian lain menyusul di fase berikutnya (Q-M16-2).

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

Estimasi di properti memakai **Model A**. Arah sementara (PM): **Model A**, hanya PrimePhos.

## Usulan isi fase 1
| Fitur | Platform | Catatan |
|---|---|---|
| Katalog produk | App | **PrimePhos saja**, beberapa kemasan (misalnya 20 kg dan 50 kg, Q-M16-2). Kadar, nomor pendaftaran pupuk, cara pakai, foto, dan hasil uji coba PrimePhos kalau owner mengizinkan (Q-M06-7) |
| Keranjang & checkout | App | Harga dikunci saat pesan. Bisa terisi otomatis dari rekomendasi [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] |
| Pilih cara ambil | App | Ambil di titik ambil MGI, atau **diantar** dalam radius tertentu dengan ongkir per desa/zona (Q-M16-3, Q-M16-7) |
| Pembayaran | App | Online lewat payment gateway, ditambah tunai saat ambil/antar kalau disetujui. Lihat [[M14 Pembayaran Digital]] |
| Pembatalan | App + web admin | Tanpa retur. Pesanan hanya bisa dibatalkan admin sebelum dikirim/diambil. Dana dikembalikan manual dan dicatat (Q-M16-4) |
| Riwayat & status pesanan + notifikasi | App | Baru → Dibayar → Disiapkan → Siap diambil / Dikirim → Selesai / Dibatalkan |
| Kelola produk, harga, stok | Web admin (atau portal kios) | Stok dikunci saat pesanan dibuat |
| Kelola pesanan | Web admin (atau portal kios) | Ubah status, cetak bukti pesanan |
| Laporan penjualan sederhana | Web admin | Per produk, per kios, per minggu |

## Ditunda
Promo/voucher, ulasan produk, pengiriman lewat kurir dengan pelacakan, harga grosir kelompok (Q-M16-5), retur barang, produk selain PrimePhos (Urea, ZA, KCl, benih di prototipe).

## Celah yang belum dikonsep owner
- **Pengiriman:** prototipe hanya mengenal ambil di toko. **Model A tanpa kios berarti tidak ada tempat ambil**, kecuali MGI punya gudang/kantor di Mojokerto atau kios dijadikan titik ambil saja (Q-M16-7).
- **Kebijakan batal & retur** belum ada. → *Sementara: tanpa retur, batal oleh admin + pengembalian dana manual (Q-M16-4).*
- **Pupuk bersubsidi** (Urea, ZA, dll.) dijual dengan aturan khusus. Pastikan yang dijual lewat aplikasi hanya produk nonsubsidi. → *Terpenuhi kalau hanya menjual PrimePhos.*
- **Bukti pesanan / faktur** dan urusan pajaknya.
- Apakah petani harus terverifikasi dulu sebelum bisa memesan? (lihat Q-M22-2)

## Pertanyaan
> [!question] Q-M16-7 · untuk: owner
> Dari mana PrimePhos **diambil atau dikirim** di Mojokerto: gudang/kantor MGI, kios rekanan sebagai titik ambil saja (tanpa portal), atau belum ada? Siapa yang menyiapkan barang dan mengubah status pesanan?
> Ini menentukan alur pesanan, pengantaran, dan bisa tidaknya bayar tunai (Q-M14-1). Rekomendasi: minimal satu titik ambil yang jelas alamatnya sebelum uji coba.
> **Jawab:**

> [!todo] Q-M16-1 · konfirmasi: owner
> Siapa penjualnya: **Model A** (PT MGI langsung) atau **Model B** (kios-kios mitra)?
> **Jawab PM:** ini kayakanya pakai yang skema model a dulu ga si, tapi nanti saya akan konfirmasi lagi, soalnya kalo yang model b ini nantinya akan jadi satu sama operasionalnya mitra itu sendiri dan akan kompleks lagi nantinya ga si
> **Analisis:** Model A, sejalan dengan Q-M14-2 (uang ke rekening MGI). Konsekuensinya, kios tidak lagi menjadi tempat ambil, kecuali dijadikan titik ambil saja tanpa portal (admin MGI yang mengubah status). Lihat Q-M16-7.
> **Konfirmasi:**

> [!todo] Q-M16-2 · konfirmasi: owner
> Produk apa saja di fase 1? Hanya PrimePhos, atau juga pupuk dan benih lain?
> **Jawab PM:** ini hanya primephos saja kyknya, tapi nanti kyknya ada tipe2 berartnya gitu, jadi ada primephos yang 20kg atau 50kg (belum saya konfirmasi, ini perkiraan aja)
> **Analisis:** PrimePhos saja, dengan beberapa kemasan. Yang perlu dari owner: daftar kemasan, berat, harga, dan nomor pendaftaran pupuk. Rekomendasi M06 lalu membulatkan kebutuhan ke kombinasi kemasan itu.
> **Konfirmasi:**

> [!todo] Q-M16-3 · konfirmasi: owner
> Ambil di kios saja, atau juga **diantar**? Kalau diantar, siapa yang mengantar dan bagaimana ongkirnya?
> **Jawab PM:** saya perlu konfimasi lebih lanjut terkait hal ini, harusnya kalaupun ada opsi pengataran itu yang range jaraknya ngga terlalu jauh dan sepertinya juga ada skema ongkirnya jika memang mau pakai metode pengantaran juga
> **Analisis:** Usulan sederhana: ongkir **tetap per desa/zona**, tabelnya diatur admin. Tidak perlu layanan hitung jarak yang berbayar. Yang perlu dari owner: desa yang dilayani, tarifnya, dan siapa yang mengantar (armada MGI atau kurir lokal).
> **Konfirmasi:**

> [!todo] Q-M16-4 · konfirmasi: owner
> Bagaimana aturan **pembatalan dan retur**?
> **Jawab PM:** ini belum terkonsep, sepertinya untuk fase 1 dibuat fix deal aja ga si, tapi nanti tetap akan dirancang terkait return, atau bagaimana terkait hal ini, misal disediakan nanti dibagian payment gatewaynya bagaimana untuk mengembalikan dananya, nanti saya konfirmasi ulang saja terkait hal ini
> **Analisis:** "Fix deal" bisa untuk retur barang. Tapi karena ada bayar online, tetap perlu jalur **pengembalian dana** untuk kasus stok habis atau gagal kirim. Usulan fase 1: tanpa retur; hanya admin yang bisa membatalkan, dan hanya sebelum barang dikirim/diambil; dana dikembalikan manual (transfer) lalu dicatat di web admin. Refund otomatis lewat payment gateway menyusul.
> **Konfirmasi:**

> [!todo] Q-M16-5 · konfirmasi: owner
> Ada **harga khusus** untuk kelompok tani, koperasi, atau pembelian dalam jumlah besar?
> **Jawab PM:** ini harunsy ada, tapi untuk sekarang mungkin masih tidak terlalu penting
> **Analisis:** Ditunda ke fase berikutnya.
> **Konfirmasi:**

> [!todo] Q-M16-6 · konfirmasi: owner
> Konfirmasi: **produk bersubsidi tidak dijual** lewat aplikasi?
> **Jawab PM:** iya harusnya memang tidak dijual karena ikut regulasi pemerintah langsung
> **Analisis:** Sejalan. Karena fase 1 hanya menjual PrimePhos, ini otomatis terpenuhi.
> **Konfirmasi:**

## Terkait
[[M14 Pembayaran Digital]] · [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] · [[U01 Web Admin & Back-office]] · [[M19 Logistik]]
