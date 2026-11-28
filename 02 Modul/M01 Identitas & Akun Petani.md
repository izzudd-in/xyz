---
fase: Fase 1
prioritas: inti
platform: [app-petani, app-petugas, web-admin]
status: perlu-jawab
estimasi_hari: 5
tahap_owner: "1"
---
# M01 Identitas & Akun Petani

Pintu masuk ke semua fitur: daftar, masuk dengan OTP, profil, nomor anggota, dan persetujuan data.

## Yang sudah ada di prototipe owner
- Pilih negara (Indonesia/Kamboja) dan bahasa (id/en/km) sebelum masuk.
- **Masuk:** nomor HP → kode 6 angka lewat SMS/WhatsApp.
- **Daftar:** peran (petani / mitra), nama lengkap, nomor HP/WA, email (boleh kosong), alamat berjenjang Provinsi › Kabupaten › Kecamatan › Desa (pilihan Kab. Mojokerto), centang persetujuan data.
- Nomor anggota otomatis `PPT-<kode wilayah>-<urut>`. Status awal *Menunggu verifikasi kader*.
- **Daftar dibantu kader** dari aplikasi petugas. Nomor HP boleh kosong.
- Profil: nama, HP, alamat, kode wilayah, status verifikasi. Petani bisa mengubah profilnya sendiri. NIK tidak wajib.
- **Persetujuan data:** 5 tujuan, bisa dicabut kapan saja, "Kebijakan v1.0", tombol "Unduh semua data saya".

## Usulan isi fase 1
| Fitur | Platform | Catatan |
|---|---|---|
| Masuk dengan OTP | App | WhatsApp utama, SMS cadangan (Q-M01-4) |
| Daftar mandiri petani | App | Indonesia saja, wilayah Kab. Mojokerto |
| Daftar dibantu kader | App (mode petugas) | Untuk petani yang kesulitan memakai HP |
| Profil & ubah profil | App | NIK tidak diminta |
| Nomor anggota & kartu anggota digital | App | Format `PPT-<kode wilayah>-<urut>` |
| Persetujuan data (berversi, bisa dicabut) | App | Prinsip owner no. 1 & UU PDP |
| Hapus akun | App | Wajib untuk aplikasi di Google Play yang punya fitur daftar akun |
| Permintaan unduh data | App → web admin | Fase 1: diproses manual oleh admin |
| Kelola pengguna & peran | Web admin | Peran hanya diberikan admin |

## Ditunda
- Kamboja, bahasa Inggris, dan Khmer. Struktur data tetap disiapkan untuk banyak negara (kolom `country`), jadi nanti tidak perlu dibongkar.
- Pendaftaran mitra (koperasi, toko, pembeli) lewat aplikasi. Di fase 1, akun mitra dibuat oleh admin.
- Unduh data otomatis (fase 1 manual oleh admin).

## Celah yang belum dikonsep owner
- **HP dipakai bersama.** Prototipe mencegah anggota ganda lewat nomor HP. Di desa, satu HP sering dipakai satu keluarga (misalnya HP anak). Aturan "1 nomor = 1 anggota" bisa menolak petani sungguhan.
- **Petani tanpa HP** yang didaftarkan kader: bagaimana ia masuk ke aplikasi nanti, dan siapa yang menerima OTP?
- **Kebijakan Privasi & Syarat Layanan belum ada** (dokumen owner §13 no. 7). Tanpa keduanya aplikasi tidak bisa dirilis di Play Store.
- Formulir daftar di prototipe punya pilihan "Mitra". Kalau portal mitra tidak dibuat di fase 1, pilihan ini harus disembunyikan.

## Pertanyaan
> [!question] Q-M01-1 · untuk: owner
> Fase 1 cukup **Indonesia (Kab. Mojokerto) dan bahasa Indonesia** saja? Kamboja, Inggris, dan Khmer di fase berikutnya.
> Rekomendasi: ya. Setiap bahasa tambahan menambah kerja terjemahan dan pengujian.
> **Jawab:** iya untuk scope awal fase 1 hanya kab mojokerto aja

> [!question] Q-M01-2 · untuk: owner
> Bolehkah **satu nomor HP dipakai lebih dari satu petani** (misalnya satu keluarga)?
> **Jawab:** terkait ini rencananya akan menggunakan verifikasi nik dan ktp, jadi 1 akun itu 1 orang, dimana nantinya akan dipersonalize dengan data lahan dll, nah masalahnya disini yang masih dibingungkan itu dibagian nik atau ktpnya, soalnya takutnya perizinan datanya atau keamanan data dll itu masih belum tau, yang mudah dan fleksibel emang no telp cuman kan agak susah ngetrackingnya nanti, takutnya 1 petani nanti bisa banyak user, dan susahnya itu di personalizenya seperti lahan dll, nah tapi kalo emang untuk fase awal realistisnya pakai no telp ya gapapa, pokoknya nanti ada pertimbangan antara 2 ini

> [!question] Q-M01-3 · untuk: owner
> Petani tanpa HP yang didaftarkan kader: cukup tercatat sebagai data (tidak bisa masuk aplikasi), atau perlu cara masuk lain?
> **Jawab:** sepertinya ngga deh, mengantisipasi penyalahgunaan akun dan datanya juga, jadi tetap di 1 kanal, jikalau emang petani ga punya hp kan nanti bisa pakai hp anaknya atau keluarganya, jadi mungkin nanti di pendaftarannya itu bisa dibuat juga statusnya (misal petani atau anaknya atau apa gitu, saran aja sih ini)

> [!question] Q-M01-4 · untuk: Anda
> OTP lewat **WhatsApp atau SMS**? Biayanya per pesan dan ditanggung owner sebagai biaya operasional. Penyedianya belum dipilih (dok. owner §13 no. 8).
> **Jawab:** ini rancangan juga, yang pasti pakai no telp, ngga pakai email, dan untuk biayanya itu ditanggung dari owner, 

> [!question] Q-M01-5 · untuk: owner
> Siapa yang menyiapkan teks **Kebijakan Privasi** dan **Syarat Layanan**, dan kapan siap? Keduanya dibutuhkan sebelum rilis.
> **Jawab:** biar nanti disiapkan dari kita aja (developer)

## Terkait
[[M02 Manajemen Lahan]] · [[M22 Manajemen Jaringan (Petugas & Verifikasi)]] · [[U01 Web Admin & Back-office]]
