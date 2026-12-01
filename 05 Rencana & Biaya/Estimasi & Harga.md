# Estimasi & Harga

> [!warning] Angka hari adalah **estimasi kasar** untuk 1 developer yang dibantu Claude Code. Ubah di properti `estimasi_hari` tiap catatan modul, tabel di bawah ikut berubah.

## 1. Estimasi pembangunan per modul (fase 1)
![[Peta Modul.base#Fase 1]]

Perubahan 1 Des: M04 −5 hari (AI tanpa chat, Q-M04-6), U02 +5 hari (server VPS sendiri, Q-PL-3). Total tetap **±52 hari**.

## 2. Kebutuhan vs kapasitas
| Pekerjaan | Hari-orang |
|---|---|
| Pembangunan (tabel di atas) | ±52 |
| QA, UAT, revisi | ±15 |
| Rilis & serah terima | ±3 |
| **Total** | **±70** |

Kapasitas tim 2 orang (Q-BY-1 ✅, Q-BY-6 ✅):

| Masa | Kapasitas | Dipakai untuk |
|---|---|---|
| 1–19 Des (masih kuliah) | Terbatas. Asumsi ±6 hari-orang | Akun & dokumen, desain tampilan (desainer), fondasi awal server |
| 21 Des – 22 Jan (bulan 1) | 23 hari kerja × 2 = 46 | Pembangunan |
| 25 Jan – 19 Feb (bulan 2) | 20 hari kerja × 2 = 40 | QA, UAT, revisi, rilis (butuh ±18) |

Pembangunan **pas-pasan** (±52 dibutuhkan, ±52 tersedia), tanpa cadangan di bulan 1. Cadangannya ada di bulan 2 (40 tersedia, ±18 dibutuhkan): kalau pembangunan molor, sisa fitur dikerjakan di minggu QA, dengan risiko waktu revisi UAT menyempit. Kalau molor lebih jauh, pakai potongan scope:
- pembayaran cukup tunai (−2 hari),
- dasbor cukup angka ringkas (−1 hari),
- mode offline petugas ditunda (±−3 hari, tapi verifikasi di sawah tanpa sinyal jadi sulit).

Desainer tampilan direkrut untuk masa persiapan (Q-BY-6), supaya developer bisa fokus ke fondasi. Biayanya diambil dari harga borongan.

## 3. Harga jasa
**Harga tetap (borongan)** untuk scope fase 1 yang dikunci (Q-BY-4 ✅), kisaran **Rp 30–50 juta** (Q-BY-3 ✅). Biaya pihak ketiga **tidak termasuk**, dibayar owner langsung (bagian 4).

### Porsi per bagian (dasar: hari-orang)
| Bagian | Hari-orang | Porsi | Dari Rp 30 jt | Dari Rp 50 jt |
|---|---|---|---|---|
| Aplikasi Android (petani & petugas) | ±20 | ±30% | ±9 jt | ±15 jt |
| Web admin (operasional, agronom, dasbor) | ±14,5 | ±20% | ±6 jt | ±10 jt |
| Server, database & keamanan data | ±17,5 | ±25% | ±7,5 jt | ±12,5 jt |
| Uji lapangan, revisi & rilis | ±18 | ±25% | ±7,5 jt | ±12,5 jt |
| **Total** | **±70** | **100%** | **Rp 30 jt** | **Rp 50 jt** |

Analisis sistem, desain tampilan, manajemen proyek, pengurusan akun, dan garansi 1 bulan sudah termasuk, tersebar di keempat bagian.

Pembagian hari pembangunan per platform (dasar porsi di atas):

| Modul | App | Web | Server |
|---|---|---|---|
| M01 Akun | 3 | 1 | 1 |
| M02 Lahan | 3 | 1 | 1 |
| M03 Musim tanam | 1 | – | – |
| M04 AI (data latih + tinjauan) | – | 1 | 1 |
| M06 Rekomendasi | 2 | 1,5 | 1,5 |
| M07 Tanah | 1 | 1 | – |
| M14 Pembayaran | 1 | – | 2 |
| M16 Toko | 3 | 2,5 | 1,5 |
| M22 Petugas | 5 | 1,5 | 0,5 |
| M25 Dasbor | – | 2 | – |
| U01 Web admin | – | 3 | – |
| U02 Fondasi | 1 | – | 9 |
| **Total (52)** | **20** | **14,5** | **17,5** |

> [!note] Catatan internal, tidak masuk dokumen owner
> Rp 30 jt ≈ Rp 430 rb dan Rp 50 jt ≈ Rp 715 rb per hari-orang. Angka final sebaiknya sudah memuat cadangan risiko 15–20% dan biaya desainer.

## 4. Biaya operasional (dibayar owner langsung, di luar harga jasa)
Skala: ±100 petani, <10 staf (Q-BY-2). Semua harga **perkiraan, cek ulang**.

| Layanan | Perkiraan | Catatan |
|---|---|---|
| VPS di Indonesia (2 vCPU, 4 GB) | ±Rp 150–350 rb/bulan | Produksi + staging dalam satu server (Q-PL-3) |
| Penyimpanan backup di luar VPS | ±Rp 0–50 rb/bulan | Data 100 petani masih kecil |
| Domain web admin | ±Rp 150–350 rb/tahun | `.co.id` butuh dokumen badan usaha |
| Google Play Console | US$25 sekali bayar | Akun organisasi atas nama PT MGI |
| OTP WhatsApp/SMS | ±Rp 300–700 per kode | Penyedia dipilih di masa persiapan (Q-M01-4) |
| Payment gateway | Per transaksi (QRIS ±0,7%, VA ±Rp 4–5 rb) | Tanpa biaya bulanan (Q-M14-1) |
| Peta OSM + citra satelit, push notification, pemantauan error | Rp 0 | Paket gratis. Lisensi citra satelit dicek (Q-M02-4) |
| Penyedia AI | Rp 0 | Tidak dipakai di fase 1 (Q-M04-4 ✅) |
| Apple Developer | US$99/tahun | Hanya kalau ada iPhone (fase berikutnya) |

Perkiraan biaya rutin: **±Rp 0,3–0,6 juta/bulan** di luar biaya per transaksi (cek ulang).

## 5. Termin pembayaran (usulan, Q-BY-5)
| Termin | Saat | Porsi |
|---|---|---|
| 1 | Tanda tangan kesepakatan (Des 2026) | 30% |
| 2 | Demo prototipe (25 Jan 2027) | 40% |
| 3 | Rilis uji coba (22 Feb 2027) | 30% |

## 6. Garansi & setelahnya
- Garansi perbaikan bug **gratis 1 bulan** setelah rilis fase 1 (sampai ±22 Mar 2027).
- Lewat dari itu, perbaikan dan fitur baru **berbayar**. Bentuk kerja sama lanjutan: Q-BY-7.

## 7. Aturan perubahan scope
Permintaan di luar daftar fitur fase 1 dicatat sebagai **permintaan perubahan**: dihitung terpisah, atau menggantikan fitur lain yang bobotnya setara. Ini penting karena prototipe owner jauh lebih besar daripada fase 1.

## Pertanyaan
> [!success] Q-BY-1 · untuk: Anda
> Siapa yang mengerjakan coding: Anda sendiri, atau bersama developer lain? Berapa orang?
> **Jawab:** saya dan teman saya 1 tim utamanya, tapi nanti kita akan mencari sesuai bidangnya, jadi misal front endnya kah atau apa tergantung kebutuhan dan tergantung apa yang mash belum bisa kami handle, tapi kurang lebih secara developmen kode dll itu dari kita langsung
> **Hasil:** Tim inti **2 orang** (PM + 1 developer) yang mengerjakan kode sendiri. Spesialis (misalnya front-end) dicari kalau ada bagian yang belum bisa ditangani. Keduanya sambil kuliah, jadi kapasitas nyatanya dihitung di Q-BY-6.

> [!todo] Q-BY-2 · konfirmasi: owner
> Berapa perkiraan jumlah **petani aktif** di uji coba dan berapa **staf MGI** yang memakai web admin? Angka ini dipakai untuk menghitung biaya operasional.
> **Jawab PM:** kurang tau jumlah pastinya nanti akan saya tanyakan tapi kurang lebih prediksi saya up to 100. *(Tambahan 1 Des)* iya kurang lebih hanya 100 user petani saja termasuk dengan ketua poktannya gitu dan staff mgi ya under 10 tidak sebanyak itu
> **Analisis:** Angka hitungan: **±100 petani (termasuk ketua poktan)** dan **<10 staf MGI**. Dengan skala ini biaya server dan OTP kecil (bagian 4). Owner cukup mengiyakan. Angka petani juga dipakai untuk target uji coba (Q-M22-4).
> **Konfirmasi:**

> [!success] Q-BY-3 · untuk: Anda
> Berapa **rate** harian atau bulanan yang Anda pakai, untuk Anda sebagai PM/analis dan untuk developer?
> **Jawab PM:** ini yang gabisa saya jawab, rencana saya itu mengerjakannya langsung borongan gitu bukan harian, soalnya saya juga sedang kuliah termasuk teman saya, jadi saya bingung terkait harga pribadi, pengennya saya nargetnya di kisaran 30an juta dengan scope fase 1 yang sudah dikunci jadi ketika ada penambahan fitur lain akan ada tambahan biayanya lagi, dimana 30jt ini juga masih ambigu untuk skala development seperti ini, nanti akan saya pikirkan ulang, tapi sepertinya meskipun patokan umumnya itu diharga ratusan juta saya akan tetap menjualnya diharga mentok 50jt (tanpa ai sepertinya, hanya sistem perhitungan yang biasa)
> **Analisis:** (1) Bentuknya **harga borongan**, bukan rate harian. Target sementara **Rp 30–50 juta** untuk scope fase 1 yang dikunci. (2) Gambaran: fase 1 ±70 hari-orang, jadi Rp 30 juta ≈ Rp 430 ribu dan Rp 50 juta ≈ Rp 715 ribu per hari-orang. (3) Tetapkan satu angka yang sudah memuat cadangan risiko 15–20%. (4) "Tanpa AI" sejalan dengan rekomendasi berbasis tabel (Q-M04-6). (5) Di rapat cukup kisarannya. Angka final dikirim setelah scope disepakati.
> **Konfirmasi:** iya benar kurang lebih seperti itu, jadi terkait biaya pihak ketiganya itu nanti bukan include di kita
> **Hasil:** Harga borongan kisaran **Rp 30–50 juta** untuk scope fase 1 yang dikunci. Biaya pihak ketiga **tidak termasuk**, dibayar owner. Di dokumen owner ditulis sebagai kisaran + porsi per bagian (bagian 3).

> [!success] Q-BY-4 · untuk: Anda
> Model harga mana yang ditawarkan? **Harga tetap per fase** (owner tahu total sejak awal, risiko ada di Anda) atau **per bulan / per tim** (lebih aman bagi Anda kalau scope sering berubah)? Rekomendasi: harga tetap untuk scope fase 1 yang dikunci, ditambah aturan permintaan perubahan.
> **Jawab:** iya benar fase 1 harga tetap lalu misal ada perubahan dll itu nanti biayanya kena charge istilahnya, jadi ada tambahan biaya
> **Hasil:** **Harga tetap (borongan)** untuk scope fase 1 yang dikunci. Perubahan atau penambahan fitur dikenai biaya tambahan (bagian 7).

> [!todo] Q-BY-5 · konfirmasi: owner
> Setuju dengan termin 30/40/30 dan garansi 1 bulan?
> **Jawab PM:** iya boleh nanti akan saya konfirmasi ke owner lagi enaknya skema pembayarannya bagaimana, dan terkait garansi ini bisa dipastikan yang free 1 bulan dan ketika ada pengembangan lanjutan setelahnya itu akan ada biaya lagi. *(Tambahan 1 Des)* iya benar, dan sistemnya ini kurang lebih kita (saya dan teman saya) itu adalah developer tetapnya perusahaan ini, dan terkait garansi juga 1 bulan dari hasil develop fase 1, misal melebihi itu berarti ada skema tambahan biaya lagi seperti halnya ketika nambah fitur
> **Analisis:** Garansi di sisi tim sudah jelas: **gratis 1 bulan** setelah rilis fase 1, khusus perbaikan bug, lewat dari itu berbayar. Termin 30/40/30 dibawa sebagai usulan dengan tanggal baru (bagian 5). Karena tim akan menjadi **developer tetap** MGI, bentuk kerja sama setelah garansi perlu disepakati juga (Q-BY-7). Kalau owner minta skema termin lain, usahakan tetap ada pembayaran di awal.
> **Konfirmasi:**

> [!success] Q-BY-6 · untuk: Anda
> Berapa **hari kerja per minggu** yang realistis untuk Anda dan teman Anda selama Des 2026–Jan 2027, termasuk masa ujian kuliah?
> **Jawab:** sepertinya range tanggal 1-19 desember masih kepecah fokus sama kuliah ngga sepenuhnya bisa menghandle ini, tapi setelah itu kemungkinan besar akan fokus pada develop ini, jadi rencananya di masa itu juga nantinya akan menghire orang untuk mendesain tampilan dll,
> **Hasil:** 1–19 Des menjadi **masa persiapan** (akun, dokumen, data dari owner, desain tampilan oleh desainer, fondasi awal). Pengerjaan penuh mulai **21 Des 2026**: demo prototipe 25 Jan, rilis uji coba **22 Feb 2027** ([[Jadwal Fase 1]]). Kapasitas di bagian 2.

> [!question] Q-BY-7 · untuk: owner
> Setelah garansi 1 bulan, kerja sama lanjutan berbentuk apa? (a) **paket perawatan bulanan**: server, akun, pembaruan keamanan, perbaikan kecil, dukungan admin; atau (b) **per pekerjaan**: dibayar setiap ada perbaikan atau fitur baru.
> Rekomendasi: (a) untuk perawatan rutin, karena server VPS dan akun-akun perlu dirawat terus. Fitur baru tetap dihitung per pekerjaan.
> **Jawab:**

> [!question] Q-BY-8 · untuk: Anda
> Kalau owner memilih paket perawatan bulanan (Q-BY-7), berapa harganya per bulan dan apa saja isinya? Boleh dijawab setelah rapat.
> **Jawab:**
