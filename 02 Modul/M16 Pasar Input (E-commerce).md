---
fase: Fase 1
prioritas: inti
platform: [app-petani, app-petugas, web-admin]
status: perlu-jawab
estimasi_hari: 6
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

## Isi fase 1 (revisi 2 Des)
Penjual langsung perusahaan (Model A), tanpa kios. Satu produk: PrimePhos.

| Fitur | Platform | Catatan |
|---|---|---|
| Info produk | App | PrimePhos per kemasan (misalnya 20 kg dan 50 kg), harga flat, kadar, cara pakai |
| Pesan | App | **Tanpa keranjang** (Q-ID-1): pilih kemasan, isi jumlah berapa pun. Rekomendasi M06 tampil sebagai acuan. Harga dikunci saat pesan |
| Pembayaran | App | Lunas atau DP/cicil, tunai lewat petugas atau online. Lihat [[M14 Pembayaran Digital]] |
| Pengantaran | App petugas + web admin | Ditanggung perusahaan, **tanpa ongkir**. Dikoordinasi petugas daerah, petugas menandai sudah diantar (Q-M16-3) |
| Status pesanan + notifikasi | App | Baru → DP / Lunas → Disiapkan → Diantar → Selesai / Dibatalkan |
| Pembatalan | Web admin | Tanpa retur. Hanya admin, sebelum diantar. Dana dikembalikan manual |
| Produk, harga, stok per gudang | Web admin | Stok di Surabaya, Malang, Mojokerto (Q-M16-7) |
| Kelola pesanan & laporan penjualan | Web admin | Per kemasan, per daerah, per minggu |

## Ditunda
Promo/voucher, ulasan produk, kurir dengan pelacakan, harga kelompok (Q-M16-5), retur barang, produk selain PrimePhos, portal untuk titik/gudang (fase berikutnya, Q-M16-7).

## Celah yang belum dikonsep owner
- **Pengiriman:** prototipe hanya mengenal ambil di toko. **Model A tanpa kios berarti tidak ada tempat ambil**, kecuali MGI punya gudang/kantor di Mojokerto atau kios dijadikan titik ambil saja (Q-M16-7).
- **Kebijakan batal & retur** belum ada. → *Sementara: tanpa retur, batal oleh admin + pengembalian dana manual (Q-M16-4).*
- **Pupuk bersubsidi** (Urea, ZA, dll.) dijual dengan aturan khusus. Pastikan yang dijual lewat aplikasi hanya produk nonsubsidi. → *Terpenuhi kalau hanya menjual PrimePhos.*
- **Bukti pesanan / faktur** dan urusan pajaknya.
- Apakah petani harus terverifikasi dulu sebelum bisa memesan? (lihat Q-M22-2)

## Pertanyaan
> [!success] Q-M16-7 · untuk: owner
> Dari mana PrimePhos **diambil atau dikirim** di Mojokerto: gudang/kantor MGI, kios rekanan sebagai titik ambil saja (tanpa portal), atau belum ada? Siapa yang menyiapkan barang dan mengubah status pesanan?
> Ini menentukan alur pesanan, pengantaran, dan bisa tidaknya bayar tunai (Q-M14-1). Rekomendasi: minimal satu titik ambil yang jelas alamatnya sebelum uji coba.
> **Jawab:** ada beberapa titik sebenarnya cuman ngga banyak, jadi ada di sby malang dan mojokerto aja dan ini masih belum ada portalnya karena masuk di fase berikutnya, terkait pengantaran dll itu masih ditanggung dari kitanya
> **Hasil:** Stok ada di beberapa titik: **Surabaya, Malang, Mojokerto**. Portal untuk titik-titik ini di fase berikutnya. Pengantaran ditanggung perusahaan.

> [!success] Q-M16-1 · konfirmasi: owner
> Siapa penjualnya: **Model A** (PT MGI langsung) atau **Model B** (kios-kios mitra)?
> **Jawab PM:** ini kayakanya pakai yang skema model a dulu ga si, tapi nanti saya akan konfirmasi lagi, soalnya kalo yang model b ini nantinya akan jadi satu sama operasionalnya mitra itu sendiri dan akan kompleks lagi nantinya ga si
> **Analisis:** Model A, sejalan dengan Q-M14-2 (uang ke rekening MGI). Konsekuensinya, kios tidak lagi menjadi tempat ambil, kecuali dijadikan titik ambil saja tanpa portal (admin MGI yang mengubah status). Lihat Q-M16-7.
> **Konfirmasi:** dari kita langsung, bukan melalui kios2
> **Hasil:** Penjual langsung perusahaan, bukan kios.

> [!success] Q-M16-2 · konfirmasi: owner
> Produk apa saja di fase 1? Hanya PrimePhos, atau juga pupuk dan benih lain?
> **Jawab PM:** ini hanya primephos saja kyknya, tapi nanti kyknya ada tipe2 berartnya gitu, jadi ada primephos yang 20kg atau 50kg (belum saya konfirmasi, ini perkiraan aja)
> **Analisis:** PrimePhos saja, dengan beberapa kemasan. Yang perlu dari owner: daftar kemasan, berat, harga, dan nomor pendaftaran pupuk. Rekomendasi M06 lalu membulatkan kebutuhan ke kombinasi kemasan itu.
> **Konfirmasi:** primephos saja hanya 1 produk, cuman nanti yang membedakan itu dari berat per produknya ada yang 20kg atau 50kg gitu
> **Hasil:** Satu produk, PrimePhos, dibedakan per berat kemasan (misalnya 20 kg dan 50 kg).

> [!success] Q-M16-3 · konfirmasi: owner
> Ambil di kios saja, atau juga **diantar**? Kalau diantar, siapa yang mengantar dan bagaimana ongkirnya?
> **Jawab PM:** saya perlu konfimasi lebih lanjut terkait hal ini, harusnya kalaupun ada opsi pengataran itu yang range jaraknya ngga terlalu jauh dan sepertinya juga ada skema ongkirnya jika memang mau pakai metode pengantaran juga
> **Analisis:** Usulan sederhana: ongkir **tetap per desa/zona**, tabelnya diatur admin. Tidak perlu layanan hitung jarak yang berbayar. Yang perlu dari owner: desa yang dilayani, tarifnya, dan siapa yang mengantar (armada MGI atau kurir lokal).
> **Konfirmasi:** sementara terkait pengataran itu ditanggung kita, karena nanti dari petugasnya yang akan mengkoordinirkan
> **Hasil:** Pengantaran ditanggung perusahaan dan dikoordinasi petugas. Tidak ada ongkir di aplikasi.

> [!success] Q-M16-4 · konfirmasi: owner
> Bagaimana aturan **pembatalan dan retur**?
> **Jawab PM:** ini belum terkonsep, sepertinya untuk fase 1 dibuat fix deal aja ga si, tapi nanti tetap akan dirancang terkait return, atau bagaimana terkait hal ini, misal disediakan nanti dibagian payment gatewaynya bagaimana untuk mengembalikan dananya, nanti saya konfirmasi ulang saja terkait hal ini
> **Analisis:** "Fix deal" bisa untuk retur barang. Tapi karena ada bayar online, tetap perlu jalur **pengembalian dana** untuk kasus stok habis atau gagal kirim. Usulan fase 1: tanpa retur; hanya admin yang bisa membatalkan, dan hanya sebelum barang dikirim/diambil; dana dikembalikan manual (transfer) lalu dicatat di web admin. Refund otomatis lewat payment gateway menyusul.
> **Konfirmasi:** iya masih belum ada sekma retur karena pembelinya itu udah pasti membeli, dan juga sediakan 2 opsi pembayaran untuk fase 1, jadi bisa dp atau cicil bisa jga langsung lunas
> **Hasil:** Tanpa retur, karena pembeli sudah pasti membeli. **Baru:** dua opsi bayar, **lunas** atau **DP/cicil**. Aturannya: Q-M16-8.

> [!success] Q-M16-5 · konfirmasi: owner
> Ada **harga khusus** untuk kelompok tani, koperasi, atau pembelian dalam jumlah besar?
> **Jawab PM:** ini harunsy ada, tapi untuk sekarang mungkin masih tidak terlalu penting
> **Analisis:** Ditunda ke fase berikutnya.
> **Konfirmasi:** ngga ada, jadi sementara masih flat dulu, 
> **Hasil:** Tanpa harga khusus. Harga flat.

> [!success] Q-M16-6 · konfirmasi: owner
> Konfirmasi: **produk bersubsidi tidak dijual** lewat aplikasi?
> **Jawab PM:** iya harusnya memang tidak dijual karena ikut regulasi pemerintah langsung
> **Analisis:** Sejalan. Karena fase 1 hanya menjual PrimePhos, ini otomatis terpenuhi.
> **Konfirmasi:** ngga dijual hanya 1 produk milik kita saja
> **Hasil:** Hanya satu produk milik perusahaan, jadi tidak ada produk bersubsidi.

> [!question] Q-M16-8 · untuk: owner
> Aturan **DP/cicil**: berapa DP minimal, berapa kali cicilan atau sampai kapan, barang dikirim setelah DP atau setelah lunas, dan ada biaya tambahan atau tidak?
> Rekomendasi: admin bisa mengatur DP minimal dan batas waktu pelunasan di web admin. Barang dikirim setelah DP. Tanpa bunga di fase 1.
> **Jawab:**

## Terkait
[[M14 Pembayaran Digital]] · [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] · [[U01 Web Admin & Back-office]] · [[M19 Logistik]]
