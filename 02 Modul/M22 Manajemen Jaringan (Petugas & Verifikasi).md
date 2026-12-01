---
fase: Fase 1 (sebagian)
prioritas: inti
platform: [app-petugas, web-admin]
status: perlu-jawab
estimasi_hari: 7
tahap_owner: "2"
---
# M22 Manajemen Jaringan (Petugas & Verifikasi Lahan)

Petugas atau kader mendatangi petani, memeriksa identitas dan petaknya, lalu merekam batas petak dengan GPS. Langkah inilah yang membuat status petak menjadi **Terverifikasi**.

Arah sementara (Q-M22-2): verifikasi **tidak wajib**. Petani langsung bisa memakai aplikasi dengan nomor HP. Verifikasi menambah kepercayaan data lahan dan kualitas data latih AI.

## Yang sudah ada di prototipe owner
- Antrean tugas petugas (contoh: Bu Rini, wilayah Kec. Kemlagi, 20 desa), dibagi menjadi *verifikasi*, *kunjungan*, *eskalasi*.
- Contoh tugas: "Verifikasi: Bu Lastri, Mojodowo · daftar 21 Nov · petak 0,3 ha" dan "Petakan petak: Pak Sarno (sawah barat) · 0,4 ha sewa".
- Daftar periksa verifikasi: persetujuan sudah dibacakan, nama sesuai warga, petak ditemukan di lapangan, tidak ada anggota ganda (dicek dari HP), **GPS dicatat dengan berjalan keliling batas petak**.
- Hasil: *Verifikasi* atau *Eskalasi* ke manajer wilayah. "Tersinkron saat ada sinyal."
- Tombol "Daftarkan petani baru" (daftar dibantu).
- "Petugas hanya bisa membuka data petani di wilayah tugasnya."
- Cakupan wilayah per desa.

## Usulan isi fase 1
| Fitur | Platform | Catatan |
|---|---|---|
| Mode petugas di aplikasi yang sama | App | Muncul kalau akun berperan petugas. Satu aplikasi, satu rilis |
| Antrean verifikasi di wilayah tugas | App petugas | Petani dan petak baru otomatis masuk antrean |
| Daftar periksa + foto petak | App petugas | Sesuai prototipe |
| Rekam batas GPS (jalan keliling) | App petugas | Luas dihitung otomatis dan diberi label perkiraan |
| **Bisa dipakai tanpa sinyal** | App petugas | Disimpan di HP, dikirim otomatis saat ada sinyal. Di fase 1 hanya untuk mode petugas |
| Eskalasi | App → web admin | Petugas memutuskan di lapangan (Q-M02-3). Kalau ragu, diputuskan di web admin. Siapa orangnya menunggu Q-M22-3 |
| Atur petugas & wilayah tugas | Web admin | |
| Rekap cakupan sederhana | Web admin | Jumlah petani dan petak terverifikasi per desa |

## Ditunda
Kunjungan rutin, target cakupan per petugas, peran manajer wilayah terpisah, pengingat tugas lewat WhatsApp.

## Celah yang belum dikonsep owner
- **Siapa petugasnya?** Karyawan MGI, kader desa, atau penyuluh? Berapa orang di uji coba? Jawabannya menentukan pelatihan dan siapa yang menyediakan HP. → *Sementara: orang yang sudah ada di daerah uji coba, bukan perangkat desa atau penyuluh, kira-kira 10-an orang (Q-M22-1).*
- **Mode offline** adalah bagian paling rumit secara teknis. Usulan: di fase 1 hanya mode petugas yang bisa offline, karena belanja dan tanya AI memang butuh internet.
- **Verifikasi akun vs verifikasi petak.** Prototipe menggabungkannya dalam satu kunjungan. Petani bisa menambah petak setelah itu, jadi status petak perlu dicatat terpisah dari status akun.

## Pertanyaan
> [!todo] Q-M22-1 · konfirmasi: owner
> Siapa **petugas/kader**-nya, berapa orang di uji coba, dan siapa yang menyediakan HP?
> **Jawab PM:** ini kayaknya udah ada di beberapa daerah uji coba, tapi saya kurang tau detailnya, pokoknya itu udah ada orang kenala gitu, tapi harusnya bukan dari desa atau penyuluh sepertinya, jadi beda orang, dan mungkin kalo terkait jumlah orangnya itu tidak bisa dipastikan berapa, kalo 10 lebih sih kemungkinan tapi jga ga sebanyak itu
> **Analisis:** Info awal ini cukup untuk rancangan. Yang masih perlu dari owner: status petugas (karyawan MGI atau lepas), siapa koordinatornya, desa tugas masing-masing, dan siapa yang menyediakan HP. Data nama + desa tugas dibutuhkan paling lambat 18 Des 2026, sebelum fitur verifikasi dibangun.
> **Konfirmasi:**

> [!todo] Q-M22-2 · konfirmasi: owner
> Apakah petani **harus terverifikasi dulu** sebelum bisa belanja atau memakai AI?
> Rekomendasi: **tidak**. Petani langsung bisa memakai aplikasi. Verifikasi menambah kepercayaan, dan baru diwajibkan untuk fitur keuangan nanti. Kalau diwajibkan sekarang, petani harus menunggu kunjungan petugas sebelum bisa memakai apa pun.
> **Jawab PM:** iya setuju, jadi fokusannya di fase 1 pakai no tlp dan bisa digunakan tanpa verif dll, toh juga sebagai pengenalan aplikasi juga terlebih dulu
> **Analisis:** Sejalan dengan rekomendasi.
> **Konfirmasi:**

> [!todo] Q-M22-3 · konfirmasi: owner
> Siapa yang memutuskan kasus **eskalasi** di fase 1?
> **Jawab PM:** nanti saya akan diskusikan kepada owner juga
> **Analisis:** Usulan: petugas memutuskan di lapangan (sesuai Q-M02-3). Kalau petugas ragu, **koordinator petugas atau admin operasional MGI** memutuskan di web admin. Sebaiknya bukan developer, karena ini keputusan bisnis (lihat Q-U01-3).
> **Konfirmasi:**

> [!todo] Q-M22-4 · konfirmasi: owner
> Berapa target jumlah petani dan petak terverifikasi selama uji coba?
> **Jawab PM:** kurang tau angka pastinya, akan saya konfirmasikan juga nantinya
> **Analisis:** Angka ini juga menjadi ukuran berhasil di [[M25 Dasbor Pusat]]. Minta angka per desa uji coba, misalnya jumlah petani dan petak per desa.
> **Konfirmasi:**

## Terkait
[[M01 Identitas & Akun Petani]] · [[M02 Manajemen Lahan]] · [[U01 Web Admin & Back-office]]
