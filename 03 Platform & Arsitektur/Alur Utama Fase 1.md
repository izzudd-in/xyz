# Alur Utama Fase 1

Perjalanan pengguna yang harus bisa didemokan pada 25 Jan 2027. Revisi 2 Des: keanggotaan berbasis NIK + KTP, verifikasi akun wajib, tanpa OTP, tanpa AI, tanpa keranjang.

```mermaid
flowchart TD
  P[Petugas daerah mengajak petani] --> B[Daftar anggota: NIK, foto KTP,<br/>data diri sesuai KTP, PIN, persetujuan data]
  B --> Q[Diteruskan otomatis ke petugas<br/>di daerah alamat petani]
  Q --> Q2{Petugas: terima / tolak}
  Q2 -- Terima --> C[Akun aktif: nomor & kartu anggota]
  Q2 -- Tolak --> X[Petani diberi tahu]
  C --> D[Tambah petak: desa, perkiraan luas, jenis lahan]
  D --> E[Isi tanaman: komoditas dari daftar agronom]
  D --> V[Petak masuk antrean petugas]
  V --> V2[Petugas datang: daftar periksa,<br/>jalan keliling batas GPS, foto]
  V2 --> V4[Petak Terverifikasi, luas terukur.<br/>Klaim bisa dialihkan → petak lama nonaktif]
  W[Rumus & takaran dari agronom<br/>+ data tanah per daerah] --> R
  E --> R[Rekomendasi PrimePhos: kg & kemasan.<br/>Hanya saran pemakaian]
  V4 --> R
  R --> O[Pesan: pilih kemasan, jumlah bebas.<br/>Lunas atau DP/cicil]
  O --> O1{Bayar}
  O1 -- Online --> O2[Payment gateway]
  O1 -- Tunai --> O3[Ke petugas → setoran ke pusat]
  O2 --> O4[Admin memproses pesanan.<br/>Petugas mengoordinasi pengantaran, tanpa ongkir]
  O3 --> O4
```

## Catatan
- Akun **wajib diterima petugas** sebelum bisa dipakai (Q-M22-2). Petugas hanya melihat data terbatas (Q-M01-7).
- Rekomendasi memakai **rumus tetap dari agronom**, bukan AI (Q-M04-6). Daerah yang belum diuji coba diberi keterangan *mengacu data daerah X* (Q-M06-5).
- Petani boleh memesan berapa pun. Rekomendasi hanya saran.

## Siapa memakai apa
| Langkah | App petani | App petugas | Web admin |
|---|---|---|---|
| Daftar & masuk | ✔ | bantu daftar, terima/tolak akun | kelola anggota, periksa foto KTP |
| Petak & tanaman | ✔ | lihat di daerahnya, alih klaim | lihat semua |
| Verifikasi petak | lihat status | ✔ (bisa tanpa sinyal) | ubah keputusan kalau perlu |
| Data tanah | lihat | — | agronom mengisi hasil uji |
| Rekomendasi PrimePhos | ✔ | — | agronom mengisi komoditas, rumus & takaran |
| Pesanan & bayar | ✔ | terima tunai, setor, antar | produk, stok per gudang, pesanan, keuangan |
| Bantuan | lewat petugas | ✔ | — |
