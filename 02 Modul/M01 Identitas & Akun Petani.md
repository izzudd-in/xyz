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
| Daftar mandiri petani | App | Indonesia saja, wilayah Kab. Mojokerto. **1 nomor HP = 1 akun.** Isian baru: *Nomor HP milik: sendiri / anak / keluarga lain* (Q-M01-3) |
| Daftar dibantu kader | App (mode petugas) | Untuk petani yang kesulitan memakai HP. OTP tetap dikirim ke nomor yang didaftarkan |
| Profil & ubah profil | App | NIK dan KTP tidak diminta di fase 1 (Q-M01-2) |
| Nomor anggota & kartu anggota digital | App | Format `PPT-<kode wilayah>-<urut>` |
| Persetujuan data (berversi, bisa dicabut) | App | Prinsip owner no. 1 & UU PDP |
| Hapus akun | App | Wajib untuk aplikasi di Google Play yang punya fitur daftar akun |
| Permintaan unduh data | App → web admin | Fase 1: diproses manual oleh admin |
| Tombol bantuan WhatsApp CS | App | Membuka chat ke nomor WhatsApp CS atas nama MGI (Q-ID-1 ✅, Q-CL-2) |
| Kelola pengguna & peran | Web admin | Peran hanya diberikan admin |

## Ditunda
- Kamboja, bahasa Inggris, dan Khmer. Struktur data tetap disiapkan untuk banyak negara (kolom `country`), jadi nanti tidak perlu dibongkar.
- Pendaftaran mitra (koperasi, toko, pembeli) lewat aplikasi. Di fase 1, akun mitra dibuat oleh admin.
- Unduh data otomatis (fase 1 manual oleh admin).

## Celah yang belum dikonsep owner
- **HP dipakai bersama.** Prototipe mencegah anggota ganda lewat nomor HP. Di desa, satu HP sering dipakai satu keluarga (misalnya HP anak). Aturan "1 nomor = 1 anggota" bisa menolak petani sungguhan. → *Sementara: tetap 1 nomor = 1 akun (Q-M01-2).*
- **Petani tanpa HP** yang didaftarkan kader: bagaimana ia masuk ke aplikasi nanti, dan siapa yang menerima OTP? → *Sementara: memakai HP keluarga (Q-M01-3).*
- **Kebijakan Privasi & Syarat Layanan belum ada** (dokumen owner §13 no. 7). Tanpa keduanya aplikasi tidak bisa dirilis di Play Store. → *Sementara: disusun developer (Q-M01-5).*
- Formulir daftar di prototipe punya pilihan "Mitra". Kalau portal mitra tidak dibuat di fase 1, pilihan ini harus disembunyikan.

## Pertanyaan
> [!todo] Q-M01-1 · konfirmasi: owner
> Fase 1 cukup **Indonesia (Kab. Mojokerto) dan bahasa Indonesia** saja? Kamboja, Inggris, dan Khmer di fase berikutnya.
> Rekomendasi: ya. Setiap bahasa tambahan menambah kerja terjemahan dan pengujian.
> **Jawab PM:** iya untuk scope awal fase 1 hanya kab mojokerto aja
> **Analisis:** Sejalan dengan rekomendasi. Kolom negara tetap disiapkan supaya nanti tidak perlu dibongkar.
> **Konfirmasi:**

> [!todo] Q-M01-2 · konfirmasi: owner
> Bolehkah **satu nomor HP dipakai lebih dari satu petani** (misalnya satu keluarga)?
> **Jawab PM:** terkait ini rencananya akan menggunakan verifikasi nik dan ktp, jadi 1 akun itu 1 orang, dimana nantinya akan dipersonalize dengan data lahan dll, nah masalahnya disini yang masih dibingungkan itu dibagian nik atau ktpnya, soalnya takutnya perizinan datanya atau keamanan data dll itu masih belum tau, yang mudah dan fleksibel emang no telp cuman kan agak susah ngetrackingnya nanti, takutnya 1 petani nanti bisa banyak user, dan susahnya itu di personalizenya seperti lahan dll, nah tapi kalo emang untuk fase awal realistisnya pakai no telp ya gapapa, pokoknya nanti ada pertimbangan antara 2 ini
> **Analisis:** Usulan fase 1: **1 nomor HP = 1 akun, tanpa NIK/KTP.** Ini sejalan dengan Q-M02-2 (data rahasia ditunda) dan Q-M22-2 (tanpa wajib verifikasi). Akun ganda dicegah oleh petugas saat verifikasi (cek nama + desa + petak). NIK/KTP lebih tepat masuk fase berikutnya bersama fitur keuangan, setelah kebijakan privasi dan enkripsi kolom NIK siap (dok. owner §9). Konsekuensi: kalau dua petani berbagi satu HP keluarga, di fase 1 hanya satu yang bisa daftar.
> **Konfirmasi:**

> [!todo] Q-M01-3 · konfirmasi: owner
> Petani tanpa HP yang didaftarkan kader: cukup tercatat sebagai data (tidak bisa masuk aplikasi), atau perlu cara masuk lain?
> **Jawab PM:** sepertinya ngga deh, mengantisipasi penyalahgunaan akun dan datanya juga, jadi tetap di 1 kanal, jikalau emang petani ga punya hp kan nanti bisa pakai hp anaknya atau keluarganya, jadi mungkin nanti di pendaftarannya itu bisa dibuat juga statusnya (misal petani atau anaknya atau apa gitu, saran aja sih ini)
> **Analisis:** Usulan PM dipakai: setiap petani punya akun sendiri, boleh memakai HP keluarga, dan formulir daftar ditambah isian *Nomor HP milik: sendiri / anak / keluarga lain*. Tidak ada akun tanpa nomor HP.
> **Konfirmasi:**

> [!success] Q-M01-4 · untuk: Anda
> OTP lewat **WhatsApp atau SMS**? Biayanya per pesan dan ditanggung owner sebagai biaya operasional. Penyedianya belum dipilih (dok. owner §13 no. 8).
> **Jawab:** ini rancangan juga, yang pasti pakai no telp, ngga pakai email, dan untuk biayanya itu ditanggung dari owner, 
> **Hasil:** Nomor HP + OTP, tanpa email, biaya OTP ditanggung owner. Kanal: WhatsApp utama, SMS cadangan. Penyedia dipilih di minggu 0 (harga cek ulang).

> [!todo] Q-M01-5 · konfirmasi: owner
> Siapa yang menyiapkan teks **Kebijakan Privasi** dan **Syarat Layanan**, dan kapan siap? Keduanya dibutuhkan sebelum rilis.
> **Jawab PM:** biar nanti disiapkan dari kita aja (developer)
> **Analisis:** Developer menyusun draf, tapi **PT MGI tetap harus menyetujuinya**, karena MGI adalah pengendali data menurut UU PDP. Draf perlu disetujui paling lambat **5 Feb 2027**, sebelum uji tertutup Google Play (lihat [[Jadwal Fase 1]]).
> **Konfirmasi:**

## Terkait
[[M02 Manajemen Lahan]] · [[M22 Manajemen Jaringan (Petugas & Verifikasi)]] · [[U01 Web Admin & Back-office]]
