# Estimasi & Harga

> [!warning] Semua angka hari di sini adalah **estimasi kasar saya** untuk 1 developer berpengalaman yang dibantu Claude Code. Mohon dikalibrasi dengan kecepatan Anda atau tim. Ubah angkanya di properti `estimasi_hari` tiap catatan modul, dan tabel di bawah ikut berubah.

## 1. Estimasi pembangunan per modul (fase 1)
![[Peta Modul.base#Fase 1]]

## 2. Kapasitas vs kebutuhan
| | Hari kerja |
|---|---|
| Kebutuhan pembangunan (jumlah tabel di atas) | ±52 |
| Bulan 1 (7 Des – 4 Jan, dipotong Natal & Tahun Baru) | ±19 per developer |
| → 1 developer | ±35% scope selesai di bulan 1 |
| → 2 developer | ±75% |
| → 3 developer | cukup, cadangan tipis |

Kalau timnya kecil, ada tiga pilihan:
1. **Tambah developer.** Biaya naik, jadwal aman.
2. **Sebagian pembangunan bergeser ke minggu 5–6**, berjalan bersamaan dengan QA. Waktu untuk revisi UAT jadi lebih sempit.
3. **Potong scope fase 1**, misalnya pembayaran cukup di kios (−2 hari), Model A satu penjual, dasbor cukup angka ringkas, atau mode offline petugas ditunda (±−3 hari, tapi verifikasi di sawah tanpa sinyal jadi sulit).

## 3. Komponen harga jasa
| Komponen | Cara hitung | Nilai |
|---|---|---|
| Analisis sistem & manajemen proyek | ⟨jumlah hari⟩ × ⟨rate⟩, atau paket | |
| Pembangunan | ±52 hari × ⟨rate developer⟩ | |
| QA, pendampingan UAT, revisi (bulan 2) | ±15 hari × ⟨rate⟩ | |
| Rilis & serah terima | ±3 hari × ⟨rate⟩ | |
| Cadangan risiko | 15–20% dari total di atas | |
| **Total penawaran** | | |
| Garansi perbaikan bug setelah rilis | Usulan 1 bulan, sudah termasuk harga | |
| Perawatan bulanan (opsional) | Paket bulanan terpisah | |

## 4. Biaya operasional (dibayar owner langsung, di luar harga jasa)
| Layanan | Perkiraan | Catatan |
|---|---|---|
| Supabase | mulai ±US$25/bulan (paket Pro) | Cek ulang. Paket gratis tidak cocok untuk produksi karena proyeknya bisa dijeda kalau tidak aktif |
| Google Play Console | US$25 sekali bayar | Cek ulang |
| Domain web admin | per tahun | Cek ulang |
| OTP WhatsApp/SMS | per pesan × jumlah login | Tergantung penyedia (Q-M01-4) |
| Penyedia AI | per pertanyaan × jumlah pertanyaan | Dihitung setelah Q-M04-4 dan Q-BY-2 |
| Peta | gratis atau berbayar | Tergantung Q-M02-4 |
| Payment gateway | biaya per transaksi | Kalau Q-M14-1 = B |
| Apple Developer | per tahun | Hanya kalau ada iOS (Q-U02-2) |

## 5. Usulan termin pembayaran
| Termin | Saat | Porsi |
|---|---|---|
| 1 | Tanda tangan kesepakatan | 30% |
| 2 | Demo prototipe akhir bulan 1 | 40% |
| 3 | Rilis uji coba setelah UAT | 30% |

## 6. Aturan perubahan scope
Permintaan di luar daftar fitur fase 1 dicatat sebagai **permintaan perubahan**: dihitung terpisah, atau menggantikan fitur lain yang bobotnya setara. Ini penting karena prototipe owner jauh lebih besar daripada fase 1.

## Pertanyaan
> [!question] Q-BY-1 · untuk: Anda
> Siapa yang mengerjakan coding: Anda sendiri, atau bersama developer lain? Berapa orang?
> **Jawab:**

> [!question] Q-BY-2 · untuk: owner
> Berapa perkiraan jumlah **petani aktif** di uji coba dan berapa **staf MGI** yang memakai web admin? Angka ini dipakai untuk menghitung biaya operasional.
> **Jawab:**

> [!question] Q-BY-3 · untuk: Anda
> Berapa **rate** harian atau bulanan yang Anda pakai, untuk Anda sebagai PM/analis dan untuk developer?
> **Jawab:**

> [!question] Q-BY-4 · untuk: Anda
> Model harga mana yang ditawarkan? **Harga tetap per fase** (owner tahu total sejak awal, risiko ada di Anda) atau **per bulan / per tim** (lebih aman bagi Anda kalau scope sering berubah)? Rekomendasi: harga tetap untuk scope fase 1 yang dikunci, ditambah aturan permintaan perubahan.
> **Jawab:**

> [!question] Q-BY-5 · untuk: Anda
> Setuju dengan termin 30/40/30 dan garansi 1 bulan?
> **Jawab:**
