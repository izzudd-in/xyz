# Pembagian Platform

Dokumen owner §6 memilih **Flutter + Supabase**. Untuk fase 1 tim mengusulkan **React Native + Next.js + server VPS di Indonesia** (Q-PL-1, Q-PL-2, Q-PL-3 ✅), menunggu persetujuan owner (Q-PL-4). Petani dan petugas memakai aplikasi Android, sedangkan tim MGI memakai web admin.

Gambar: [[Peta Platform.canvas|Peta Platform]] · Alur: [[Alur Utama Fase 1]]

## Usulan fase 1: 2 aplikasi + 1 server
| | App Android "PrimePhos Tani" | Web Admin | Server |
|---|---|---|---|
| Teknologi | **React Native (Expo)**, Android dulu (Q-PL-2 ✅) | **Next.js** (Q-PL-1 ✅) | **VPS** di pusat data Indonesia (Q-PL-3 ✅): backend TypeScript, PostgreSQL + PostGIS, login OTP, foto privat |
| Pengguna | Petani; petugas/kader (mode petugas) | Admin operasional MGI, agronom, manajemen, (kios kalau Model B) | — |
| Modul | M01, M02, M03, M04, M06, M07, M14, M16, M22 | U01, M01, M04, M06, M16, M22, M25 | Semua |
| Bisa offline | Hanya mode petugas | Tidak | — |

### Kenapa petani dan petugas dalam satu aplikasi
- Satu kode, satu kali rilis, satu halaman di Play Store.
- Petugas juga mendaftarkan petani, jadi banyak layarnya sama.
- Mode ditentukan oleh peran akun. Sesuai dokumen owner, peran hanya diberikan admin.

### Kenapa admin di web, bukan di aplikasi
Pekerjaan admin berupa tabel, peta, unggah dokumen, dan laporan, yang nyaman di layar besar. Petani tidak pernah membuka web admin.

## Server fase 1: satu VPS (Q-PL-3)
Database berada **di dalam VPS yang sama** dengan backend dan web admin. Untuk ±100 petani dan <10 staf (Q-BY-2), satu VPS 2 vCPU / 4 GB sudah lebih dari cukup.

| Bagian | Isi |
|---|---|
| Di dalam VPS | Backend API (TypeScript) · web admin Next.js · PostgreSQL + PostGIS · folder foto privat · staging dan produksi dipisah, masing-masing dengan database sendiri |
| Di luar VPS | Backup harian otomatis (database + foto) ke penyimpanan terpisah, disimpan 30 hari. Uji pulihkan sekali sebelum rilis |
| Keamanan | Database tidak dibuka ke internet · hanya HTTPS · login server dengan kunci SSH · firewall · pembaruan keamanan otomatis |
| Aturan akses | App tidak pernah langsung ke database, semuanya lewat backend. Aturan "petani A tidak bisa membaca data petani B" dicek di backend dan diuji otomatis. Ini pengganti RLS Supabase di dok. owner §8 |
| Pemantauan | Cek server hidup + pencatatan error |
| Atas nama | PT MGI (Q-U02-1). Developer memegang akses teknis |

**Aman untuk fase 1?** Ya, asalkan backup di luar VPS berjalan. Risiko utamanya satu titik gagal: kalau VPS mati, aplikasi berhenti sampai server dipulihkan dari backup. Untuk uji coba itu dapat diterima. Database dipindah ke layanan database terkelola kalau pengguna sudah ribuan atau aplikasi tidak boleh berhenti.

## Layanan pihak ketiga
| Layanan | Untuk | Status |
|---|---|---|
| ~~WhatsApp Business API / SMS~~ | ~~OTP~~ | Tidak dipakai: fase 1 tanpa OTP (Q-M01-4, 2 Des) |
| VPS di pusat data Indonesia | Server, database, foto | Penyedia dipilih di masa persiapan (harga cek ulang) |
| Penyimpanan backup | Salinan harian di luar VPS | Harga cek ulang |
| Payment gateway berizin | Bayar pesanan | Tergantung Q-M14-1 |
| Penyedia AI (LLM) | Chat AI | **Tidak dipakai di fase 1** (Q-M04-4 ✅) |
| Peta & citra satelit | Petak & verifikasi | Q-M02-4 |
| Push notification (Firebase) | Status pesanan | Gratis |

## Pertanyaan
> [!success] Q-PL-1 · untuk: Anda
> Web admin pakai **Flutter Web** (satu bahasa dengan aplikasi, sesuai dokumen owner) atau **React/Next.js** (lebih cepat untuk tabel, filter, dan dasbor)? Rekomendasi: ikuti kemampuan tim. Kalau tim kuat di Flutter, pakai Flutter Web supaya cukup satu bahasa.
> **Jawab:** sepertinya kalo untuk webnya itu pakai next saja, dan terkati flutter yang app ini keunggulannya apa dibandingkan dengan kotlin react native dll, kalo emang idealnya pakai flutter app gapapa, tapi untuk webnya kayaknya pakai next saja
> dan terkait server ini saya masih bingung, harusnya ngga pakai supabase tapi server sendiri, tapi idealnya itu apa kalo skalanya company seperti ini apakah vps kah atau ada yang lain, tapi untuk fase 1 yang kiranya mencukupi dulu ngga perlu yang terlalu mahal, tapi yang pasti opsi supasbase ini sepertinya kurang ideal
> **Hasil:** Web admin memakai **Next.js**. Pertanyaan lanjutan soal app dan server dipecah menjadi Q-PL-2 dan Q-PL-3. Dokumen owner §6 menyebut Flutter + Supabase "sudah disepakati", jadi perubahan apa pun perlu **dikabarkan ke owner** di rapat.

> [!success] Q-PL-2 · untuk: Anda
> App Android pakai **Flutter** atau **React Native**? Perbandingan:
> 
> | | Flutter | React Native (Expo) | Kotlin |
> |---|---|---|---|
> | Bahasa | Dart | TypeScript, sama dengan Next.js | Kotlin |
> | iPhone nanti | Bisa, kode sama | Bisa, kode sama | Tidak, Android saja |
> | Mode offline petugas | Ada library matang | Ada library matang | Ada |
> | Berbagi kode dengan web/server | Tidak | Tipe data & validasi bisa dipakai bersama | Tidak |
> 
> Kotlin dicoret karena tidak bisa ke iPhone (Q-U02-2). Keduanya layak untuk HP murah asalkan layarnya sederhana. Rekomendasi: **React Native** kalau Anda nyaman dengan React/TypeScript, karena app, web, dan server cukup satu bahasa. **Flutter** kalau Anda lebih kuat di Dart.
> **Jawab:** gini saja dari 2 opsi (flutter dan react native) itu paling ideal yang mana dan gunakan opsi tersebut, soalnya setau saya kalo flutter itu digunakan di banyak company pada umumnya dan kalo fleksibel kayaknya react lebih fleksibel, dan terkait ngoding itu sebenarnya nantinya akan menggunakan claude code juga sih, dan sebenarnya saya juga kalo flutter juga ada basicnya pada mata kuliah saya dulu, jadi saya fleksibel mau pake apa
> **Hasil:** **React Native (Expo)**. Alasannya: web admin sudah Next.js (React), jadi app, web, dan backend cukup satu bahasa (TypeScript). Tipe data dan aturan validasi ditulis sekali dan dipakai bersama, cocok untuk tim 2 orang. Expo juga bisa membuat versi iPhone nanti dari kode yang sama, dengan build di cloud tanpa perlu Mac. Flutter juga layak, tapi menambah bahasa kedua (Dart) di tim.

> [!success] Q-PL-3 · untuk: Anda
> Apa alasan utama Supabase dirasa kurang ideal: **kendali/kepemilikan data**, **data harus di Indonesia**, atau **biaya dalam USD**? Alasannya menentukan pilihan:
> 
> | Pilihan | Kelebihan | Kekurangan |
> |---|---|---|
> | Supabase cloud, akun atas nama MGI | Login OTP, penyimpanan foto, dan aturan akses sudah jadi. Tidak perlu mengurus server | Biaya bulanan dalam USD (cek ulang). Data di luar negeri (region terdekat Singapura) |
> | VPS + PostgreSQL/PostGIS + backend sendiri | Kendali penuh, bisa di pusat data Indonesia, biaya tetap per bulan (cek ulang) | Login OTP, unggah foto, backup, dan keamanan server dikerjakan sendiri. Perkiraan tambahan ±5–8 hari kerja, dan developer menjadi penanggung jawab server |
> | Supabase *self-host* di VPS | Fitur Supabase di server sendiri | Paling berat dirawat untuk perusahaan tanpa tim IT |
> 
> Rekomendasi: kalau alasannya **kendali data**, cukup Supabase cloud atas nama MGI. Isinya PostgreSQL biasa, jadi bisa dipindah ke server sendiri kapan saja. Kalau alasannya **data harus di Indonesia atau biaya USD**, pilih VPS lokal + PostgreSQL/PostGIS + backend TypeScript, dengan konsekuensi estimasi U02 naik.
> **Jawab:** oke saya agak bingung terkait server, sepertinya pakai vps saja, dan vps ini apakah dengan databasenya juga di dalamnya atau bagaimana, menurut anda dalam fase 1 ini misal pakai vps saja apakah masih aman
> **Hasil:** **VPS di pusat data Indonesia.** Database PostgreSQL + PostGIS berada di VPS yang sama, backend TypeScript. Aman untuk skala fase 1 asalkan ada backup harian di luar VPS (lihat *Server fase 1*). Konsekuensinya: login OTP, unggah foto, backup, dan keamanan server dikerjakan sendiri, jadi estimasi [[U02 Fondasi Teknis & Rilis|U02]] naik ±5 hari. Biaya VPS dibayar owner (harga cek ulang).

> [!success] Q-PL-4 · untuk: owner
> Dokumen owner §6 menyebut **Flutter + Supabase** "sudah disepakati". Tim mengusulkan **React Native + Next.js + VPS di Indonesia**. Setuju?
> Alasan: satu bahasa untuk app, web, dan server sehingga tim kecil bekerja lebih cepat; data tersimpan di Indonesia; biaya server tetap per bulan dalam rupiah; semua akun atas nama PT MGI. Aplikasi tetap bisa dibuat untuk iPhone nanti dari kode yang sama.
> **Jawab:** iya tidak menggunakan supabase tapi pakai vps saja, dan bahasanya sesuaikan dengan developer
> **Hasil:** Disetujui: tanpa Supabase, server VPS. Teknologi mengikuti developer: React Native, Next.js, TypeScript.
