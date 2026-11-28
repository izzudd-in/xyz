---
fase: Fase 1
prioritas: pendukung
platform: [server, app-petani, web-admin]
status: perlu-jawab
estimasi_hari: 5
tahap_owner: tidak disebut
---
# U02 Fondasi Teknis & Rilis (usulan baru)

Pekerjaan yang tidak terlihat sebagai fitur, tapi wajib ada supaya aplikasi aman dan bisa dirilis.

| Pekerjaan | Catatan |
|---|---|
| Proyek Flutter (app & web), struktur kode, CI | |
| Supabase **staging** dan **produksi** | Staging untuk uji & UAT, produksi untuk petani sungguhan |
| Skema database + aturan akses (RLS) + tes otomatis "petani A tidak bisa membaca data petani B" | Sesuai dok. owner §8 |
| Penyimpanan foto privat | Bucket privat, tautan berumur pendek |
| Pencatatan error & pemantauan | Supaya bug di HP petani terlihat |
| Cadangan data (backup) | |
| Rilis Google Play (uji internal → uji tertutup → produksi) | Lihat celah soal akun Play Console |
| Rilis web admin + domain | |

## Celah yang belum dikonsep owner
- **Akun-akun atas nama siapa?** Supabase, Google Play Console, domain, payment gateway, penyedia OTP, dan penyedia AI sebaiknya atas nama PT MGI, bukan developer. Kalau dibuat atas nama developer, serah terima nanti jadi repot.
- **Google Play Console:** akun *pribadi* yang baru dibuat wajib menjalankan uji tertutup dengan minimal 12 penguji selama 14 hari sebelum bisa rilis produksi (cek ulang kebijakan terbaru). Akun *organisasi* tidak terkena aturan ini, tapi butuh nomor D-U-N-S yang pengurusannya bisa makan waktu. **Perlu diurus di minggu pertama.**
- **HP target:** versi Android minimal dan HP murah dengan RAM kecil. Perlu diuji di HP yang benar-benar dipakai petani Kemlagi.

## Pertanyaan
> [!question] Q-U02-1 · untuk: owner
> Apakah PT MGI sudah punya akun **Google Play Console organisasi**? Kalau belum, siapa yang mengurus?
> **Jawab:**

> [!question] Q-U02-2 · untuk: owner
> Perlu aplikasi **iPhone**? Rekomendasi: tidak di fase 1. Petani umumnya memakai Android, sedangkan iOS menambah biaya akun tahunan dan pengujian.
> **Jawab:**

> [!question] Q-U02-3 · untuk: owner
> HP apa yang umumnya dipakai petani dan kader di Kemlagi? Usulan: owner meminjamkan 2–3 HP Android murah untuk pengujian.
> **Jawab:**
