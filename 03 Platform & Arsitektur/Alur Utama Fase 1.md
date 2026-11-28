# Alur Utama Fase 1

Perjalanan pengguna yang harus bisa didemokan di akhir bulan 1.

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
  V2 -. opsional .-> S[Petugas isi hasil uji tanah]
  E --> R[Rekomendasi fosfat:<br/>kg P2O5 dan jumlah karung PrimePhos]
  S --> R
  V4 --> R
  R --> K[Masukkan ke keranjang]
  K --> O[Checkout: ambil di kios,<br/>bayar di kios atau online]
  O --> O2[Admin atau kios memproses pesanan:<br/>Siap diambil, lalu Selesai]
  R --> AI[Tanya AI: kenapa, kapan,<br/>cara pemupukan + sumber]
  AI -- belum pasti --> AG[Rujukan ke agronom di web admin]
  AG --> AI2[Jawaban agronom dikirim ke petani]
```

## Catatan
- Di diagram ini petani **tidak harus menunggu verifikasi** untuk melihat rekomendasi dan memesan (usulan, lihat Q-M22-2 di [[M22 Manajemen Jaringan (Petugas & Verifikasi)]]). Kalau owner memilih verifikasi wajib, rekomendasi dan toko baru terbuka setelah petak terverifikasi.
- Tanpa hasil uji tanah, rekomendasi tetap muncul dengan label **perkiraan** (Q-M06-5).

## Siapa memakai apa
| Langkah | App petani | App petugas | Web admin |
|---|---|---|---|
| Daftar & masuk | ✔ | ✔ (daftar dibantu) | kelola pengguna |
| Petak & tanaman | ✔ | lihat di wilayahnya | lihat semua |
| Verifikasi | lihat status | ✔ | putuskan eskalasi |
| Uji tanah | lihat, unggah foto | isi hasil | isi / koreksi |
| Rekomendasi fosfat | ✔ | — | kelola tabel dosis |
| Toko & pesanan | ✔ | — | kelola produk & pesanan |
| AI & rujukan | ✔ | — | jawab rujukan, kelola materi |
