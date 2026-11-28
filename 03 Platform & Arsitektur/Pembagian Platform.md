# Pembagian Platform

Dokumen owner sudah memilih **Flutter + Supabase**. Petani dan petugas memakai aplikasi Android, sedangkan mitra, agronom, koperasi, dan pusat memakai web. Usulan di bawah menyesuaikannya untuk fase 1.

Gambar: [[Peta Platform.canvas|Peta Platform]] · Alur: [[Alur Utama Fase 1]]

## Usulan fase 1: 2 aplikasi + 1 server
| | App Android "PrimePhos Tani" | Web Admin | Server |
|---|---|---|---|
| Teknologi | Flutter (Android) | Flutter Web atau Next.js (Q-PL-1) | Supabase: login OTP, database + RLS, penyimpanan foto, fungsi server |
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
| Penyedia AI (LLM) | AI Tani | Belum dipilih (Q-M04-4) |
| Peta & citra satelit | Petak & verifikasi | Q-M02-4 |
| Push notification (Firebase) | Status pesanan, jawaban rujukan | Gratis |

## Pertanyaan
> [!question] Q-PL-1 · untuk: Anda
> Web admin pakai **Flutter Web** (satu bahasa dengan aplikasi, sesuai dokumen owner) atau **React/Next.js** (lebih cepat untuk tabel, filter, dan dasbor)? Rekomendasi: ikuti kemampuan tim. Kalau tim kuat di Flutter, pakai Flutter Web supaya cukup satu bahasa.
> **Jawab:**
