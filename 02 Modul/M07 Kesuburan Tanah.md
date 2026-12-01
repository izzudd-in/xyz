---
fase: Fase 1 (sebagian)
prioritas: pendukung
platform: [app-petani, app-petugas, web-admin]
status: perlu-jawab
estimasi_hari: 2
tahap_owner: tidak disebut
---
# M07 Kesuburan Tanah (Uji Tanah)

Menyediakan data kondisi tanah sebagai masukan rekomendasi pupuk. Arah sementara (Q-M07-1): **petani tidak dibebani uji tanah**. Datanya berasal dari data per wilayah.

## Yang sudah ada di prototipe owner
- Tabel hasil uji: parameter, nilai, satuan, metode, status (contoh: agak masam, rendah, sedang).
- Info sampel: tanggal, kedalaman 0–20 cm, nama lab.
- "Metode dan satuan selalu dicatat agar tidak dibandingkan dengan metode lain tanpa sadar."
- Tombol "Minta uji tanah baru".

## Usulan isi fase 1 (revisi 30 Nov)
| Fitur | Platform | Catatan |
|---|---|---|
| **Data hara per desa/kecamatan** | Web admin | Status P (dan pH kalau ada) per wilayah, dari peta status hara Kementan atau sampel petugas (Q-M07-3). Menjadi default untuk semua petak di wilayah itu |
| Isi hasil uji per petak (opsional) | App petugas / web admin | Hanya kalau petak benar-benar diuji. Metode dan satuan wajib diisi |
| Lihat kondisi tanah | App petani | Tampil sebagai *perkiraan dari data wilayah* atau *hasil uji petak* |

## Ditunda
- Foto lembar hasil lab oleh petani.
- "Minta uji tanah baru", karena butuh lab mitra (lihat [[M24 Jasa Pertanian]]).

## Celah yang belum dikonsep owner
- **Data hara wilayah Mojokerto belum ada di tangan.** Perlu dicari: peta status hara P (dan K) lahan sawah Kab. Mojokerto dari Kementan (ketersediaan dan skalanya cek ulang). Kalau tidak ada, petugas mengambil sampel per desa.
- **Data wilayah kurang presisi** dibanding uji per petak. Karena itu label *perkiraan* wajib (Q-M06-5).

## Pertanyaan
> [!question] Q-M07-3 · untuk: owner
> Bersediakah petugas MGI mengambil **sampel tanah per desa** di desa uji coba (bukan per petani), dan nanti mencatat **hasil panen** petani yang memakai PrimePhos? Ini bahan utama untuk melatih AI milik MGI di fase berikutnya ([[M04 Asisten AI]]).
> Rekomendasi: ya, mulai dari desa uji coba di Kemlagi.
> **Jawab:**

> [!todo] Q-M07-1 · konfirmasi: owner
> Siapa yang boleh mengisi hasil uji tanah? Rekomendasi: petugas atau admin saja supaya angkanya terjaga. Petani cukup mengunggah foto.
> **Jawab PM:** nah ini saya agak bingung, karena nantinya kalo dikonsep seperti ini akan kompleks ketika di lapangannya dan takutnya secara ux itu petani malah makin malas menggunakan aplikasi, mungkin nanti data trainnnya itu salah satunya juga langsung mendata kualitas tanah di daerah itu juga, jadi petani tidak perlu bingung tes kesuburan tanah dll, 
> **Analisis:** Setuju dengan arah PM. Sumber data tanah diganti menjadi **data per wilayah** (lihat tabel *Usulan isi*), dan petani tidak mengisi apa pun soal tanah. Uji per petak tetap tersedia sebagai pilihan untuk petugas. Akurasinya lebih rendah, jadi hasilnya berlabel *perkiraan*.
> **Konfirmasi:**

> [!todo] Q-M07-2 · konfirmasi: owner
> Ada lab atau alat uji cepat (PUTS) yang dipakai MGI di uji coba Kemlagi?
> **Jawab PM:** saya kurang tau mengenai yang seperti ini, nanti akan saya konfirmasi dulu
> **Analisis:** Masih terbuka. Kalau MGI punya PUTS, petugas bisa memakainya untuk sampel per desa (Q-M07-3).
> **Konfirmasi:**

## Terkait
[[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] · [[M02 Manajemen Lahan]]
