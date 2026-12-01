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

Tim (Q-BY-1 ✅): **2 orang**, keduanya sambil kuliah. Kapasitas nyatanya dihitung di Q-BY-6.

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
| **Total penawaran** | Harga tetap/borongan (Q-BY-4 ✅) | Target sementara Rp 30–50 juta (Q-BY-3) |
| Garansi perbaikan bug setelah rilis | 1 bulan gratis, sudah termasuk harga (Q-BY-5) | |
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
> [!success] Q-BY-1 · untuk: Anda
> Siapa yang mengerjakan coding: Anda sendiri, atau bersama developer lain? Berapa orang?
> **Jawab:** saya dan teman saya 1 tim utamanya, tapi nanti kita akan mencari sesuai bidangnya, jadi misal front endnya kah atau apa tergantung kebutuhan dan tergantung apa yang mash belum bisa kami handle, tapi kurang lebih secara developmen kode dll itu dari kita langsung
> **Hasil:** Tim inti **2 orang** (PM + 1 developer) yang mengerjakan kode sendiri. Spesialis (misalnya front-end) dicari kalau ada bagian yang belum bisa ditangani. Keduanya sambil kuliah, jadi kapasitas nyatanya dihitung di Q-BY-6.

> [!todo] Q-BY-2 · konfirmasi: owner
> Berapa perkiraan jumlah **petani aktif** di uji coba dan berapa **staf MGI** yang memakai web admin? Angka ini dipakai untuk menghitung biaya operasional.
> **Jawab PM:** kurang tau jumlah pastinya nanti akan saya tanyakan tapi kurang lebih prediksi saya up to 100
> **Analisis:** Angka sementara untuk hitungan biaya: **hingga 100 petani**. Skalanya kecil, jadi biaya server dan OTP kemungkinan rendah (angka cek ulang). Jumlah staf MGI pengguna web admin masih perlu ditanyakan. Angka petani juga dipakai untuk target uji coba (Q-M22-4).
> **Konfirmasi:**

> [!todo] Q-BY-3 · konfirmasi: Anda
> Berapa **rate** harian atau bulanan yang Anda pakai, untuk Anda sebagai PM/analis dan untuk developer?
> **Jawab PM:** ini yang gabisa saya jawab, rencana saya itu mengerjakannya langsung borongan gitu bukan harian, soalnya saya juga sedang kuliah termasuk teman saya, jadi saya bingung terkait harga pribadi, pengennya saya nargetnya di kisaran 30an juta dengan scope fase 1 yang sudah dikunci jadi ketika ada penambahan fitur lain akan ada tambahan biayanya lagi, dimana 30jt ini juga masih ambigu untuk skala development seperti ini, nanti akan saya pikirkan ulang, tapi sepertinya meskipun patokan umumnya itu diharga ratusan juta saya akan tetap menjualnya diharga mentok 50jt (tanpa ai sepertinya, hanya sistem perhitungan yang biasa)
> **Analisis:** (1) Bentuknya **harga borongan**, bukan rate harian. Target sementara **Rp 30–50 juta** untuk scope fase 1 yang dikunci. (2) Gambaran: fase 1 ±70 hari-orang (52 bangun + 15 QA/UAT + 3 rilis, belum termasuk analisis), jadi Rp 30 juta ≈ Rp 430 ribu dan Rp 50 juta ≈ Rp 715 ribu per hari-orang. (3) Tetapkan satu angka yang sudah memuat cadangan risiko 15–20%. Biaya pihak ketiga tetap terpisah, dibayar owner. (4) "Tanpa AI" sejalan dengan rekomendasi berbasis tabel (Q-M04-6). Kalau owner memilih chat AI, tawarkan sebagai tambahan dengan harga sendiri. (5) Kalau harga disebut di rapat, cukup kisarannya. Angka final dikirim setelah scope dan keputusan AI disepakati.
> **Konfirmasi:**

> [!success] Q-BY-4 · untuk: Anda
> Model harga mana yang ditawarkan? **Harga tetap per fase** (owner tahu total sejak awal, risiko ada di Anda) atau **per bulan / per tim** (lebih aman bagi Anda kalau scope sering berubah)? Rekomendasi: harga tetap untuk scope fase 1 yang dikunci, ditambah aturan permintaan perubahan.
> **Jawab:** iya benar fase 1 harga tetap lalu misal ada perubahan dll itu nanti biayanya kena charge istilahnya, jadi ada tambahan biaya
> **Hasil:** **Harga tetap (borongan)** untuk scope fase 1 yang dikunci. Perubahan atau penambahan fitur dikenai biaya tambahan (bagian 6).

> [!todo] Q-BY-5 · konfirmasi: owner
> Setuju dengan termin 30/40/30 dan garansi 1 bulan?
> **Jawab PM:** iya boleh nanti akan saya konfirmasi ke owner lagi enaknya skema pembayarannya bagaimana, dan terkait garansi ini bisa dipastikan yang free 1 bulan dan ketika ada pengembangan lanjutan setelahnya itu akan ada biaya lagi
> **Analisis:** Garansi sudah fix: **gratis 1 bulan** setelah rilis, khusus perbaikan bug. Pengembangan lanjutan berbayar. Termin 30/40/30 dibawa ke owner sebagai usulan. Kalau owner minta skema lain, usahakan tetap ada pembayaran di awal sebelum pengerjaan dimulai.
> **Konfirmasi:**

> [!question] Q-BY-6 · untuk: Anda
> Berapa **hari kerja per minggu** yang realistis untuk Anda dan teman Anda selama Des 2026–Jan 2027, termasuk masa ujian kuliah?
> Fase 1 butuh ±70 hari-orang (±65 kalau AI memakai tabel, Q-M04-6). Dalam 8 minggu (±38 hari kerja), 2 orang penuh waktu punya ±76 hari-orang, jadi sudah pas-pasan. Kalau sambil kuliah, 8 minggu tidak cukup. Rekomendasi: hitung angka jujurnya sebelum rapat, lalu tawarkan ke owner salah satu: jadwal diperpanjang, scope dipotong, atau tambah orang.
> **Jawab:**
