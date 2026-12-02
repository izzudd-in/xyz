# Rincian Fase 1 untuk Owner

Dokumen untuk owner · versi 2 Desember 2026 · disusun dari hasil rapat 1 Des 2026

> Fase 1 membangun layanan digital untuk **petani anggota** yang diorganisasi perusahaan, bukan aplikasi untuk pasar umum. Petugas di tiap daerah mengajak, mendaftarkan, dan memverifikasi petani. Data keanggotaan ini menjadi dasar layanan seperti koperasi petani di fase berikutnya. Nama aplikasi dan nama perusahaan layanan digital **menyusul**. "PrimePhos Tani" dipakai sebagai nama kerja.

## 1. Ringkasan

| Butir | Fase 1 |
|--------------|------------------------------------------------------|
| Pengguna | ±100 petani anggota, petugas daerah (jumlah menyusul), ±5 admin pusat |
| Wilayah | Kab. Mojokerto, bahasa Indonesia |
| Yang dibangun | Aplikasi Android (petani & petugas), web admin pusat, server |
| Fitur inti | Pendaftaran anggota dengan NIK & KTP, data lahan terverifikasi, rekomendasi pupuk dari rumus agronom, pemesanan PrimePhos |
| Waktu | Mulai 7 Des 2026, rilis uji coba 22 Feb 2027 |
| Harga jasa | **Rp 30–50 juta**, borongan. Biaya layanan pihak ketiga ditanggung owner |
| Garansi | Perbaikan bug gratis 1 bulan setelah rilis |

## 2. Alur keanggotaan

| # | Langkah | Oleh |
|----|--------------------------------------------------------|----------|
| 1 | Mengajak petani di daerahnya dan membantu pendaftaran | Petugas |
| 2 | Daftar dengan NIK dan foto KTP. Data diri mengikuti KTP. Membuat PIN untuk masuk aplikasi | Petani |
| 3 | Data masuk ke pusat, lalu otomatis diteruskan ke petugas di daerah sesuai alamat petani | Sistem |
| 4 | Menerima atau menolak akun. Data diri lengkap tidak ditampilkan ke petugas | Petugas |
| 5 | Setelah diterima, petani mendapat nomor dan kartu anggota digital, lalu mencatat lahan dan tanamannya | Petani |
| 6 | Memverifikasi lahan di lapangan dan merekam batasnya dengan GPS | Petugas |
| 7 | Menampilkan rekomendasi jumlah PrimePhos untuk lahan dan komoditas tersebut | Sistem |
| 8 | Memesan PrimePhos dengan jumlah bebas. Bayar lunas atau DP/cicil, tunai lewat petugas atau online | Petani |
| 9 | Memproses pesanan. Petugas mengoordinasi pengantaran, ongkos kirim ditanggung perusahaan | Admin, petugas |

Rekomendasi bersifat **saran pemakaian**, bukan patokan. Petani boleh memesan lebih atau kurang dari angka rekomendasi.

## 3. Fitur per layanan

### 3.1 Aplikasi Petani (Android)

| Fitur | Isi |
|--------------|------------------------------------------------------|
| Pendaftaran anggota | NIK, foto KTP, data diri sesuai KTP, persetujuan penggunaan data. Berstatus *menunggu verifikasi* sampai diterima petugas |
| Masuk | NIK + PIN, tanpa kode OTP. Lupa PIN diatur ulang lewat petugas atau admin |
| Kartu anggota | Nomor anggota, kartu anggota digital, profil |
| Lahan saya | Tambah petak, peta dengan citra satelit, luas, status verifikasi |
| Tanaman | Komoditas yang ditanam per petak (daftar dari agronom) dan riwayat musim |
| Rekomendasi pupuk | Jumlah PrimePhos (kg dan kemasan) untuk petak dan komoditas, dihitung dari rumus agronom. Daerah yang belum diuji coba diberi keterangan "mengacu data daerah uji coba X" |
| Pesan PrimePhos | Pilih kemasan (misalnya 20 kg atau 50 kg) dan jumlahnya, harga flat. Status pesanan dan notifikasi |
| Pembayaran | Lunas atau DP/cicil, tunai lewat petugas atau online (QRIS, virtual account, e-wallet). Riwayat bayar dan sisa tagihan |
| Lainnya | Hapus akun. Aplikasi dibuat ringan untuk HP Android biasa |

### 3.2 Aplikasi Petugas (mode petugas di aplikasi yang sama)

| Fitur | Isi |
|--------------|------------------------------------------------------|
| Verifikasi akun | Notifikasi pendaftar baru di daerah tugasnya, lalu terima atau tolak dengan data terbatas |
| Bantu daftar | Mendampingi petani yang belum terbiasa memakai aplikasi |
| Verifikasi lahan | Daftar periksa, foto petak, rekam batas petak dengan GPS, luas dihitung otomatis. Bisa dipakai tanpa sinyal |
| Klaim lahan | Memutuskan kalau satu petak diklaim dua petani. Kalau klaim dialihkan, lahan di akun lama menjadi nonaktif, akunnya tetap aktif |
| Pengantaran | Daftar pesanan di daerahnya, menandai pesanan sudah diantar |
| Uang tunai | Mencatat pembayaran tunai dari petani dan setoran ke pusat |

### 3.3 Web Admin Pusat

| Fitur | Isi |
|--------------|------------------------------------------------------|
| Dasbor pusat | Anggota terdaftar dan terverifikasi per daerah, lahan dan luas, rekomendasi, pesanan, kg terjual, omzet, sisa cicilan |
| Anggota & petugas | Data anggota, pemeriksaan foto KTP (setiap akses tercatat), atur petugas dan daerah tugasnya |
| Menu agronom | Mengisi komoditas tanpa batas, rumus dan takaran pupuk per komoditas dan daerah, serta hasil uji tanah. Kolom N dan K disiapkan |
| Produk & pesanan | PrimePhos per kemasan, harga, stok per gudang (Surabaya, Malang, Mojokerto), proses pesanan |
| Keuangan | Pembayaran online, tunai, DP/cicilan, dan setoran petugas |
| Pengguna & audit | ±5 admin dengan hak akses per peran, jejak audit akses data pribadi |

### 3.4 Server & Keamanan Data

| Fitur | Isi |
|--------------|------------------------------------------------------|
| Server | VPS di pusat data Indonesia: database, penyimpanan foto, server staging dan produksi |
| Keamanan data | NIK dienkripsi, foto KTP tersimpan privat, akses per peran, setiap akses data pribadi tercatat. Mengikuti UU Pelindungan Data Pribadi |
| Cadangan | Backup harian ke penyimpanan di luar server, pemantauan error |
| Integrasi | Payment gateway, notifikasi ke HP |
| Akun | Server, domain, payment gateway, dan akun lain atas nama perusahaan layanan digital (nama PT menyusul) |
| Distribusi aplikasi | File APK dibagikan lewat petugas. Akun Google Play mulai didaftarkan untuk publikasi nanti |

## 4. Fase berikutnya

Tidak termasuk fase 1.

| Layanan | Isi |
|--------------|------------------------------------------------------|
| Asisten AI | Chat tanya-jawab petani dan model rekomendasi AI yang dilatih dari data fase 1. Di fase 1 rekomendasi memakai rumus tetap dari agronom |
| Koperasi & layanan anggota | Koperasi petani dan layanan anggota lain, memakai data keanggotaan dari fase 1 |
| Portal gudang | Portal untuk titik distribusi di Surabaya, Malang, dan Mojokerto |
| Lainnya | Pembukuan tani, harga khusus kelompok, retur, CS WhatsApp, pemakaian data uji tanah, publikasi di Google Play, aplikasi iPhone, wilayah dan bahasa lain, serta modul lain di dokumen rancangan owner |

## 5. Jadwal

| Tanggal | Kegiatan |
|--------------|------------------------------------------------------|
| 7 Des 2026 | Mulai: kesepakatan, pengurusan akun dan dokumen, desain tampilan |
| Pertengahan Des | Prototipe tampilan aplikasi petani untuk diskusi publik (tampilan dan gambaran fitur, belum tersambung ke server) |
| 21 Des – 22 Jan | Pembangunan aplikasi, web admin, dan server |
| **25 Jan 2027** | **Demo prototipe ke owner** |
| 25 Jan – 19 Feb | Pengujian, uji lapangan bersama petugas dan petani, revisi |
| **22 Feb 2027** | **Rilis uji coba** |
| s.d. ±22 Mar 2027 | Masa garansi |

<div class="pb"></div>

## 6. Harga

**Harga jasa fase 1: Rp 30–50 juta**, borongan untuk fitur di bagian 3.

| Layanan | Kisaran |
|------------------------------------------------------|--------------------|
| Aplikasi Petani | Rp 9–15 juta |
| Aplikasi Petugas | Rp 5–8 juta |
| Web Admin Pusat (operasional, agronom, dasbor) | Rp 8–13 juta |
| Server, Database & Keamanan Data | Rp 8–14 juta |
| **Total** | **Rp 30–50 juta** |

Setiap layanan sudah termasuk analisis, desain tampilan, pengujian, uji lapangan, revisi, dan rilis. Sudah termasuk juga prototipe tampilan untuk diskusi publik, pengurusan akun, draf kebijakan privasi dan syarat layanan, serta garansi.

| Ketentuan | Isi |
|--------------|------------------------------------------------------|
| Termin | 30% saat kesepakatan · 40% saat demo prototipe (25 Jan) · 30% saat rilis uji coba (22 Feb) |
| Garansi | Perbaikan bug gratis 1 bulan setelah rilis |
| Perubahan scope | Fitur di luar bagian 3 dihitung terpisah |
| Setelah garansi | Bentuk kerja sama lanjutan dibahas setelah fase 1 selesai |
| Kepemilikan | Kode sumber dan seluruh akun menjadi milik perusahaan setelah pelunasan |

### Biaya layanan pihak ketiga (ditanggung owner)

Tidak termasuk harga jasa, dibayar owner langsung ke penyedia. Semua angka perkiraan dan **perlu dicek ulang**.

| Layanan | Perkiraan |
|------------------------------------------------------|--------------------|
| VPS di Indonesia | ±Rp 150–350 ribu/bulan |
| Penyimpanan backup di luar server | ±Rp 0–50 ribu/bulan |
| Domain | ±Rp 150–350 ribu/tahun |
| Payment gateway | Per transaksi (QRIS ±0,7%, virtual account ±Rp 4–5 ribu) |
| Google Play Console | US$25 sekali bayar, saat aplikasi akan dipublikasikan |
| Peta & citra satelit, notifikasi, pemantauan error | Rp 0 (paket gratis) |

Perkiraan biaya rutin **±Rp 0,2–0,5 juta per bulan**, di luar biaya per transaksi.

<div class="pb"></div>

## 7. Yang dibutuhkan dari owner

| Apa | Untuk | Paling lambat |
|------------------------------------------|------------------------|------------|
| Nama perusahaan layanan digital dan nama aplikasi | Akun, domain, tampilan | Secepatnya |
| Tanggal diskusi publik | Prototipe tampilan | Secepatnya |
| Data petugas: nama dan daerah tugas | Verifikasi akun & lahan | 18 Des 2026 |
| Data produk (kemasan, berat, harga) dan alamat gudang | Pemesanan | 18 Des 2026 |
| Dokumen perusahaan (akta, NIB, NPWP, rekening perusahaan) | Payment gateway, domain | 8 Jan 2027 |
| Rumus dan takaran pupuk awal dari agronom | Rekomendasi pupuk | 22 Jan 2027 |
| Persetujuan kebijakan privasi dan syarat layanan | Rilis uji coba | 5 Feb 2027 |

Kalau dokumen perusahaan belum siap, uji coba dimulai dengan bayar tunai dulu. Rumus pupuk bisa diperbarui agronom kapan saja lewat web admin, misalnya setelah hasil uji coba keluar.

## Rujukan di vault

Bagian ini tidak ikut dicetak ke PDF.

- PDF: [[PrimePhos Tani - Rincian Fase 1.pdf]]. Cetak ulang: `bash "06 Penawaran/sumber pdf/buat-pdf-rincian.sh"`.
- Dasar isi: jawaban konfirmasi owner 1 Des di catatan `02 Modul` dan [[00 Log Keputusan]]. Porsi harga per layanan: [[Estimasi & Harga]].
