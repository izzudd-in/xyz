# PrimePhos Tani — Ringkasan Rancangan Fase 1

%% 2 Des 2026: dokumen ini bahan rapat 1 Des dan sudah lewat. Rancangan terbaru untuk owner ada di [[Rincian Fase 1 untuk Owner]]. Catatan ini tidak diperbarui lagi. %%

Bahan rapat dengan owner (PT Madura Guano Industri) · versi 1 Desember 2026 · draf usulan tim pengembang

> Semua isi dokumen ini adalah **usulan**. Jawaban di dalamnya ditulis tim pengembang dan baru berlaku setelah owner setuju. Prototipe HTML owner dipakai sebagai acuan konsep dan alur, bukan acuan produksi: aplikasi, web admin, dan server dibangun baru. Hal yang perlu owner putuskan ada di **bagian 9–11**.

## 1. Ringkasan

Fase 1 menyiapkan uji coba PrimePhos Tani di **Kec. Kemlagi, Kab. Mojokerto**. Petani bisa mendaftar, mencatat lahannya, diverifikasi petugas, mendapat **rekomendasi jumlah PrimePhos** sesuai lahan dan tanamannya, lalu langsung memesan PrimePhos dari aplikasi.

| Butir | Rencana |
|--------|------------------------------------------|
| Lama pengerjaan | Persiapan 1–19 Des 2026, lalu 2 bulan pengerjaan penuh (21 Des 2026 – 19 Feb 2027) |
| Demo prototipe | Senin, 25 Januari 2027 |
| Rilis uji coba | Senin, 22 Februari 2027 |
| Wilayah & bahasa | Kab. Mojokerto, bahasa Indonesia |
| Pengguna uji coba | ±100 petani (termasuk ketua poktan), ±10 petugas lapangan, kurang dari 10 staf MGI |
| Yang dibangun | 1 aplikasi Android (petani + petugas), 1 web admin, 1 server |
| Cakupan | 10 dari 25 modul owner (sebagian besar versi ringkas) + 2 modul tambahan |
| Harga jasa | **Rp 30–50 juta**, borongan. Biaya layanan pihak ketiga dibayar owner langsung |
| Garansi | Perbaikan bug gratis 1 bulan setelah rilis |

Lima prioritas fase 1: **pendaftaran akun**, **kepemilikan lahan**, **verifikasi lahan**, **rekomendasi kebutuhan pupuk fosfat**, dan **e-commerce PrimePhos**.

## 2. Alur utama fase 1

| # | Langkah | Siapa | Di mana |
|---|------------------------------------------|----------|--------|
| 1 | Daftar dengan nama, nomor HP, dan desa, lalu menyetujui kebijakan data. Masuk dengan kode OTP lewat WhatsApp/SMS | Petani (atau dibantu petugas) | App |
| 2 | Mencatat petak: status milik/sewa, perkiraan luas, jenis lahan, dan tanaman yang ditanam | Petani | App |
| 3 | Petugas datang, memeriksa, dan merekam batas petak dengan GPS. Luas dihitung otomatis. Bisa tanpa sinyal | Petugas | App (mode petugas) |
| 4 | Aplikasi menghitung kebutuhan PrimePhos (kg dan jumlah karung) dari data petak, tanaman, data tanah wilayah, dan tabel dosis yang disetujui agronom | Sistem | App |
| 5 | Rekomendasi langsung masuk keranjang. Petani memilih ambil sendiri atau diantar, lalu bayar online atau tunai | Petani | App |
| 6 | Staf MGI memproses pesanan sampai selesai | Admin MGI | Web admin |
| 7 | Setiap rekomendasi dan pesanan tercatat sebagai bahan melatih AI milik MGI di fase berikutnya. Agronom meninjau contoh rekomendasi | Agronom | Web admin |

Petani **tidak harus menunggu verifikasi** untuk melihat rekomendasi dan memesan. Verifikasi menambah kepercayaan data lahan.

## 3. Platform & teknologi

| Layanan | Pengguna | Teknologi |
|------------|------------------------------|------------------------------|
| Aplikasi Android **PrimePhos Tani** | Petani; petugas lapangan (mode petugas muncul sesuai peran akun) | React Native (Expo) |
| **Web admin** | Admin operasional MGI, agronom, manajemen | Next.js |
| **Server** | — | VPS di pusat data Indonesia: backend TypeScript, database PostgreSQL + PostGIS, penyimpanan foto |

Teknologi ini **berbeda dari dokumen owner §6** (Flutter + Supabase). Alasannya:

| Bagian | Dokumen owner | Usulan tim | Alasan |
|-------|--------|--------|------------------------------------|
| Aplikasi | Flutter | React Native | Satu bahasa (TypeScript) dengan web admin dan server, jadi tim kecil bekerja lebih cepat. Tetap bisa dibuat untuk iPhone dari kode yang sama |
| Web admin | Flutter Web | Next.js | Lebih nyaman untuk tabel, filter, peta, dan dasbor |
| Server | Supabase (cloud luar negeri) | VPS di Indonesia | Data tersimpan di Indonesia, biaya tetap per bulan dalam rupiah, kendali penuh atas nama PT MGI |

Yang tetap sama dengan dokumen owner: login nomor HP + OTP, aturan "petani A tidak bisa membaca data petani B" (diuji otomatis), foto privat, persetujuan data berversi, dan jejak audit. Database dan foto dicadangkan **setiap hari** ke penyimpanan di luar server.

Semua akun (server, domain, Google Play, payment gateway, OTP) dibuat **atas nama PT MGI**. Tim pengembang memegang akses teknis sebagai tim IT MGI.

## 4. Modul & fitur fase 1

Kode **M** = modul dari dokumen owner, **U** = modul tambahan usulan tim. "(sebagian)" = hanya bagian yang dibutuhkan fase 1.

### 4.1 Akun & lahan

| Modul | Fitur fase 1 | Platform |
|----------|------------------------------------------|------|
| **M01 Identitas & Akun** | Masuk dengan nomor HP + OTP (WhatsApp, SMS cadangan), tanpa email | App |
| | Daftar mandiri atau dibantu petugas. 1 nomor HP = 1 akun, boleh memakai HP keluarga (ada isian "HP milik: sendiri / anak / keluarga lain") | App |
| | Profil, nomor anggota `PPT-<kode wilayah>-<urut>`, kartu anggota digital. Tanpa NIK/KTP | App |
| | Persetujuan data (berversi, bisa dicabut), hapus akun, permintaan unduh data | App + web |
| | Tombol bantuan WhatsApp ke CS MGI | App |
| | Kelola pengguna & peran | Web |
| **M02 Lahan** | Tambah/ubah petak: nama, desa, perkiraan luas, status milik/sewa, jenis lahan sawah/tegal | App |
| | Peta petak: OpenStreetMap + citra satelit, petak tampil sebagai poligon beserta luasnya | App + web |
| | Status petak: Menunggu verifikasi → Terverifikasi / Perlu perbaikan / Eskalasi | App + web |
| | Tanda otomatis kalau batas dua petak saling menimpa. Pemilik + penyewa pada satu petak bukan konflik | Server |
| **M03 Musim Tanam** (sebagian) | Tanaman aktif per petak (komoditas, tanggal tanam, umur panen) + riwayat musim | App |

### 4.2 Petugas & verifikasi

| Modul | Fitur fase 1 | Platform |
|----------|------------------------------------------|------|
| **M22 Petugas & Verifikasi** (sebagian) | Mode petugas di aplikasi yang sama, antrean verifikasi di wilayah tugas | App |
| | Daftar periksa, foto petak, rekam batas GPS dengan berjalan keliling petak | App |
| | Bisa dipakai **tanpa sinyal**, terkirim otomatis saat ada sinyal | App |
| | Eskalasi kasus ragu ke web admin, atur petugas & wilayah tugas, rekap cakupan per desa | Web |

### 4.3 Rekomendasi PrimePhos ("AI" fase 1)

| Modul | Fitur fase 1 | Platform |
|----------|------------------------------------------|------|
| **M06 Pupuk & Nutrisi** | Kalkulator dosis: kebutuhan P₂O₅ per ha → kg PrimePhos → jumlah kemasan untuk luas petak | App + server |
| | Penjelasan kapan dan cara memberi pupuk. Berlabel *perkiraan* kalau petak belum diuji tanah | App |
| | Contoh hasil uji coba PrimePhos yang sudah ada (kalau owner mengizinkan) | App |
| | Tombol "Masukkan ke keranjang" dengan jumlah kemasan sudah terisi | App |
| | Tabel dosis berversi (komoditas × status P tanah × kecamatan, dengan nama penyetuju) dan kadar P₂O₅ produk | Web |
| **M07 Kesuburan Tanah** (sebagian) | Data hara per desa/kecamatan sebagai acuan. Petani tidak perlu uji tanah | Web |
| | Hasil uji per petak oleh petugas (opsional). Petani melihat kondisi tanahnya | App + web |
| **M04 Asisten AI** (sebagian) | Setiap rekomendasi tercatat sebagai data latih: masukan, versi tabel, hasil, jadi dibeli atau tidak | Server |
| | Agronom meninjau contoh rekomendasi: *sesuai* / *perlu koreksi* | Web |

Rekomendasi hanya keluar untuk wilayah yang tabelnya sudah ada (fase 1: Kab. Mojokerto). Penjelasan lengkap di bagian 5.

### 4.4 Toko & pembayaran

| Modul | Fitur fase 1 | Platform |
|----------|------------------------------------------|------|
| **M16 Pasar Input** | Katalog **PrimePhos saja** (beberapa kemasan, misalnya 20 kg dan 50 kg) dengan kadar, nomor pendaftaran, cara pakai | App |
| | Keranjang & checkout, harga dikunci saat pesan | App |
| | Ambil di titik ambil MGI, atau diantar dengan ongkir tetap per desa/zona | App |
| | Status pesanan + notifikasi: Baru → Dibayar → Disiapkan → Siap diambil/Dikirim → Selesai/Dibatalkan | App |
| | Pembatalan oleh admin sebelum barang dikirim, dana dikembalikan manual. Tanpa retur | Web |
| | Kelola produk, harga, stok, ongkir, pesanan, dan laporan penjualan sederhana | Web |
| **M14 Pembayaran** (sebagian) | Bayar online (QRIS / virtual account / e-wallet) lewat payment gateway berizin, uang masuk ke rekening PT MGI | App + server |
| | Bayar tunai saat barang diambil/diantar, admin menandai lunas | Web |

Penjual tunggal: **PT MGI**. Portal kios mitra ditunda ke fase berikutnya.

### 4.5 Web admin, dasbor & fondasi teknis

| Modul | Fitur fase 1 | Platform |
|----------|------------------------------------------|------|
| **U01 Web Admin** | Masuk admin dan hak akses per peran: super admin (tim pengembang), admin operasional, agronom, manajemen (hanya baca) | Web |
| | Data wilayah desa di Kab. Mojokerto | Web |
| **M25 Dasbor** (sebagian) | Angka ringkas uji coba: petani terdaftar/terverifikasi, petak & luas, rekomendasi dihitung, pesanan & kg terjual, rekomendasi → pesanan (%) | Web |
| | Jejak audit: verifikasi, perubahan peran, persetujuan, ekspor, akses data petani | Web |
| **U02 Fondasi Teknis & Rilis** | Server staging & produksi, login OTP, database, foto privat, backup harian, pemantauan error | Server |
| | Akun atas nama PT MGI: Google Play (organisasi), domain, payment gateway, OTP | — |
| | Rilis Google Play (uji internal → uji tertutup → produksi) dan web admin online | App + web |

### 4.6 Tidak termasuk fase 1

| Kelompok | Yang ditunda |
|----------|------------------------------------------|
| Modul owner yang belum dikerjakan | M05 Hama & penyakit · M08 Cuaca · M09 Pantauan satelit · M10 Edukasi · M11 Pembukuan tani · M12 Simulasi usaha · M13 Pembiayaan bank · M15 Asuransi · M17 Pasar panen · M18 Jual kolektif · M19 Logistik · M20 Komunitas · M21 Koperasi · M23 Riset & uji lapang · M24 Jasa pertanian |
| Bagian dari modul fase 1 | Chat AI (teks, suara, foto) · NIK/KTP · foto dokumen lahan · kalender tugas tanam · produk selain PrimePhos · portal kios · harga kelompok · retur · refund otomatis · dasbor per kecamatan |
| Platform & wilayah | Aplikasi iPhone · Kamboja · bahasa Inggris & Khmer · portal mitra (agronom, koperasi, pembeli, bank) |

**Perlu perhatian owner:** M11 Pembukuan tani ada di Tahap 1 dokumen owner, tetapi diusulkan ditunda supaya fase 1 fokus pada lima prioritas. Data tanaman dan pesanan pupuk dari fase 1 nanti langsung menjadi dasar pembukuan. Sebaliknya, toko (Tahap 3) dan aplikasi petugas (Tahap 2) dimajukan ke fase 1.

### 4.7 Peta jalan fase berikutnya (usulan)

| Ide | Manfaat |
|----------|------------------------------------------|
| Chat AI dengan materi yang disetujui agronom | Petani bisa bertanya soal budidaya. Angka dosis tetap dari kalkulator |
| Model AI milik MGI | Dilatih dari data rekomendasi, tanah, dan hasil panen selama uji coba |
| Pengingat jadwal pupuk lewat WhatsApp | Petani diingatkan saat jadwal pupuk tiba, lengkap dengan tautan pesan |
| Cuaca sederhana | Alasan petani membuka aplikasi setiap hari |
| Kader berkomisi / kode referral | Mendorong pertumbuhan jumlah pengguna |
| Petak demo PrimePhos | Foto sebelum–sesudah sebagai bukti untuk petani lain |
| Pesan ulang | Satu ketukan untuk mengulang pesanan musim lalu |
| Banyak kios dengan pembagian uang otomatis, pembukuan tani, aplikasi iPhone | Sesuai tahap di dokumen owner |

## 5. "AI" di fase 1

Yang dibutuhkan petani adalah **angka dosis** PrimePhos. Angka dosis adalah hasil hitungan dari data, jadi fase 1 memakai **mesin rekomendasi**, bukan chatbot. Chatbot (LLM) bisa mengarang angka dan sulit dipertanggungjawabkan.

| | Fase 1 | Fase berikutnya |
|----------|------------------------------|------------------------------|
| Bentuk | Rekomendasi dosis dari tabel + data wilayah, tanpa chat | Chat AI dan model AI milik MGI |
| Dasar angka | Data uji coba PrimePhos yang sudah ada + acuan dosis pupuk Kementan per kecamatan, disetujui agronom | Model yang dilatih dari data uji coba fase 1 |
| Wilayah | Kab. Mojokerto. Wilayah lain mendapat pesan *belum tersedia di wilayah Anda* | Diperluas sesuai data |
| Biaya AI bulanan | Tidak ada | Tergantung pilihan teknologi |

Peran **agronom** (cukup 1 orang yang paham lahan Mojokerto): menyusun dan menyetujui tabel dosis (paling lambat 8 Jan 2027), menyiapkan ±20 kasus contoh untuk menguji kalkulator sebelum rilis, dan meninjau contoh rekomendasi selama uji coba. Di fase 1 agronom tidak perlu menjawab chat petani.

## 6. Jadwal

| Masa | Tanggal | Kegiatan |
|----------|----------|------------------------------------------|
| Persiapan | 1–19 Des 2026 | Kesepakatan, akun atas nama MGI, data dari owner, desain tampilan, fondasi awal server |
| Bulan 1 · Bangun | 21–31 Des | Fondasi teknis (server, login OTP, database) + kerangka web admin |
| | 4–8 Jan 2027 | Akun petani, lahan & tanaman |
| | 11–15 Jan | Verifikasi petugas · toko & pembayaran |
| | 18–22 Jan | Rekomendasi PrimePhos & data tanah · dasbor & audit |
| | **25 Jan** | **Demo prototipe** app & web admin ke owner (termin 2) |
| Bulan 2 · Uji & revisi | 25–29 Jan | QA internal + uji kualitas rekomendasi (±20 kasus contoh agronom) |
| | 1–5 Feb | Uji pengguna di lapangan (Kemlagi) bersama petani & petugas → daftar revisi |
| | 8–12 Feb | Revisi hasil uji lapangan |
| | 15–19 Feb | Uji tertutup Google Play + serah terima |
| | **22 Feb** | **Rilis uji coba** (termin 3) |

Libur 25 Des dan 1 Jan sudah dihitung. Kalau data dari owner (bagian 11) terlambat, jadwal bergeser sebanyak keterlambatannya. Masukan owner setelah demo diharapkan dalam 2–3 hari kerja.

## 7. Estimasi harga

**Harga jasa fase 1: Rp 30–50 juta**, harga tetap (borongan) untuk daftar fitur di bagian 4. Angka final dikirim setelah scope dan jawaban di bagian 9–10 disepakati.

| Bagian | Porsi | Kisaran |
|------------------------------|------|------------|
| Aplikasi Android (petani & petugas) | ±30% | Rp 9–15 juta |
| Web admin (operasional, agronom, dasbor) | ±20% | Rp 6–10 juta |
| Server, database & keamanan data | ±25% | Rp 7,5–12,5 juta |
| Uji lapangan, revisi & rilis | ±25% | Rp 7,5–12,5 juta |
| **Total** | **100%** | **Rp 30–50 juta** |

Sudah termasuk: analisis sistem, desain tampilan, manajemen proyek, pengurusan akun atas nama MGI, draf kebijakan privasi & syarat layanan, dan garansi.

| Ketentuan | Isi |
|----------|------------------------------------------|
| Termin (usulan) | 30% saat kesepakatan · 40% saat demo prototipe (25 Jan) · 30% saat rilis uji coba (22 Feb) |
| Garansi | Perbaikan bug gratis 1 bulan setelah rilis (sampai ±22 Mar 2027) |
| Setelah garansi | Perbaikan, perawatan, dan fitur baru berbayar. Bentuk kerja samanya dibahas (Q-BY-7) |
| Perubahan scope | Permintaan di luar bagian 4 dihitung terpisah, atau menggantikan fitur lain yang setara. Revisi bulan 2 untuk perbaikan dari hasil uji, bukan fitur baru |
| Kepemilikan | Kode sumber dan seluruh akun milik PT MGI setelah pelunasan |

### Biaya layanan pihak ketiga (dibayar owner langsung)

Semua angka adalah perkiraan dan **perlu dicek ulang** ke penyedianya.

| Layanan | Perkiraan | Catatan |
|------------------------------|----------------|------------------------------|
| VPS di Indonesia (2 vCPU, 4 GB) | ±Rp 150–350 ribu/bulan | Produksi + staging dalam satu server |
| Penyimpanan backup di luar server | ±Rp 0–50 ribu/bulan | Data 100 petani masih kecil |
| Domain | ±Rp 150–350 ribu/tahun | `.co.id` butuh dokumen badan usaha |
| Google Play Console | US$25 sekali bayar | Akun organisasi atas nama PT MGI |
| OTP WhatsApp/SMS | ±Rp 300–700 per kode | Untuk ±100 petani, totalnya kecil per bulan |
| Payment gateway | Per transaksi (QRIS ±0,7%, VA ±Rp 4–5 ribu) | Tanpa biaya bulanan |
| Peta, push notification, pemantauan error | Rp 0 | Paket gratis. Syarat lisensi citra satelit dicek |
| Penyedia AI | Rp 0 | Tidak dipakai di fase 1 |

Perkiraan biaya rutin: **±Rp 0,3–0,6 juta per bulan**, di luar biaya per transaksi.

## 8. Tim & cara kerja

| Butir | Rencana |
|----------|------------------------------------------|
| Tim inti | 2 developer yang mengerjakan analisis, kode, pengujian, dan rilis. Desainer tampilan dilibatkan di masa persiapan. Spesialis lain dicari bila perlu |
| Alat bantu | Kode ditulis dengan bantuan AI (Claude Code). AI mempercepat penulisan kode. Harga membayar analisis, keputusan desain, keamanan data, uji di HP dan di lapangan, rilis, dan tanggung jawab kalau ada masalah |
| Peran IT MGI | Tim pengembang menjadi tim IT MGI: membuat akun atas nama MGI dan memegang super admin. Operasional harian (pesanan, barang, eskalasi) dipegang staf MGI (Q-U01-3) |

<div class="pb"></div>

## 9. Perlu konfirmasi owner

Tim sudah punya jawaban sementara. Owner cukup **setuju** atau **mengoreksi**. ★ = menentukan rancangan, dibahas lebih dulu.

### 9.1 Rekomendasi PrimePhos & AI

| Q-id | Yang dikonfirmasi | Usulan tim | Keputusan owner |
|------|------|-------------|--------|
| ★ Q-M04-6 | Bentuk "AI" fase 1 | Rekomendasi dosis dari data petak & wilayah, tanpa chat. Chat AI dan model AI milik MGI di fase berikutnya | |
| ★ Q-M06-1 | Kadar P₂O₅ resmi PrimePhos dari lab | Hasil lab lengkap (P₂O₅ total & tersedia) paling lambat 8 Jan. Catatan: tidak ada pupuk yang 100% P | |
| ★ Q-M04-1 | Agronom | 1 agronom yang paham lahan Mojokerto. Tugasnya menyusun tabel dan meninjau rekomendasi, bukan menjawab chat. Siapa, mulai kapan, siapa yang membayar? | |
| ★ Q-M06-2 | Penyusun tabel dosis | Agronom, berangkat dari data uji coba + acuan Kementan per kecamatan. Siap 8 Jan | |
| ★ Q-M03-1 | Komoditas fase 1 | 4 komoditas: padi, jagung, tebu, cabai (alternatif: kedelai) | |
| Q-M06-3 | Hanya P, atau N & K juga | P dihitung pasti (PrimePhos). N & K tampil sebagai angka acuan tanpa merek | |
| Q-M06-4 | Lahan yang kurang cocok untuk PrimePhos | Tidak menyarankan merek lain. Tampil "kurang disarankan untuk lahan ini, hubungi petugas" | |
| Q-M06-5 | Petani tanpa uji tanah | Tetap dapat rekomendasi berlabel *perkiraan*, hanya di wilayah yang tabelnya ada | |
| Q-M07-1 | Sumber data tanah | Data per wilayah, petani tidak mengisi apa pun. Hasil uji petak diisi petugas/admin (opsional) | |
| Q-M07-2 | Lab / alat uji cepat (PUTS) | Mohon info lab atau alat yang dipakai MGI di Kemlagi | |
| Q-M04-2 | Materi yang sudah ada | Data produk PrimePhos: hasil lab, nomor pendaftaran, kemasan, cara pakai, hasil uji lapang | |
| Q-M04-3, Q-M04-5 | Cakupan "AI" | Hanya pupuk & nutrisi, teks saja. Suara & foto di fase berikutnya | |

### 9.2 Akun & lahan

| Q-id | Yang dikonfirmasi | Usulan tim | Keputusan owner |
|------|------|-------------|--------|
| Q-M01-1 | Wilayah & bahasa | Kab. Mojokerto, bahasa Indonesia | |
| ★ Q-M01-2 | Identitas petani | 1 nomor HP = 1 akun, tanpa NIK/KTP. NIK menyusul bersama fitur keuangan | |
| Q-M01-3 | Petani tanpa HP | Tetap punya akun sendiri memakai HP keluarga (ada isian "HP milik siapa"). Tidak ada akun tanpa nomor HP | |
| Q-M01-5 | Kebijakan privasi & syarat layanan | Draf dari tim, **disetujui MGI** paling lambat 5 Feb | |
| Q-M02-1 | Status lahan | Milik dan sewa (bagi hasil dicatat sebagai sewa) | |
| Q-M02-2 | Foto bukti kepemilikan | Tidak di fase 1, karena data pribadi dan rahasia | |
| Q-M02-3 | Klaim petak ganda | Diputuskan petugas di lapangan. Pemilik + penyewa pada satu petak bukan konflik | |
| Q-M11-1 | Pembukuan tani (Tahap 1 dokumen owner) | Ditunda ke fase berikutnya | |

### 9.3 Petugas & verifikasi

| Q-id | Yang dikonfirmasi | Usulan tim | Keputusan owner |
|------|------|-------------|--------|
| Q-M22-1 | Petugas lapangan | ±10 orang yang sudah ada di daerah uji coba (bukan perangkat desa/penyuluh). Mohon: status, koordinator, desa tugas, siapa yang menyediakan HP | |
| ★ Q-M22-2 | Wajib verifikasi? | Tidak. Petani langsung bisa memakai aplikasi | |
| Q-M22-3 | Pemutus eskalasi | Petugas di lapangan. Kalau ragu: koordinator petugas atau admin operasional MGI | |
| Q-M22-4 | Target uji coba | Mohon angka petani & petak terverifikasi per desa | |
| Q-M25-1 | Ukuran berhasil (dasbor) | Petani terdaftar/terverifikasi, petak & luas, rekomendasi dihitung, pesanan & kg terjual, rekomendasi → pesanan (%) | |

### 9.4 Toko & pembayaran

| Q-id | Yang dikonfirmasi | Usulan tim | Keputusan owner |
|------|------|-------------|--------|
| ★ Q-M16-1, Q-M14-2 | Penjual | PT MGI penjual tunggal, uang masuk ke rekening PT MGI | |
| Q-M16-2 | Produk | PrimePhos saja, beberapa kemasan (20/50 kg?). Mohon daftar kemasan, berat, harga, nomor pendaftaran | |
| ★ Q-M16-3 | Pengantaran | Ambil sendiri, atau diantar dalam radius dekat dengan ongkir tetap per desa/zona. Siapa yang mengantar? | |
| ★ Q-M14-1 | Cara bayar | Online lewat payment gateway + tunai saat ambil/antar | |
| Q-M16-4 | Batal & retur | Tanpa retur. Hanya admin yang membatalkan, sebelum barang dikirim. Dana dikembalikan manual | |
| Q-M16-5 | Harga kelompok tani | Ditunda ke fase berikutnya | |
| Q-M16-6 | Produk bersubsidi | Tidak dijual lewat aplikasi | |

### 9.5 Admin, teknis & operasional

| Q-id | Yang dikonfirmasi | Usulan tim | Keputusan owner |
|------|------|-------------|--------|
| Q-U01-1 | Pemakai web admin | Tim pengembang memegang super admin, ditambah kurang dari 10 staf MGI | |
| Q-U01-2 | Admin operasional melihat data per petani | Perlu untuk pesanan & verifikasi. Hanya data yang diperlukan, setiap akses tercatat | |
| Q-U02-1 | Akun-akun IT | Dibuat tim pengembang atas nama PT MGI, bukan akun pribadi | |
| Q-U02-2 | Aplikasi iPhone | Tidak di fase 1. Nanti bisa dibuat dari kode yang sama | |
| Q-U02-3 | HP petani | HP Android biasa, aplikasi dibuat ringan. Mohon dipinjami 2–3 HP contoh untuk uji | |
| ★ Q-U02-4 | PIC & dokumen badan usaha | PIC IT: tim pengembang. Dari owner: akta, NIB, NPWP badan, rekening perusahaan, KTP direktur, dan persetujuan mendaftar atas nama MGI | |
| Q-CL-1 | Penanggung jawab item penghambat | Tim pengembang mengoordinasi. Isinya tetap dari lab, agronom, dan direksi MGI | |
| Q-CL-2 | CS petani | Awal: tim MGI + tim pengembang + kenalan petani, nanti merekrut CS. Nomor WhatsApp atas nama MGI | |
| ★ Q-CL-3 | Jadwal olah tanah & tanam di Kemlagi | Mohon tanggalnya, untuk mencocokkan rilis 22 Feb | |
| Q-BY-2 | Skala uji coba | ±100 petani (termasuk ketua poktan), kurang dari 10 staf MGI | |
| Q-BY-5 | Termin & garansi | Termin 30/40/30, garansi bug 1 bulan setelah rilis | |

<div class="pb"></div>

## 10. Pertanyaan untuk owner

Belum ada jawaban dari tim. Perlu jawaban owner di rapat.

| Q-id | Pertanyaan | Usulan tim | Jawaban owner |
|------|-------------|--------|--------|
| ★ Q-M06-7 | Uji coba PrimePhos yang sudah berjalan: desa mana, tanaman apa, dosis per ha, luas, dan hasilnya dibanding tanpa PrimePhos? Ada data tanahnya? Bentuk datanya apa? Boleh ditampilkan ke petani? | Data mentah dikirim paling lambat 18 Des. Dipakai sebagai dasar tabel dosis dan contoh hasil di aplikasi | |
| ★ Q-M06-6 | Prinsip no. 8 dokumen owner (bebas merek, pembanding SP-36), atau aplikasi tidak menyarankan produk lain? | Tanpa pembanding di fase 1. Prinsip no. 8 diubah owner | |
| ★ Q-M16-7 | PrimePhos diambil atau dikirim dari mana di Mojokerto (gudang/kantor MGI, kios rekanan sebagai titik ambil)? Siapa yang menyiapkan barang dan mengubah status pesanan? | Minimal satu titik ambil yang jelas alamatnya sebelum uji coba | |
| ★ Q-U01-3 | Siapa staf MGI yang menjalankan operasional harian di web admin (pesanan, barang, eskalasi)? | Minimal 1 staf MGI. Tim pengembang memegang sisi teknis | |
| ★ Q-PL-4 | Setuju teknologi berubah dari Flutter + Supabase menjadi React Native + Next.js + VPS di Indonesia? | Setuju (alasan di bagian 3) | |
| ★ Q-JD-1 | Setuju jadwal: persiapan 1–19 Des, pengerjaan penuh mulai 21 Des, demo 25 Jan, rilis 22 Feb 2027? | Setuju | |
| Q-M07-3 | Bersediakah petugas mengambil sampel tanah per desa dan mencatat hasil panen petani pemakai PrimePhos? | Ya, mulai dari desa uji coba. Ini bahan melatih AI milik MGI | |
| Q-JD-2 | Owner bisa hadir di demo 25 Jan dan memberi masukan dalam 2–3 hari kerja? | Ya | |
| Q-BY-7 | Setelah garansi 1 bulan, kerja sama lanjutan berbentuk apa: paket perawatan bulanan, atau per pekerjaan? | Paket bulanan untuk perawatan rutin (server, akun, pembaruan keamanan). Fitur baru per pekerjaan | |

## 11. Data & dokumen yang diminta dari owner

| Apa | Untuk | Paling lambat |
|------------------------------|------------|--------|
| Dokumen badan usaha (akta, NIB, NPWP badan, rekening perusahaan, KTP direktur) + persetujuan tim mendaftar atas nama MGI | Google Play, payment gateway, domain, email | 8 Des 2026 |
| Data uji coba PrimePhos yang sudah ada | Tabel dosis, contoh hasil di aplikasi | 18 Des |
| Data produk: kemasan, berat, harga, nomor pendaftaran, brosur/cara pakai | Toko, kalkulator | 18 Des |
| Alamat titik ambil, desa yang diantar, tarif ongkir, siapa yang mengantar | Toko | 18 Des |
| Data petugas: nama, desa tugas, status, HP | Verifikasi | 18 Des |
| Nama agronom | Tabel dosis | 18 Des |
| Hasil lab kadar P₂O₅ + tabel dosis yang disetujui agronom | Kalkulator | 8 Jan 2027 |
| ±20 kasus contoh dari agronom (petak + dosis yang benar) | Uji kualitas rekomendasi | 22 Jan |
| Target petani & petak per desa, jadwal olah tanah di Kemlagi | Uji lapangan, dasbor | 22 Jan |
| Petugas, petani & 2–3 HP contoh untuk uji lapangan | Uji lapangan | 29 Jan |
| Persetujuan kebijakan privasi & syarat layanan | Rilis Google Play | 5 Feb |

## Rujukan di vault

Bagian ini tidak ikut dicetak ke PDF.

- PDF untuk owner: [[PrimePhos Tani - Ringkasan Rancangan Fase 1.pdf]]. Cetak ulang setelah catatan ini diubah: `bash "06 Penawaran/sumber pdf/buat-pdf-ringkasan.sh"`.
- Rincian: [[Alur Utama Fase 1]] · [[Pembagian Platform]] · [[Estimasi & Harga]] · [[Jadwal Fase 1]] · [[Celah Prototipe Owner]] · [[Ide Fitur Lanjutan]] · [[Draf Penawaran Fase 1]]
- Jawaban PM dan analisis lengkap per pertanyaan ada di catatan modul (`02 Modul`). Daftar semua pertanyaan: [[00 Pertanyaan Terbuka]].
- Setelah rapat: isi baris **Konfirmasi:** / **Jawab:** di catatan masing-masing, bukan di sini.
