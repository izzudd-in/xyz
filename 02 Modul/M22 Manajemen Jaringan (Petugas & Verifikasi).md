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
| Eskalasi | App → web admin | Di fase 1 yang memutuskan adalah admin (menggantikan manajer wilayah) |
| Atur petugas & wilayah tugas | Web admin | |
| Rekap cakupan sederhana | Web admin | Jumlah petani dan petak terverifikasi per desa |

## Ditunda
Kunjungan rutin, target cakupan per petugas, peran manajer wilayah terpisah, pengingat tugas lewat WhatsApp.

## Celah yang belum dikonsep owner
- **Siapa petugasnya?** Karyawan MGI, kader desa, atau penyuluh? Berapa orang di uji coba? Jawabannya menentukan pelatihan dan siapa yang menyediakan HP.
- **Mode offline** adalah bagian paling rumit secara teknis. Usulan: di fase 1 hanya mode petugas yang bisa offline, karena belanja dan tanya AI memang butuh internet.
- **Verifikasi akun vs verifikasi petak.** Prototipe menggabungkannya dalam satu kunjungan. Petani bisa menambah petak setelah itu, jadi status petak perlu dicatat terpisah dari status akun.

## Pertanyaan
> [!question] Q-M22-1 · untuk: owner
> Siapa **petugas/kader**-nya, berapa orang di uji coba, dan siapa yang menyediakan HP?
> **Jawab:**

> [!question] Q-M22-2 · untuk: owner
> Apakah petani **harus terverifikasi dulu** sebelum bisa belanja atau memakai AI?
> Rekomendasi: **tidak**. Petani langsung bisa memakai aplikasi. Verifikasi menambah kepercayaan, dan baru diwajibkan untuk fitur keuangan nanti. Kalau diwajibkan sekarang, petani harus menunggu kunjungan petugas sebelum bisa memakai apa pun.
> **Jawab:**

> [!question] Q-M22-3 · untuk: owner
> Siapa yang memutuskan kasus **eskalasi** di fase 1?
> **Jawab:**

> [!question] Q-M22-4 · untuk: owner
> Berapa target jumlah petani dan petak terverifikasi selama uji coba?
> **Jawab:**

## Terkait
[[M01 Identitas & Akun Petani]] · [[M02 Manajemen Lahan]] · [[U01 Web Admin & Back-office]]
