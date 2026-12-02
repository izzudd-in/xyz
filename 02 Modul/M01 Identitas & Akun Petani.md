---
fase: Fase 1
prioritas: inti
platform: [app-petani, app-petugas, web-admin]
status: perlu-jawab
estimasi_hari: 6
tahap_owner: "1"
---
# M01 Identitas & Akun Petani

Pintu masuk keanggotaan: daftar dengan NIK + KTP, verifikasi petugas, masuk, nomor & kartu anggota, dan persetujuan data.

> [!important] Berubah 2 Des (konfirmasi owner)
> Aplikasi untuk **petani anggota** yang diorganisasi perusahaan, bukan pasar umum. Petugas daerah (misalnya ketua poktan) mengajak dan mendampingi petani. Daftar dengan **NIK + foto KTP**, **tanpa OTP**, dan akun baru **wajib diterima petugas** daerahnya. Data keanggotaan nanti dipakai untuk koperasi dan layanan anggota lain.

## Yang sudah ada di prototipe owner
- Pilih negara (Indonesia/Kamboja) dan bahasa (id/en/km) sebelum masuk.
- **Masuk:** nomor HP → kode 6 angka lewat SMS/WhatsApp.
- **Daftar:** peran (petani / mitra), nama lengkap, nomor HP/WA, email (boleh kosong), alamat berjenjang Provinsi › Kabupaten › Kecamatan › Desa (pilihan Kab. Mojokerto), centang persetujuan data.
- Nomor anggota otomatis `PPT-<kode wilayah>-<urut>`. Status awal *Menunggu verifikasi kader*.
- **Daftar dibantu kader** dari aplikasi petugas. Nomor HP boleh kosong.
- Profil: nama, HP, alamat, kode wilayah, status verifikasi. Petani bisa mengubah profilnya sendiri. NIK tidak wajib.
- **Persetujuan data:** 5 tujuan, bisa dicabut kapan saja, "Kebijakan v1.0", tombol "Unduh semua data saya".

## Isi fase 1 (revisi 2 Des)
| Fitur | Platform | Catatan |
|---|---|---|
| Daftar anggota | App petani | NIK (16 angka, dicek format dan kode wilayahnya), foto KTP, data diri sesuai KTP, desa, persetujuan data. Indonesia saja, Kab. Mojokerto. 1 orang = 1 akun (NIK unik) |
| Daftar didampingi petugas | App (mode petugas) | Untuk pendaftaran awal. Petaninya sudah dikenal petugas |
| Diteruskan ke petugas daerah | Server | Pendaftar otomatis masuk antrean petugas sesuai desa/kecamatan alamatnya. Status *menunggu verifikasi* sampai diterima |
| Terima / tolak akun | App petugas | Petugas hanya melihat data terbatas (Q-M01-7). Detail di [[M22 Manajemen Jaringan (Petugas & Verifikasi)]] |
| Masuk | App | Tanpa OTP. Usulan: NIK + PIN (Q-M01-6) |
| Profil, nomor & kartu anggota digital | App | Format `PPT-<kode wilayah>-<urut>` (awalan menyesuaikan nama aplikasi nanti) |
| Persetujuan data (berversi, bisa dicabut) | App | Prinsip owner no. 1 & UU PDP. NIK dan foto KTP termasuk data pribadi |
| Hapus akun | App | |
| Permintaan unduh data | App → web admin | Diproses manual oleh admin |
| Kelola anggota, periksa foto KTP | Web admin | Setiap pembukaan foto KTP tercatat di audit |

## Ditunda
- Kamboja, bahasa Inggris, dan Khmer. Kolom `country` tetap disiapkan.
- Baca otomatis data KTP (OCR), kalau Q-M01-7 memilih (a).
- Pendaftaran mitra lewat aplikasi, unduh data otomatis.
- Tombol CS WhatsApp (dihapus 2 Des, CS lewat petugas).

## Celah
- **Keamanan NIK & foto KTP.** NIK dienkripsi di database, foto KTP di penyimpanan privat dengan tautan berumur pendek, akses per peran, setiap akses tercatat. Kebocoran data ini paling berisiko di fase 1.
- **NIK ganda / salah ketik.** NIK unik per akun. Kalau NIK sudah terdaftar, pendaftar diarahkan ke petugas.
- **Lupa PIN** tanpa OTP: diatur ulang petugas atau admin setelah memastikan orangnya (Q-M01-6).
- Kebijakan privasi & syarat layanan atas nama PT baru (nama menyusul), disetujui owner paling lambat 5 Feb.

## Pertanyaan
> [!success] Q-M01-1 · konfirmasi: owner
> Fase 1 cukup **Indonesia (Kab. Mojokerto) dan bahasa Indonesia** saja? Kamboja, Inggris, dan Khmer di fase berikutnya.
> Rekomendasi: ya. Setiap bahasa tambahan menambah kerja terjemahan dan pengujian.
> **Jawab PM:** iya untuk scope awal fase 1 hanya kab mojokerto aja
> **Analisis:** Sejalan dengan rekomendasi. Kolom negara tetap disiapkan supaya nanti tidak perlu dibongkar.
> **Konfirmasi:** iya untuk negara masuk ke tahap berikutnya
> **Hasil:** Fase 1 Kab. Mojokerto dan bahasa Indonesia. Negara dan bahasa lain di tahap berikutnya.

> [!success] Q-M01-2 · konfirmasi: owner
> Bolehkah **satu nomor HP dipakai lebih dari satu petani** (misalnya satu keluarga)?
> **Jawab PM:** terkait ini rencananya akan menggunakan verifikasi nik dan ktp, jadi 1 akun itu 1 orang, dimana nantinya akan dipersonalize dengan data lahan dll, nah masalahnya disini yang masih dibingungkan itu dibagian nik atau ktpnya, soalnya takutnya perizinan datanya atau keamanan data dll itu masih belum tau, yang mudah dan fleksibel emang no telp cuman kan agak susah ngetrackingnya nanti, takutnya 1 petani nanti bisa banyak user, dan susahnya itu di personalizenya seperti lahan dll, nah tapi kalo emang untuk fase awal realistisnya pakai no telp ya gapapa, pokoknya nanti ada pertimbangan antara 2 ini
> **Analisis:** Usulan fase 1: **1 nomor HP = 1 akun, tanpa NIK/KTP.** Ini sejalan dengan Q-M02-2 (data rahasia ditunda) dan Q-M22-2 (tanpa wajib verifikasi). Akun ganda dicegah oleh petugas saat verifikasi (cek nama + desa + petak). NIK/KTP lebih tepat masuk fase berikutnya bersama fitur keuangan, setelah kebijakan privasi dan enkripsi kolom NIK siap (dok. owner §9). Konsekuensi: kalau dua petani berbagi satu HP keluarga, di fase 1 hanya satu yang bisa daftar.
> **Konfirmasi:** terkait data diri petani ada perubahan, jadi sistemnya menggunakan NIK dan foto ktp (nanti foto ktp mencocokkan nomor nik dan juga langsung menyortir per daerahnya), jadi sistemnya di lapangan itu begiini, aplikasi ini tidak dikhususkan untuk market umum, tapi sudah ada pasarnya sendiri di beberapa wilayah, jadi ada petugas yang dimana seperti ketua poktannya di daerah tersebut, nanti petugas ini yang sifatnya mengajak dan mengajari petani untuk menggunakan aplikasi, dan di fase 1 implementasi awal rillnya itu sudah menggunakan nik dan no ktp karena basisnya aplikasi ini adalah untuk membership petani yang nantinya akan berguna untuk pendataan member seperti koperasi dll, jadi langsung pakai input nik dan juga foto ktp jadi nama dan data diri lainnya diambil dari ktp, nanti dibuat seaman mungkin terkait informasi data dirinya
> **Hasil:** **Berubah.** Aplikasi untuk **petani anggota** yang diorganisasi perusahaan, bukan pasar umum. Daftar dengan **NIK + foto KTP**, 1 orang = 1 akun, data diri mengikuti KTP. Data keanggotaan menjadi dasar koperasi dan layanan anggota di fase berikutnya. NIK dienkripsi, foto KTP privat.

> [!success] Q-M01-3 · konfirmasi: owner
> Petani tanpa HP yang didaftarkan kader: cukup tercatat sebagai data (tidak bisa masuk aplikasi), atau perlu cara masuk lain?
> **Jawab PM:** sepertinya ngga deh, mengantisipasi penyalahgunaan akun dan datanya juga, jadi tetap di 1 kanal, jikalau emang petani ga punya hp kan nanti bisa pakai hp anaknya atau keluarganya, jadi mungkin nanti di pendaftarannya itu bisa dibuat juga statusnya (misal petani atau anaknya atau apa gitu, saran aja sih ini)
> **Analisis:** Usulan PM dipakai: setiap petani punya akun sendiri, boleh memakai HP keluarga, dan formulir daftar ditambah isian *Nomor HP milik: sendiri / anak / keluarga lain*. Tidak ada akun tanpa nomor HP.
> **Konfirmasi:** iya benar jadi untuk 1 petani pasti punya hp sendiri dan juga persyaratan pendaftaran dll nanti akan tetap dibantu oleh petugas untuk implementasi awal, dan petaninya itupun sebenarnya yang sudah ke reach out oleh petugasnya jadi harusnya udah kenal bukan orang yang random (untuk fase 1)
> **Hasil:** Setiap petani punya HP sendiri. Pendaftaran awal didampingi petugas, dan petaninya sudah dikenal petugas. Isian *HP milik siapa* tidak dipakai.

> [!success] Q-M01-4 · untuk: Anda
> OTP lewat **WhatsApp atau SMS**? Biayanya per pesan dan ditanggung owner sebagai biaya operasional. Penyedianya belum dipilih (dok. owner §13 no. 8).
> **Jawab:** ini rancangan juga, yang pasti pakai no telp, ngga pakai email, dan untuk biayanya itu ditanggung dari owner, 
> **Hasil:** Nomor HP + OTP, tanpa email, biaya OTP ditanggung owner. Kanal: WhatsApp utama, SMS cadangan. Penyedia dipilih di minggu 0 (harga cek ulang).
> terkait no telpn seperti ngga dulu jadi tidak perlu kode otp cuman nanti sistemnya verifikasi dari petugasnya, jadi misal petani mendaftar itu tetap ngga bisa langsung keterima, ketika petani sudah mengisi data diri nanti akan terkirim ke pusat dan dari alamat yang ada di data petani itu nantinya akan terkirim otomatis untuk verif ke petugas di daerah terkait, misal ada petani kemlagi yang sudah daftar maka data akan dikirm ke pusat dan petugas di daerah kemlagi itu nanti akan dapat notif verif akun petani ini mau ditolak apa diterima (data diri detail tidak ditampilkan untuk keamanan data)
> **Hasil 2 Des:** *(2 Des)* **Tanpa OTP.** Akun baru menunggu verifikasi petugas di daerah sesuai alamat petani: terima atau tolak, data diri detail disembunyikan. Cara masuk: Q-M01-6. Biaya OTP hilang dari biaya pihak ketiga.

> [!success] Q-M01-5 · konfirmasi: owner
> Siapa yang menyiapkan teks **Kebijakan Privasi** dan **Syarat Layanan**, dan kapan siap? Keduanya dibutuhkan sebelum rilis.
> **Jawab PM:** biar nanti disiapkan dari kita aja (developer)
> **Analisis:** Developer menyusun draf, tapi **PT MGI tetap harus menyetujuinya**, karena MGI adalah pengendali data menurut UU PDP. Draf perlu disetujui paling lambat **5 Feb 2027**, sebelum uji tertutup Google Play (lihat [[Jadwal Fase 1]]).
> **Konfirmasi:** iya benar, dan terkait nama pt dan juga nama aplikasi, nanti akan dibuatkan nama lagi, jadi bukan ikut pt mgi karena itu perusahaan yang berbeda, jadi tunggu informasi selanjutnya saya terkait nama
> **Hasil:** Draf kebijakan privasi & syarat layanan disusun developer, disetujui owner paling lambat 5 Feb. Pemiliknya **PT baru untuk layanan digital**, bukan PT MGI. Nama PT dan nama aplikasi menyusul.

> [!question] Q-M01-6 · untuk: Anda
> Tanpa OTP, petani masuk dengan apa? Usulan: **NIK + PIN 6 angka** yang dibuat saat daftar. Lupa PIN diatur ulang lewat petugas atau admin. Alternatif: nomor HP + PIN.
> Rekomendasi: NIK + PIN, karena NIK sudah menjadi kunci keanggotaan. PIN dibatasi percobaannya.
> **Jawab:**

> [!question] Q-M01-7 · untuk: Anda
> "Data diri diambil dari KTP": (a) diketik petani/petugas sesuai KTP, atau (b) dibaca otomatis dari foto KTP (OCR di HP, gratis, ±1–2 hari tambahan)? Lalu siapa yang mencocokkan foto KTP dengan NIK?
> Rekomendasi: (a) di fase 1, dengan cek format NIK (16 angka) dan kode wilayah di NIK. Foto KTP hanya dibuka **admin pusat** (tercatat di audit). Petugas cukup melihat nama, desa, dan NIK yang disamarkan, lalu menerima/menolak karena petaninya sudah ia kenal.
> **Jawab:**

## Terkait
[[M02 Manajemen Lahan]] · [[M22 Manajemen Jaringan (Petugas & Verifikasi)]] · [[U01 Web Admin & Back-office]]
