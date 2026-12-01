# Alur Utama Fase 1

Perjalanan pengguna yang harus bisa didemokan pada 25 Jan 2027.

```mermaid
flowchart TD
  A[Petani unduh aplikasi] --> B[Daftar: nama, HP, desa<br/>+ persetujuan data]
  B --> C[Masuk dengan OTP]
  C --> D[Tambah petak:<br/>status lahan, perkiraan luas]
  D --> E[Isi tanaman yang ditanam]
  D --> V[Petak masuk antrean petugas]
  V --> V2[Petugas datang: daftar periksa,<br/>jalan keliling batas GPS, foto]
  V2 --> V3{Hasil}
  V3 -- Sesuai --> V4[Petak Terverifikasi,<br/>luas terukur]
  V3 -- Ragu --> V5[Eskalasi ke admin]
  W[Data tanah per wilayah<br/>+ data uji coba PrimePhos] --> R
  E --> R[Rekomendasi PrimePhos:<br/>kg P2O5, kg & jumlah karung]
  V4 --> R
  R --> K[Masukkan ke keranjang]
  K --> O[Checkout: ambil di titik ambil MGI<br/>atau diantar · bayar online atau tunai]
  O --> O2[Admin MGI memproses pesanan:<br/>Disiapkan → Siap diambil/Dikirim → Selesai]
  R --> L[Tercatat sebagai data latih<br/>untuk AI milik MGI nanti]
  L --> AG[Agronom meninjau contoh<br/>rekomendasi di web admin]
```

## Catatan
- Petani **tidak harus menunggu verifikasi** untuk melihat rekomendasi dan memesan (Q-M22-2).
- Tanpa hasil uji tanah, rekomendasi tetap muncul dengan label **perkiraan** (Q-M06-5).
- Chat AI tidak ada di fase 1 (Q-M04-6). "AI" fase 1 adalah rekomendasi dosis.

## Siapa memakai apa
| Langkah | App petani | App petugas | Web admin |
|---|---|---|---|
| Daftar & masuk | ✔ | ✔ (daftar dibantu) | kelola pengguna |
| Petak & tanaman | ✔ | lihat di wilayahnya | lihat semua |
| Verifikasi | lihat status | ✔ | putuskan eskalasi |
| Data tanah | lihat (perkiraan wilayah / hasil uji) | isi hasil uji petak (opsional) | kelola data per wilayah |
| Rekomendasi PrimePhos | ✔ | — | kelola tabel dosis, tinjauan agronom |
| Toko & pesanan | ✔ | — | kelola produk, ongkir & pesanan |
| Bantuan | tombol WhatsApp CS | — | — |
