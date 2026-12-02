---
fase: Fase 1
prioritas: pendukung
platform: [server, app-petani, web-admin]
status: fix
estimasi_hari: 9
tahap_owner: tidak disebut
---
# U02 Fondasi Teknis & Rilis (usulan baru)

Pekerjaan yang tidak terlihat sebagai fitur, tapi wajib ada supaya aplikasi aman dan bisa dirilis.

| Pekerjaan | Catatan |
|---|---|
| Proyek app (React Native/Expo), web admin (Next.js), backend, kode bersama, CI | Q-PL-2 ✅ di [[Pembagian Platform]] |
| Server **staging** dan **produksi** di VPS | Satu VPS di Indonesia, staging dan produksi dipisah (Q-PL-3 ✅). Penyiapan server, HTTPS, firewall, deploy otomatis |
| Login NIK + PIN (tanpa OTP, Q-M01-6) | Dibangun di backend, PIN di-hash, batas percobaan. NIK dienkripsi, foto KTP privat |
| Skema database (PostgreSQL + PostGIS untuk poligon petak) + aturan akses + tes otomatis "petani A tidak bisa membaca data petani B" | Sesuai dok. owner §8 |
| Penyimpanan foto privat | Folder privat di VPS. Foto hanya bisa dibuka lewat tautan berumur pendek |
| Pencatatan error & pemantauan | Supaya bug di HP petani terlihat |
| Cadangan data (backup) | Harian otomatis ke penyimpanan di luar VPS, disimpan 30 hari, uji pulihkan sebelum rilis |
| Distribusi **APK** lewat petugas (Q-U02-1) | Tanpa Google Play di fase 1. File APK bertanda tangan, pembaruan diumumkan lewat petugas. Akun Play Console organisasi didaftarkan bertahap |
| Rilis web admin + domain | |

Estimasi naik dari ±5 menjadi ±10 hari karena server dikelola sendiri (Q-PL-3), lalu turun ke ±9 hari (2 Des): tanpa integrasi OTP dan tanpa rilis Google Play.

> [!important] 2 Des: semua akun atas nama **PT baru untuk layanan digital** (bukan PT MGI, nama menyusul, Q-U02-4).

## Celah yang belum dikonsep owner
- **Akun-akun atas nama siapa?** Server, Google Play Console, domain, dan payment gateway atas nama perusahaan (2 Des: PT baru, bukan PT MGI), bukan developer. Kalau dibuat atas nama developer, serah terima nanti jadi repot. → *Sementara: dibuat developer atas nama MGI (Q-U02-1).*
- **Google Play Console:** akun *pribadi* yang baru dibuat wajib menjalankan uji tertutup dengan minimal 12 penguji selama 14 hari sebelum bisa rilis produksi (cek ulang kebijakan terbaru). Akun *organisasi* tidak terkena aturan ini, tapi butuh nomor D-U-N-S yang pengurusannya bisa makan waktu. **Perlu diurus di minggu pertama.**
- **HP target:** versi Android minimal dan HP murah dengan RAM kecil. Perlu diuji di HP yang benar-benar dipakai petani Kemlagi.
- **MGI belum punya fondasi IT sama sekali** (Q-U02-1): belum ada email perusahaan, akun, atau domain. Developer yang membuat semuanya atas nama MGI, tapi dokumen dan email-nya harus dari MGI (Q-U02-4).

## Pertanyaan
> [!success] Q-U02-4 · konfirmasi: owner
> Siapa PIC di PT MGI yang menyiapkan **email perusahaan** dan **dokumen badan usaha** (akta, NIB, NPWP badan, rekening perusahaan, KTP direktur) untuk mendaftar Play Console organisasi (D-U-N-S), payment gateway, dan domain? Dibutuhkan di **minggu 0 (1–4 Des)**.
> Daftar dokumen pastinya cek ulang ke masing-masing penyedia.
> **Jawab PM:** ini langsung saya sendiri selaku developer, karena secara galangsung saya adalah pic IT dari pt mgi nya langsung, cuman nanti ya terkait dokumen legal dll akan saya minta ke ownernya langsung
> **Analisis:** PM sebagai PIC IT MGI yang mendaftarkan semua akun atas nama PT MGI. Dari owner tetap dibutuhkan: **dokumen badan usaha** (akta, NIB, NPWP badan, rekening perusahaan, KTP direktur) dan **persetujuan** bahwa PM mendaftar atas nama MGI. Email perusahaan bisa dibuat setelah domain dibeli atas nama MGI. Tenggat tetap minggu 0 (4 Des), jadi dokumen perlu diminta langsung di rapat.
> **Konfirmasi:** iya nanti akan dibentuk pt resmi untuk layanan digital ini, jadi bukan dari pt mgi dan namanya beda, dan dokumen itu nantinya akan dikirmkan juga sesuai kebutuhan 
> **Hasil:** Akun dibuat atas nama **PT baru untuk layanan digital** (bukan PT MGI, nama menyusul). Dokumen dikirim sesuai kebutuhan.

> [!success] Q-U02-1 · konfirmasi: owner
> Apakah PT MGI sudah punya akun **Google Play Console organisasi**? Kalau belum, siapa yang mengurus?
> **Jawab PM:** belum ada sama sekali terkait fundamental IT, jadi bisa dipastikan nanti akan dikerjakan dari developernya, buat akun dll untuk companya tapi bukan akun pribadi developer
> **Analisis:** Developer membuat semua akun **atas nama PT MGI**: Play Console organisasi, server, domain, payment gateway, OTP. Pekerjaan ini perlu masuk scope U02 dan penawaran. Dari MGI dibutuhkan email perusahaan dan dokumen badan usaha (Q-U02-4).
> **Konfirmasi:** masih belum, dan terkait google play, ini bukan fokus utama aplikasi ini berjalan, jadi ngga pake google play dulu gapapa, tapi tetap seiring berjalannya waktu sudah mulai registrasi untuk pembuatan akun google play biar nanti kalo mau di publish biar mudah, jadi fase 1 meskipun hanya aplikasi berupa .app gapapa
> **Hasil:** Fase 1 **tidak rilis di Google Play**. Aplikasi dibagikan sebagai file APK lewat petugas. Pendaftaran akun Google Play organisasi tetap mulai berjalan untuk publikasi nanti.

> [!success] Q-U02-2 · konfirmasi: owner
> Perlu aplikasi **iPhone**? Rekomendasi: tidak di fase 1. Petani umumnya memakai Android, sedangkan iOS menambah biaya akun tahunan dan pengujian.
> **Jawab PM:** tidak untuk fase saat ini, tapi tidak menutup kemungkinan untuk fase berikutnya akan digunakan juga, dan saya masih bingung, flutter itu kan gabisa digunakan untuk ios ya, jadi semisal nanti fase berikutny ada persiaan untuk develop ke ios itu gimana apakah tinggal nyalin dari flutter atau gimana, tapi ini untuk nanti sih bukan prioritas fase 1 juga
> **Analisis:** Fase 1 Android saja. Menjawab pertanyaan PM: **Flutter bisa untuk iPhone** dari kode yang sama, begitu juga React Native (Q-PL-2). Untuk merilis ke iPhone nanti cukup tiga hal: komputer Mac atau layanan build di cloud, akun Apple Developer yang berbayar tahunan (harga cek ulang), dan pengujian di iPhone. Aplikasinya tidak perlu disalin atau ditulis ulang. Yang perlu dihindari sejak fase 1 adalah fitur yang hanya ada di Android.
> **Konfirmasi:** android dulu saja
> **Hasil:** Android saja.

> [!success] Q-U02-3 · konfirmasi: owner
> HP apa yang umumnya dipakai petani dan kader di Kemlagi? Usulan: owner meminjamkan 2–3 HP Android murah untuk pengujian.
> **Jawab PM:** harusnya hp normal pada umumnya, jadi nanti dari segi aplikasinya dibuat jangan terlalu berat, buat yang ringan2 aja
> **Analisis:** Target: HP Android kelas bawah–menengah. Batasan rancangan: ukuran aplikasi kecil, gambar dikompres, peta tidak diunduh penuh, dan layar sederhana. Versi Android minimal ditentukan setelah melihat HP para petugas. Tetap usulkan owner meminjamkan 2–3 HP contoh untuk uji.
> **Konfirmasi:** iya benar, jangan terlalu berat untuk penggunaan aplikasinya
> **Hasil:** HP Android biasa. Aplikasi harus ringan.
