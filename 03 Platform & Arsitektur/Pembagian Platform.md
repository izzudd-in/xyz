# Pembagian Platform

Dokumen owner sudah memilih **Flutter + Supabase**. Petani dan petugas memakai aplikasi Android, sedangkan mitra, agronom, koperasi, dan pusat memakai web. Usulan di bawah menyesuaikannya untuk fase 1.

Gambar: [[Peta Platform.canvas|Peta Platform]] · Alur: [[Alur Utama Fase 1]]

## Usulan fase 1: 2 aplikasi + 1 server
| | App Android "PrimePhos Tani" | Web Admin | Server |
|---|---|---|---|
| Teknologi | Flutter atau React Native, Android dulu (Q-PL-2) | **Next.js** (Q-PL-1 ✅) | Supabase atau server sendiri (Q-PL-3): login OTP, PostgreSQL + PostGIS, penyimpanan foto, fungsi server |
| Pengguna | Petani; petugas/kader (mode petugas) | Admin operasional MGI, agronom, manajemen, (kios kalau Model B) | — |
| Modul | M01, M02, M03, M04, M06, M07, M14, M16, M22 | U01, M01, M04, M06, M16, M22, M25 | Semua |
| Bisa offline | Hanya mode petugas | Tidak | — |

### Kenapa petani dan petugas dalam satu aplikasi
- Satu kode, satu kali rilis, satu halaman di Play Store.
- Petugas juga mendaftarkan petani, jadi banyak layarnya sama.
- Mode ditentukan oleh peran akun. Sesuai dokumen owner, peran hanya diberikan admin.

### Kenapa admin di web, bukan di aplikasi
Pekerjaan admin berupa tabel, peta, unggah dokumen, dan laporan, yang nyaman di layar besar. Petani tidak pernah membuka web admin.

## Layanan pihak ketiga
| Layanan | Untuk | Status |
|---|---|---|
| WhatsApp Business API / SMS | OTP & notifikasi | Penyedia belum dipilih (Q-M01-4) |
| Payment gateway berizin | Bayar pesanan | Tergantung Q-M14-1 |
| Penyedia AI (LLM) | AI Tani | Tidak dipakai di fase 1 kalau Q-M04-6 disetujui |
| Peta & citra satelit | Petak & verifikasi | Q-M02-4 |
| Push notification (Firebase) | Status pesanan, jawaban rujukan | Gratis |

## Pertanyaan
> [!success] Q-PL-1 · untuk: Anda
> Web admin pakai **Flutter Web** (satu bahasa dengan aplikasi, sesuai dokumen owner) atau **React/Next.js** (lebih cepat untuk tabel, filter, dan dasbor)? Rekomendasi: ikuti kemampuan tim. Kalau tim kuat di Flutter, pakai Flutter Web supaya cukup satu bahasa.
> **Jawab:** sepertinya kalo untuk webnya itu pakai next saja, dan terkati flutter yang app ini keunggulannya apa dibandingkan dengan kotlin react native dll, kalo emang idealnya pakai flutter app gapapa, tapi untuk webnya kayaknya pakai next saja
> dan terkait server ini saya masih bingung, harusnya ngga pakai supabase tapi server sendiri, tapi idealnya itu apa kalo skalanya company seperti ini apakah vps kah atau ada yang lain, tapi untuk fase 1 yang kiranya mencukupi dulu ngga perlu yang terlalu mahal, tapi yang pasti opsi supasbase ini sepertinya kurang ideal
> **Hasil:** Web admin memakai **Next.js**. Pertanyaan lanjutan soal app dan server dipecah menjadi Q-PL-2 dan Q-PL-3. Dokumen owner §6 menyebut Flutter + Supabase "sudah disepakati", jadi perubahan apa pun perlu **dikabarkan ke owner** di rapat.

> [!question] Q-PL-2 · untuk: Anda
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
> **Jawab:**

> [!question] Q-PL-3 · untuk: Anda
> Apa alasan utama Supabase dirasa kurang ideal: **kendali/kepemilikan data**, **data harus di Indonesia**, atau **biaya dalam USD**? Alasannya menentukan pilihan:
> 
> | Pilihan | Kelebihan | Kekurangan |
> |---|---|---|
> | Supabase cloud, akun atas nama MGI | Login OTP, penyimpanan foto, dan aturan akses sudah jadi. Tidak perlu mengurus server | Biaya bulanan dalam USD (cek ulang). Data di luar negeri (region terdekat Singapura) |
> | VPS + PostgreSQL/PostGIS + backend sendiri | Kendali penuh, bisa di pusat data Indonesia, biaya tetap per bulan (cek ulang) | Login OTP, unggah foto, backup, dan keamanan server dikerjakan sendiri. Perkiraan tambahan ±5–8 hari kerja, dan developer menjadi penanggung jawab server |
> | Supabase *self-host* di VPS | Fitur Supabase di server sendiri | Paling berat dirawat untuk perusahaan tanpa tim IT |
> 
> Rekomendasi: kalau alasannya **kendali data**, cukup Supabase cloud atas nama MGI. Isinya PostgreSQL biasa, jadi bisa dipindah ke server sendiri kapan saja. Kalau alasannya **data harus di Indonesia atau biaya USD**, pilih VPS lokal + PostgreSQL/PostGIS + backend TypeScript, dengan konsekuensi estimasi U02 naik.
> **Jawab:**
