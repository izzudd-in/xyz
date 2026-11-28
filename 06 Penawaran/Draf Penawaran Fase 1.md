---
status: draf
versi: "0.1"
---
# Penawaran Pengembangan PrimePhos Tani — Fase 1

> [!info] Draf. Bagian bertanda ⟨…⟩ diisi setelah pertanyaan terkait dijawab. Untuk dikirim ke owner: menu ⋯ → *Export to PDF*.

**Kepada:** PT Madura Guano Industri
**Dari:** ⟨nama Anda / tim⟩
**Tanggal:** ⟨…⟩

## 1. Latar
PrimePhos Tani dirancang owner sebagai aplikasi "dari lahan sampai pasar" dengan 25 modul dan 8 peran pengguna. Fase 1 mengambil bagian terpenting untuk uji coba di Kec. Kemlagi, Kab. Mojokerto: petani bisa mendaftar, mencatat lahannya, diverifikasi petugas, mendapat rekomendasi pupuk fosfat yang sesuai dengan lahan dan tanamannya, lalu membeli PrimePhos langsung dari aplikasi.

## 2. Tujuan fase 1
- Petani uji coba terdaftar dan lahannya terverifikasi.
- Rekomendasi fosfat berdasarkan data lahan, tanaman, dan uji tanah, dengan sumber yang jelas.
- Pesanan PrimePhos bisa dibuat dari aplikasi.
- Ukuran berhasil: ⟨Q-M25-1, Q-M22-4⟩

## 3. Yang dikerjakan
### Aplikasi Android "PrimePhos Tani" (petani & petugas)
- Daftar & masuk dengan OTP, profil, nomor anggota, persetujuan data, hapus akun
- Petak lahan: status lahan, luas, tanaman yang ditanam
- Mode petugas: antrean verifikasi, daftar periksa, rekam batas petak dengan GPS, bisa dipakai tanpa sinyal, daftarkan petani
- Hasil uji tanah per petak
- Rekomendasi pupuk fosfat (kalkulator dosis + penjelasan AI), langsung bisa dimasukkan ke keranjang
- Toko: katalog, keranjang, pesanan, status pesanan, pembayaran ⟨Q-M14-1⟩
- AI Tani: tanya jawab teks dengan sumber, rujukan ke agronom

### Web Admin (tim MGI)
- Pengguna, peran, wilayah petugas
- Verifikasi & eskalasi
- Produk, stok, pesanan ⟨+ portal kios kalau Model B⟩
- Tabel dosis, kadar produk, materi AI, kotak rujukan agronom
- Ringkasan uji coba & jejak audit

### Teknis
- Server Supabase staging & produksi, aturan akses data di database, cadangan data, pemantauan error
- Rilis ke Google Play dan web admin online

## 4. Tidak termasuk fase 1
Modul berikut ada di rancangan owner dan bisa dikerjakan di fase berikutnya: alur kasus hama & penyakit, cuaca, pantauan satelit, edukasi & video, pembukuan & simulasi usaha, pembiayaan, asuransi, pasar panen, jual kolektif, logistik, komunitas, koperasi, riset & uji lapang, jasa pertanian, portal mitra (agronom, koperasi, pembeli, bank), dasbor pusat lengkap, versi Kamboja & bahasa Khmer/Inggris, tanya AI dengan suara, diagnosis dari foto, aplikasi iPhone.

## 5. Jadwal
| Minggu | Kegiatan | Hasil |
|---|---|---|
| 0 | Kesepakatan & persiapan akun | Akun-akun siap atas nama PT MGI |
| 1–4 | Pembangunan | **Demo prototipe aplikasi & web** (akhir minggu 4) |
| 5 | QA internal & uji kualitas AI | |
| 6 | Uji pengguna di lapangan (petani & petugas) | Daftar revisi |
| 7 | Revisi | |
| 8 | Uji tertutup Play Store, serah terima | **Rilis uji coba** |

## 6. Yang perlu disiapkan owner
| Item | Paling lambat |
|---|---|
| Kadar P₂O₅ resmi PrimePhos | Minggu 3 |
| Tabel acuan dosis & materi AI yang disetujui agronom | Minggu 3 |
| Agronom penjawab rujukan | Minggu 5 |
| Akun Google Play Console organisasi, penyedia OTP, ⟨payment gateway⟩ | Minggu 1 |
| Kebijakan privasi & syarat layanan | Minggu 6 |
| Petugas, petani, dan HP untuk uji lapangan | Minggu 6 |

Kalau item ini terlambat, jadwal bergeser sebanyak keterlambatannya.

## 7. Biaya
| Komponen | Nilai |
|---|---|
| Jasa pengembangan fase 1 | ⟨Q-BY-3⟩ |
| Garansi perbaikan bug 1 bulan setelah rilis | termasuk |
| Perawatan bulanan (opsional) | ⟨…⟩ / bulan |

Biaya layanan pihak ketiga (server, OTP, AI, Play Store, domain, payment gateway) dibayar langsung oleh owner. Perkiraannya: ⟨lampiran⟩.

## 8. Termin
30% saat kesepakatan · 40% saat demo prototipe · 30% saat rilis uji coba ⟨Q-BY-5⟩

## 9. Ketentuan
- Permintaan di luar daftar bagian 3 dihitung sebagai permintaan perubahan.
- Revisi di bulan 2 mencakup perbaikan dan penyesuaian dari hasil uji, bukan fitur baru.
- Kode sumber dan seluruh akun menjadi milik PT MGI setelah pelunasan.
