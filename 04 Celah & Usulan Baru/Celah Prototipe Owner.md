# Celah Prototipe Owner

Hal-hal yang belum disiapkan di prototipe dan dokumen owner. Celah yang khusus satu modul ditulis di bagian "Celah" catatan modulnya. Di sini hanya yang menyangkut banyak modul.

## 1. Penghambat: harus ada sebelum atau selama pengerjaan
| Celah | Dampak kalau tidak ada | Siapa | Paling lambat |
|---|---|---|---|
| Kadar P₂O₅ resmi PrimePhos | Kalkulator pupuk tidak bisa menghitung jumlah karung | Owner (lab) | Minggu 3 |
| Tabel acuan dosis per tanaman | Rekomendasi tidak bisa dibuat | Agronom owner | Minggu 3 |
| Materi pengetahuan untuk AI | AI tidak punya sumber, jadi tidak boleh menjawab | Agronom owner | Minggu 3 |
| Kebijakan Privasi & Syarat Layanan | Tidak bisa rilis di Play Store | Owner (legal) | Minggu 6 |
| Akun Google Play Console organisasi | Rilis bisa tertunda | Owner | Minggu 1 |
| Akun layanan atas nama PT MGI | Serah terima repot | Owner + Anda | Minggu 1 |
| Penyedia OTP (WhatsApp/SMS) | Petani tidak bisa masuk | Owner + Anda | Minggu 1 |
| Petugas/kader uji coba & HP-nya | Verifikasi tidak bisa diuji di lapangan | Owner | Minggu 5 |

## 2. Peran yang belum ada
- **Admin operasional MGI.** Lihat [[U01 Web Admin & Back-office]].
- **Manajer wilayah** (tujuan eskalasi petugas) disebut di prototipe, tapi tidak punya layar. Di fase 1 perannya diambil admin.

## 3. Hal operasional
- **Layanan pelanggan:** ke mana petani mengadu kalau pesanan bermasalah atau tidak bisa masuk? Usulan: tombol WhatsApp ke nomor CS MGI.
- **Pelatihan** petugas/kader dan petani uji coba. Siapa yang melatih?
- **Ukuran berhasil uji coba** belum ditulis (Q-M25-1).
- **Setelah 2 bulan:** siapa yang merawat aplikasi, memperbaiki bug, dan memperbarui server? Lihat [[Estimasi & Harga]] bagian garansi & perawatan.

## 4. Asumsi dokumen owner yang perlu diluruskan
- **Bagian 12 dokumen owner menulis "Penulis kode: Claude Code, pengawas: satu programmer paruh waktu."** Owner membayangkan kodenya ditulis AI dan cukup diawasi satu orang paruh waktu. Ini perlu dibahas terbuka karena memengaruhi harga yang dianggap wajar. Pekerjaan yang tetap butuh manusia: analisis, keputusan desain, pemeriksaan keamanan & RLS, uji di HP dan di lapangan, rilis, dan tanggung jawab kalau ada masalah.
- **Pembagian tahap owner (§11) berbeda dengan prioritas fase 1.** Toko input ada di Tahap 3, AI dan aplikasi petugas di Tahap 2, sedangkan Usaha tani (pembukuan) ada di Tahap 1 tapi di sini ditunda. Perlu disepakati ulang. Lihat kolom "Tahap di dok. owner" di [[00 Beranda]].
- **Waktu:** bulan 1 terpotong Natal & Tahun Baru. Rekomendasi pupuk dasar paling berguna menjelang tanam. Kalau rilis uji coba sekitar awal Februari, kesempatan memakai rekomendasi pupuk dasar berikutnya kemungkinan baru di musim tanam kedua (perlu dikonfirmasi owner kapan petani Kemlagi mulai tanam).

## Pertanyaan
> [!question] Q-CL-1 · untuk: owner
> Siapa **penanggung jawab dari pihak owner** yang menyiapkan item penghambat di tabel 1?
> **Jawab:**

> [!question] Q-CL-2 · untuk: owner
> Setelah rilis, siapa yang menjadi **CS untuk petani**?
> **Jawab:**

> [!question] Q-CL-3 · untuk: owner
> Kapan petani Kemlagi biasanya mulai **olah tanah dan tanam** di musim berikutnya? Ini menentukan kapan rekomendasi pupuk dasar benar-benar dipakai.
> **Jawab:**

> [!question] Q-CL-4 · untuk: Anda
> Asumsi "Claude Code penulis kode" mau dibahas **terbuka di rapat**, atau cukup lewat struktur harga? Rekomendasi: terbuka. Jelaskan bahwa AI mempercepat penulisan kode, tapi harga membayar analisis, keputusan, pengujian, dan tanggung jawab.
> **Jawab:**
