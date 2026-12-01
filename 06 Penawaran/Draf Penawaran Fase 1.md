---
status: draf
versi: "0.2"
---
# Penawaran Pengembangan PrimePhos Tani — Fase 1

> [!info] Draf penawaran resmi, dikirim **setelah** rapat 1 Des. Bagian bertanda ⟨…⟩ diisi dari hasil rapat. Isi lengkap rancangan ada di [[Ringkasan Rancangan Fase 1]]. Untuk dikirim ke owner: menu ⋯ → *Export to PDF*.

**Kepada:** PT Madura Guano Industri
**Dari:** ⟨nama Anda / tim⟩
**Tanggal:** ⟨…⟩

## 1. Latar
PrimePhos Tani dirancang owner sebagai aplikasi "dari lahan sampai pasar" dengan 25 modul dan 8 peran pengguna. Fase 1 mengambil bagian terpenting untuk uji coba di Kec. Kemlagi, Kab. Mojokerto: petani bisa mendaftar, mencatat lahannya, diverifikasi petugas, mendapat rekomendasi jumlah PrimePhos yang sesuai dengan lahan dan tanamannya, lalu membeli PrimePhos langsung dari aplikasi.

## 2. Tujuan fase 1
- Petani uji coba terdaftar dan lahannya terverifikasi.
- Rekomendasi PrimePhos berdasarkan data lahan, tanaman, data tanah wilayah, dan hasil uji coba, dengan dasar yang jelas.
- Pesanan PrimePhos bisa dibuat dan dibayar dari aplikasi.
- Ukuran berhasil: ⟨Q-M25-1, Q-M22-4⟩

## 3. Yang dikerjakan
### Aplikasi Android "PrimePhos Tani" (petani & petugas) — React Native
- Daftar & masuk dengan OTP, profil, nomor anggota, persetujuan data, hapus akun, tombol bantuan WhatsApp CS
- Petak lahan di peta: status lahan, luas, tanaman yang ditanam
- Mode petugas: antrean verifikasi, daftar periksa, rekam batas petak dengan GPS, bisa dipakai tanpa sinyal, daftarkan petani
- Data tanah: perkiraan dari data wilayah, hasil uji petak oleh petugas (opsional)
- Rekomendasi PrimePhos ("AI" fase 1): kalkulator dosis + penjelasan, langsung bisa dimasukkan ke keranjang
- Toko PrimePhos: katalog, keranjang, ambil atau diantar, bayar online atau tunai, status pesanan

### Web Admin (tim MGI) — Next.js
- Pengguna, peran, wilayah petugas
- Verifikasi & eskalasi
- Produk, stok, ongkir, pesanan
- Tabel dosis berversi, kadar produk, data tanah per wilayah, tinjauan agronom
- Ringkasan uji coba & jejak audit

### Teknis
- Server VPS di Indonesia (staging & produksi): backend TypeScript, PostgreSQL + PostGIS, login OTP, foto privat
- Aturan akses data yang diuji otomatis, backup harian di luar server, pemantauan error
- Semua akun atas nama PT MGI. Rilis ke Google Play dan web admin online

## 4. Tidak termasuk fase 1
Modul berikut ada di rancangan owner dan bisa dikerjakan di fase berikutnya: chat AI (teks, suara, foto), alur kasus hama & penyakit, cuaca, pantauan satelit, edukasi & video, pembukuan & simulasi usaha, pembiayaan, asuransi, pasar panen, jual kolektif, logistik, komunitas, koperasi, riset & uji lapang, jasa pertanian, portal mitra (kios, agronom, koperasi, pembeli, bank), dasbor pusat lengkap, versi Kamboja & bahasa Khmer/Inggris, aplikasi iPhone.

## 5. Jadwal
| Masa | Kegiatan | Hasil |
|---|---|---|
| 1–19 Des 2026 | Kesepakatan & persiapan akun, data dari owner, desain tampilan | Akun-akun siap atas nama PT MGI |
| 21 Des – 22 Jan | Pembangunan | **Demo prototipe aplikasi & web** (25 Jan 2027) |
| 25–29 Jan | QA internal & uji kualitas rekomendasi | |
| 1–5 Feb | Uji pengguna di lapangan (petani & petugas) | Daftar revisi |
| 8–12 Feb | Revisi | |
| 15–19 Feb | Uji tertutup Google Play, serah terima | **Rilis uji coba** (22 Feb 2027) |

## 6. Yang perlu disiapkan owner
| Item | Paling lambat |
|---|---|
| Dokumen badan usaha untuk akun atas nama MGI | 8 Des 2026 |
| Data uji coba PrimePhos, data produk, titik ambil & ongkir, data petugas, nama agronom | 18 Des 2026 |
| Kadar P₂O₅ resmi PrimePhos dan tabel dosis yang disetujui agronom | 8 Jan 2027 |
| Petugas, petani, dan HP untuk uji lapangan | 29 Jan 2027 |
| Persetujuan kebijakan privasi & syarat layanan (draf dari tim) | 5 Feb 2027 |

Kalau item ini terlambat, jadwal bergeser sebanyak keterlambatannya.

## 7. Biaya
| Komponen | Nilai |
|---|---|
| Jasa pengembangan fase 1 (borongan) | ⟨angka final, dalam kisaran Rp 30–50 juta⟩ |
| Garansi perbaikan bug 1 bulan setelah rilis | termasuk |
| Perawatan setelah garansi | ⟨Q-BY-7, Q-BY-8⟩ |

Biaya layanan pihak ketiga (server VPS, OTP, Google Play, domain, payment gateway) dibayar langsung oleh owner, perkiraan ±Rp 0,3–0,6 juta/bulan di luar biaya per transaksi. Rinciannya: ⟨lampiran⟩.

## 8. Termin
30% saat kesepakatan · 40% saat demo prototipe (25 Jan 2027) · 30% saat rilis uji coba (22 Feb 2027) ⟨Q-BY-5⟩

## 9. Ketentuan
- Permintaan di luar daftar bagian 3 dihitung sebagai permintaan perubahan.
- Revisi di bulan 2 mencakup perbaikan dan penyesuaian dari hasil uji, bukan fitur baru.
- Kode sumber dan seluruh akun menjadi milik PT MGI setelah pelunasan.
