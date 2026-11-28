# Dokumen Rancangan — PrimePhos Tani

**Versi:** 0.1 (draf, disusun dari prototipe *edisi 2 PrimePhos_Tani_Prototype.html*)
**Tanggal:** 27 November 2026
**Pemilik produk:** PT Madura Guano Industri

> Status: dokumen ini merangkum konsep yang sudah ada di prototipe, ditambah pilihan teknologi yang sudah disepakati (Flutter + Supabase).
> Bagian bertanda **[Usulan]** belum ada di prototipe. Itu usulan teknis yang masih perlu disetujui.
> Semua angka dan nama di prototipe adalah **data contoh**.

---

## 1. Ringkasan

**PrimePhos Tani** adalah aplikasi untuk kesejahteraan petani, *"dari lahan sampai pasar"*. Isinya tiga hal:

| Bagian | Isi |
|---|---|
| **Buku tani** | Identitas, petak lahan, musim tanam, biaya, penjualan, untung-rugi |
| **Ruang belajar** | Info tanaman, hama & penyakit, AI Tani, pelajaran & video, komunitas |
| **Rumah dagang** | Pasar input (pupuk, benih), pasar panen, jual kolektif, logistik, jasa, serta pembiayaan, pembayaran dan asuransi lewat mitra berizin |

- **Uji coba pertama:** Kabupaten Mojokerto, Jawa Timur (Kec. Kemlagi).
- **Negara:** Indonesia (IDR) dan Kamboja (KHR/USD). Lokasi uji coba di Kamboja belum ditentukan.
- **Bahasa:** Indonesia, Inggris, Khmer. Terjemahan Khmer perlu ditinjau penutur asli. Video pelajaran juga dibuat dalam bahasa Jawa.
- **Produk unggulan:** pupuk fosfat alam PrimePhos. Kadar P₂O₅-nya masih menunggu konfirmasi lab resmi.

---

## 2. Prinsip desain (wajib dijaga di semua fitur)

Prinsip ini diambil dari teks dan perilaku prototipe. Pengawas memakai daftar ini sebagai acuan saat memeriksa kode.

1. **Data petani milik petani.** Data hanya dibagikan ke pihak lain kalau petani setuju untuk *tujuan tertentu*. Persetujuan bisa dicabut kapan saja, dan setelah dicabut, berbagi data langsung berhenti. Petani bisa mengunduh semua datanya dan meminta datanya dihapus.
2. **NIK tidak wajib.** Nomor HP anggota tidak pernah ditampilkan ke anggota lain. Titik GPS petak bersifat pribadi.
3. **Lokasi persis petak tidak pernah dibuka** ke pembeli, peringatan wilayah, atau komunitas.
4. **AI tidak menebak tanpa sumber.** Setiap jawaban menyebut sumbernya. Kalau AI tidak yakin, ia bilang "belum pasti" dan meneruskan kasusnya ke agronom. Kalau datanya tidak ada (misalnya harga pasar terbaru), AI bilang *"Bukti tidak tersedia"*.
5. **Aplikasi tidak memegang uang.** Pembayaran, kredit, dan asuransi hanya lewat lembaga berizin. Status hanya berubah setelah ada konfirmasi resmi dari mitra. Keputusan kredit dan klaim selalu dibuat lembaganya, bukan aplikasi.
6. **Riwayat jujur.** Catatan yang dibatalkan tetap terlihat (dicoret). Koreksi buku kas dicatat sebagai *entri pembalik*, bukan dihapus. Notulen rapat dan data uji lapang hanya bisa direvisi dengan jejak.
7. **Uang dihitung tepat.** Pakai angka desimal tepat atau bilangan bulat rupiah, jangan pakai *float*.
8. **Bebas merek.** Tidak ada kewajiban membeli merek tertentu. Aplikasi menampilkan pembanding (misalnya SP-36) dalam harga per kg P₂O₅.
9. **PHT (Pengendalian Hama Terpadu).** Urutannya: cara budidaya, lalu hayati, lalu obat kimia sebagai pilihan terakhir. Obat kimia hanya yang terdaftar di Kementan dan dipakai sesuai label.
10. **Bisa dipakai tanpa sinyal.** Pencatatan tetap jalan saat offline, lalu tersinkron saat ada sinyal. Data yang sudah lama (misalnya cuaca) diberi tanda "tidak terbaru" beserta jamnya.
11. **Laporan pusat hanya agregat.** Kelompok berisi kurang dari 10 orang disembunyikan. Data mentah lintas negara tidak bisa dibuka. Setiap ekspor tercatat di audit.
12. **Perkiraan bukan jaminan.** Simulasi, perkiraan panen, dan NDVI selalu diberi keterangan batasannya.
13. **Target tidak boleh mengalahkan persetujuan.** Target cakupan petugas tidak boleh mengalahkan persetujuan petani atau kebenaran data.

---

## 3. Peran pengguna dan platform

| Kode | Peran | Platform | Layar awal | Fungsi utama |
|---|---|---|---|---|
| `f` | **Petani** | Aplikasi Android (5 tab) | Beranda | Buku tani, AI, pasar, profil |
| `o` | **Petugas lapangan / kader** | Aplikasi Android | Antrean tugas | Verifikasi anggota, pemetaan petak, daftar dibantu |
| `a` | **Agronom & peneliti** | Web (portal) | Rujukan AI | Memastikan diagnosis, peringatan wilayah, uji lapang |
| `k` | **Koperasi** | Web | Anggota | Anggota, rapat & notulen, batch jual kolektif |
| `s` | **Toko input** | Web | Stok | Stok, harga, pesanan |
| `b` | **Pembeli** | Web | Permintaan | Permintaan, kontrak, pengiriman |
| `n` | **Bank / pembayaran / asuransi** | Web (sandbox) | Pengajuan | Pengajuan modal, rekonsiliasi bayar, klaim |
| `c` | **Pusat** | Web | Dasbor | Dasbor wilayah agregat, jejak audit |

Di prototipe, pengguna bisa mencoba semua peran. **Di aplikasi sungguhan, peran ditentukan oleh akun**, dan hanya admin pusat yang bisa memberikannya.

---

## 4. Daftar modul (M01–M25)

| No | Modul | Tempatnya di prototipe |
|---|---|---|
| M01 | Identitas petani | Daftar, profil, kartu anggota, verifikasi kader |
| M02 | Manajemen lahan | Petak saya, sketsa batas, status milik/sewa |
| M03 | Musim tanam | Kalender musim, rencana tanam, tutup musim |
| M04 | Asisten AI | Tab AI (teks & suara), saran pada catatan gangguan |
| M05 | Hama & penyakit | Pustaka hama/penyakit, catatan gangguan, kasus |
| M06 | Pupuk & nutrisi | Rencana pupuk dari uji tanah |
| M07 | Kesuburan tanah | Hasil uji tanah, minta uji baru |
| M08 | Cuaca & iklim | Prakiraan 5 hari per petak, peringatan |
| M09 | Pantauan satelit | Indeks kehijauan (NDVI), citra berawan > 40% disaring |
| M10 | Edukasi petani | Info tanaman (8 komoditas), pelajaran & video offline |
| M11 | Pembukuan tani | Usaha tani saya, buku kas |
| M12 | Simulasi usaha | Simulasi untung-rugi, titik impas |
| M13 | Pembiayaan bank | Pengajuan modal (mitra belum aktif) |
| M14 | Pembayaran digital | Riwayat pembayaran, rekonsiliasi |
| M15 | Asuransi pertanian | Asuransi panen, laporan kerusakan, klaim |
| M16 | Pasar input | Toko terdekat, keranjang, pesanan |
| M17 | Pasar panen | Tawarkan panen, permintaan pembeli, kontrak |
| M18 | Jual kolektif | Batch koperasi, pembagian hasil |
| M19 | Logistik | Angkut, jemur (dryer), giling, pelacakan |
| M20 | Komunitas | Grup per komoditas, dimoderasi |
| M21 | Koperasi digital | Anggota, rapat, notulen, fee |
| M22 | Manajemen jaringan | Antrean petugas, cakupan wilayah |
| M23 | Riset & uji lapang | Protokol uji, perlakuan & ulangan; versi ringan "perjalanan tanam" |
| M24 | Jasa pertanian | Traktor, regu tanam, lab keliling, konsultasi |
| M25 | Dasbor pusat | Dasbor agregat & audit |

---

## 5. Alur dan layar

### 5.1 Alur masuk
1. **Pilih negara.** Pilihan ini menentukan bahasa, mata uang, dan susunan wilayah:
   - Indonesia: Provinsi › Kabupaten/Kota › Kecamatan › Desa
   - Kamboja: Provinsi › Distrik › Komune/Sangkat › Desa
2. **Pilih bahasa.**
3. **Daftar / Masuk / Daftar dibantu kader desa.**
4. **Masuk:** nomor HP, lalu kode 6 angka lewat SMS/WhatsApp (OTP).
5. **Daftar:** isi peran (petani atau mitra), nama lengkap, nomor HP (boleh kosong kalau didaftarkan kader), alamat berjenjang, dan centang persetujuan data. Nomor anggota (`PPT-<kode wilayah>-<urut>`) dibuat otomatis. Status awal *Menunggu verifikasi kader*.

### 5.2 Petani — 5 tab
**Beranda**
- Salam, tombol bicara ke AI, ringkasan cuaca, dan peringatan wilayah (contoh: "Waspada thrips · dipastikan agronom · radius 2 km").
- Pintasan: Usaha tani saya, Perjalanan tanam, Info tanaman.
- Tugas minggu ini dari kalender musim, dan jadwal pupuk dasar.

**Lahan**
- Daftar petak dengan status *Terverifikasi* atau *Menunggu kader*.
- Detail petak: tanaman, tanggal tanam dan perkiraan panen, kalender musim, uji tanah, rencana pupuk, perjalanan tanam, gangguan, dan NDVI.
- **Catatan gangguan:** jenis, gejala (teks/suara), dan foto. Setelah disimpan, AI memberi tebakan "belum pasti", lalu agronom memastikan. Petani mencatat tindakan (biayanya bisa langsung masuk buku kas) dan hasilnya (membaik, sama saja, memburuk, sembuh). Status kasus: Baru, Menunggu tindakan, Ditangani, Selesai.
- **Perjalanan tanam:** catatan mingguan (kondisi, tinggi tanaman, panen, kegiatan, foto dari titik yang sama) dan *bandingkan musim*, lengkap dengan peringatan bahwa perbedaan belum tentu karena perlakuan.

**AI**
- Tanya jawab teks dan suara. Hasil transkripsi suara ditampilkan dulu untuk dikonfirmasi.
- Setiap jawaban menyebut sumber. Jawaban yang tidak pasti ditandai "Diteruskan ke agronom".

**Pasar**
- Toko input: harga dikunci saat pesanan dibuat.
- Pasar panen: rincian harga bersih per kg, yaitu harga pembeli − sortasi & kemas − angkut − fee koperasi 2% − iuran dana stabilisasi 1%. Jumlah yang dijual tidak boleh melebihi perkiraan panen.
- Jual kolektif: ikut sukarela, boleh mundur sampai 14 hari sebelum panen.
- Logistik dan jasa: jadwal yang bentrok otomatis ditolak, dan biaya pembatalan ditampilkan sebelum memesan.

**Profil**
- Kartu anggota dan profil. Petani bisa membetulkan profilnya sendiri.
- Persetujuan data (5 tujuan), Usaha tani, Simulasi, Ajukan modal, Riwayat pembayaran, Asuransi, Pelajaran, Grup komunitas, Koperasi.

**Usaha tani saya** (alur 4 langkah: Rencana → Biaya → Penjualan → Untung)
- Rencana: petak, tanaman, luas, tanggal tanam, umur panen, target hasil, perkiraan harga.
- Biaya per jenis: bibit, pupuk, obat, tenaga, sewa lahan, air & listrik, alat/mulsa, angkut & kemas, lainnya.
- Penjualan: berat, harga, potongan, jumlah diterima.
- Hasil: penjualan bersih, total biaya, untung/rugi, harga pokok, untung per kg, kembali modal, perkiraan laba akhir musim, dan titik impas.
- Kader memakai rencana tanam ini untuk rekap rencana tanam desa dan mencari pembeli lebih awal.

### 5.3 Petugas lapangan
- **Antrean tugas:** verifikasi, kunjungan, eskalasi. Hanya untuk wilayah tugasnya.
- **Verifikasi anggota (daftar periksa):** persetujuan sudah dibacakan, nama sesuai warga, petak ditemukan di lapangan, tidak ada anggota ganda (dicek dari nomor HP), dan GPS dicatat dengan berjalan keliling batas petak. Hasilnya *Verifikasi* atau *Eskalasi* ke manajer wilayah. Verifikasi tersinkron saat ada sinyal.
- **Cakupan wilayah** per desa.

### 5.4 Portal mitra (web)
- **Agronom:** antrean rujukan (kasus, tebakan AI, status), memastikan diagnosis, dan mengirim peringatan wilayah tanpa nama.
  - **Uji lapang:** protokol bernomor versi, sponsor diungkapkan, perlakuan dan kontrol, ulangan.
  - Data mentah tidak bisa diubah, hanya direvisi dengan jejak. Hasil negatif tetap dipublikasikan.
- **Koperasi:**
  - Daftar anggota beserta status verifikasi.
  - Rapat: kuorum, keputusan beserta hasil suara, notulen dengan jejak audit.
  - Batch jual kolektif: total pembagian *selalu sama* dengan total batch.
- **Toko:** stok dikunci saat pesanan dibuat supaya tidak terjual dobel. Status pesanan: Baru, Siap diambil, Dibatalkan.
- **Pembeli:**
  - Membuat permintaan.
  - Kontrak: beli putus, harga per kelas.
  - Pengiriman per lot dengan label QR dan bukti foto. Pembeli melihat mutu dan jumlah per lot, tetapi tidak melihat lokasi petak.
- **Bank / pembayaran / asuransi (sandbox):**
  - Pengajuan modal hanya dengan persetujuan aktif dan data yang dipilih: luas, riwayat 2 musim, kontrak, ringkasan buku kas.
  - Rekonsiliasi pembayaran: kejadian ganda *diabaikan, tidak dobel*.
  - Klaim asuransi dengan bukti berupa foto, NDVI, dan cuaca.
- **Pusat:** dasbor agregat per kecamatan, kelompok kecil (< 10) disembunyikan, ekspor laporan tanpa nama, jejak audit (waktu, pelaku, aksi, objek).

---

## 6. Arsitektur teknis

```
 ┌───────────────────────────┐      ┌──────────────────────────────────┐
 │ Flutter (Dart)            │      │ Supabase                         │
 │  • Android: petani,       │◄────►│  • Auth: login nomor HP (OTP)    │
 │    petugas (offline-first)│ HTTPS│  • PostgreSQL + Row Level Security│
 │  • Web: portal mitra,     │      │  • Storage: foto (bucket privat) │
 │    agronom, koperasi,     │      │  • Edge Functions (TypeScript):  │
 │    pusat                  │      │    pengingat WhatsApp, webhook   │
 │  • DB lokal + antrean     │      │    mitra, panggilan AI           │
 │    sinkron                │      │  • Cron: pengingat & rekap       │
 └───────────────────────────┘      └──────────────┬───────────────────┘
                                                   │
                     ┌─────────────────────────────┼──────────────────────┐
                     ▼                             ▼                      ▼
            WhatsApp Business API        Mitra berizin (bank,     Layanan AI (LLM +
            / SMS (OTP & pengingat)      pembayaran, asuransi,    konten tinjauan
                                         pembeli)                 agronom); nanti model
                                                                  foto (Python)
```

| Lapisan | Teknologi | Catatan |
|---|---|---|
| Aplikasi | **Flutter / Dart** | Satu kode untuk Android dan web. Layar petani berbentuk kolom HP, portal memakai sidebar. |
| Data | **PostgreSQL (Supabase)** | Semua aturan akses ditulis sebagai **RLS** di database, bukan hanya di aplikasi. |
| Login | **Supabase Auth** (nomor HP + OTP) | OTP dikirim lewat SMS/WhatsApp. |
| Berkas | **Supabase Storage** | Bucket privat. Foto diakses lewat URL bertanda tangan berumur pendek. |
| Fungsi server | **TypeScript (Edge Functions)** | Pengingat WhatsApp, webhook mitra, pemanggilan AI. Kunci rahasia hanya disimpan di server. |
| AI teks | **[Usulan]** LLM dengan *retrieval* dari konten yang sudah ditinjau agronom | Wajib menyertakan sumber. Kalau tidak yakin, buat rujukan ke agronom. |
| AI foto | **Python** (tahap berikutnya) | Dilatih dari kasus yang petaninya setuju (tanpa nama dan lokasi persis), dikerjakan ahli data/AI. |
| Kode | **Git + GitHub** | Setiap perubahan dari Claude Code masuk lewat Pull Request dan diperiksa pengawas. |

### 6.1 Offline dan sinkronisasi **[Usulan]**
- Aplikasi Android menyimpan data di **SQLite lokal** (misalnya paket `drift`). Setiap perubahan masuk ke tabel *antrean keluar* (outbox).
- Setiap baris memakai **UUID yang dibuat di HP**, jadi bisa dibuat saat offline tanpa bentrok.
- Saat ada sinyal, antrean dikirim berurutan. Server menolak kiriman ganda memakai `client_op_id` yang unik (idempoten).
- **Data keuangan dan riwayat hanya ditambah, tidak diubah** (buku kas, tindakan, verifikasi). Karena itu tidak ada konflik "siapa yang menang". Data profil dan petak memakai aturan *perubahan terakhir menang*, ditambah jejak audit.
- Foto disimpan dulu di HP, lalu diunggah belakangan. Kalau memori penuh, foto hanya disimpan sementara dan pengguna diberi peringatan (sudah ada di prototipe).
- Konten bacaan (info tanaman, video pelajaran, prakiraan cuaca terakhir) disimpan di HP untuk dibaca offline.

---

## 7. Model data (garis besar) **[Usulan]**

Semua tabel punya `id uuid`, `created_at`, `created_by`, dan `country` ('id' / 'kh').

| Tabel | Kolom penting | Catatan |
|---|---|---|
| `profiles` | user_id, peran, nama, hp, nomor_anggota, kode_wilayah, status_verifikasi | NIK *opsional* dan dienkripsi kalau diisi |
| `wilayah` | kode, nama, tingkat, induk | Kode wilayah resmi per negara |
| `petugas_wilayah` | user_id, kode_wilayah | Dasar RLS petugas |
| `organisasi` / `anggota_organisasi` | jenis (koperasi/toko/pembeli/bank/asuransi), user_id, peran_di_org | Dasar RLS portal mitra |
| `petak` | petani_id, nama, luas_ha, status_lahan (milik/sewa), batas_gps (geometry), status | `batas_gps` hanya bisa dibaca pemilik & petugas wilayahnya |
| `musim` | petak_id, tanaman, tgl_tanam, umur_hari, target_kg, harga_rencana, ditutup_at | |
| `tugas_musim` | musim_id, tanggal, uraian, selesai_at | |
| `uji_tanah` | petak_id, tgl_sampel, kedalaman, lab, parameter, nilai, satuan, metode | Metode dan satuan wajib diisi |
| `rencana_pupuk` | musim_id, tahap, pupuk, jumlah, tanggal, dasar_uji_id | Bedakan P dan P₂O₅ (P = P₂O₅ × 0,436) |
| `buku_kas` | musim_id, tanggal, jenis, uraian, arah (masuk/keluar), jumlah `numeric(14,2)`, membalik_id | **Hanya tambah.** Koreksi = baris pembalik |
| `penjualan` | musim_id, tanggal, pembeli, berat_kg, harga_kg, potongan, diterima | |
| `gangguan` | petak_id, jenis, gejala, status, izin_latih_ai | |
| `gangguan_foto` | gangguan_id, path_storage | |
| `diagnosis` | gangguan_id, sumber (ai/agronom), hasil, yakin, agronom_id | |
| `tindakan` / `hasil_tindakan` | gangguan_id, uraian, bahan_aktif, biaya, kondisi | |
| `catatan_mingguan` | musim_id, minggu_ke, kondisi, tinggi_cm, panen_kg, kegiatan[], foto | |
| `persetujuan` | petani_id, tujuan, penerima_org_id, versi_kebijakan, diberi_at, dicabut_at | **Sumber kebenaran untuk berbagi data** |
| `peringatan_wilayah` | jenis, kode_wilayah, radius, dibuat_oleh | Tanpa id petani |
| `produk` / `stok` / `pesanan` | toko_id, harga_dikunci, status | Stok dikunci di transaksi DB |
| `permintaan_beli` / `kontrak` / `lot` | pembeli_id, kelas, harga, qr, berat, bukti_foto | |
| `batch_kolektif` / `batch_anggota` | koperasi_id, komitmen_kg, serah_kg, fee | Ada pemeriksaan: jumlah pembagian = total batch |
| `rapat` / `keputusan` | koperasi_id, kuorum, hasil_suara, notulen | Revisi tercatat |
| `uji_lapang` / `uji_data` | protokol_versi, sponsor, perlakuan, ulangan | `uji_data` hanya tambah |
| `kejadian_mitra` | sumber, id_eksternal (unik), jenis, payload, hasil | Rekonsiliasi idempoten |
| `audit_log` | waktu, pelaku, aksi, objek, detail | Hanya tambah, ditulis otomatis oleh *trigger* |

---

## 8. Aturan akses data (RLS)

Ini bagian **terpenting untuk keamanan**. Aturan wajib ada di database, karena aplikasi bisa diakali.

| Data | Petani | Petugas | Agronom | Koperasi | Toko | Pembeli | Bank/Asuransi | Pusat |
|---|---|---|---|---|---|---|---|---|
| Profil & HP | milik sendiri | wilayah tugas | – | anggotanya (tanpa HP) | – | – | jika setuju | – |
| Petak & GPS | milik sendiri | wilayah tugas | jika setuju "saran agronom" | luas saja | – | **tidak pernah** | luas, jika setuju | agregat |
| Buku kas & penjualan | milik sendiri | – | – | – | – | – | ringkasan, jika setuju | agregat |
| Gangguan & foto | milik sendiri | wilayah tugas | kasus yang dirujuk | – | – | – | bukti klaim, jika setuju | agregat |
| Pesanan input | milik sendiri | – | – | – | tokonya | – | – | agregat |
| Kontrak / lot | milik sendiri | – | – | batch koperasinya | – | kontraknya (tanpa lokasi) | – | agregat |
| Audit log | – | – | – | – | – | – | – | baca saja |

Contoh pola RLS (Supabase/PostgreSQL):

```sql
alter table petak enable row level security;

-- Petani hanya melihat petaknya sendiri
create policy petak_pemilik on petak for select
  using (petani_id = (select auth.uid()));

-- Petugas hanya melihat petak di wilayah tugasnya
create policy petak_petugas on petak for select
  using (exists (
    select 1 from petugas_wilayah pw
    where pw.user_id = (select auth.uid())
      and petak.kode_wilayah like pw.kode_wilayah || '%'
  ));

-- Mitra hanya bisa membaca jika ada persetujuan aktif untuk tujuan itu
create policy petak_agronom on petak for select
  using (exists (
    select 1 from persetujuan p
    join anggota_organisasi ao on ao.org_id = p.penerima_org_id
    where p.petani_id = petak.petani_id
      and p.tujuan = 'agr'
      and p.dicabut_at is null
      and ao.user_id = (select auth.uid())
  ));
```

**Aturan tambahan:**
- Kolom sensitif (GPS, HP, NIK) dibuka lewat *view* terpisah atau fungsi `security definer` yang sudah diperiksa, bukan langsung dari tabel.
- Kunci `service_role` **tidak boleh** ada di aplikasi Flutter. Kunci ini hanya dipakai di Edge Functions.
- Setiap tabel baru **wajib** `enable row level security` sebelum digabung.
- Wajib ada **tes RLS otomatis**: login sebagai petani A, lalu coba baca data petani B. Hasilnya harus kosong.

---

## 9. Keamanan dan perlindungan data pribadi

- **Indonesia:** ikuti UU No. 27 Tahun 2022 tentang Pelindungan Data Pribadi, yaitu dasar persetujuan, hak akses, hak koreksi, hak hapus, dan pemberitahuan kebocoran.
- **Kamboja:** aturan setempat perlu dicek sebelum uji coba di sana.
- **Data sensitif:** NIK, nomor HP, dan titik lokasi lahan. Ketiganya dienkripsi saat disimpan (bawaan Supabase) dan dibatasi RLS. NIK dienkripsi lagi di tingkat kolom.
- **Persetujuan:** setiap persetujuan punya versi (contoh: *Kebijakan v1.0*). Mencabut persetujuan langsung menghentikan akses, dan pencabutan tercatat di audit.
- **Hak petani:** "Unduh semua data saya" dan permintaan hapus data.
- **Foto:** data EXIF (termasuk GPS) dihapus sebelum foto dipakai untuk melatih AI atau dibagikan.
- **Peringatan wilayah dan laporan pusat:** tanpa nama, tanpa lokasi persis, dan kelompok kecil (< 10) disembunyikan.
- **Komunitas:** dimoderasi, ada tombol "Laporkan", pesan pribadi hanya kalau kedua pihak setuju.
- **Audit:** catat verifikasi, ekspor, pemberian dan pencabutan persetujuan, serta akses mitra.

---

## 10. Integrasi mitra

| Mitra | Arah | Aturan |
|---|---|---|
| WhatsApp / SMS | keluar | OTP dan pengingat tugas (Edge Function + cron). Pesan tidak boleh memuat data sensitif. |
| Bank | keluar/masuk | Hanya data yang disetujui. Hasil keputusan masuk lewat webhook. Mulai dari **sandbox**. |
| Pembayaran | masuk | Webhook bertanda tangan. `id_eksternal` unik supaya kejadian ganda diabaikan. Status hanya berubah dari konfirmasi resmi. |
| Asuransi | keluar/masuk | Aplikasi hanya meneruskan bukti. Keputusan dibuat perusahaan asuransi. |
| Cuaca / satelit | masuk | Simpan sumber dan jam terbit data. Citra berawan > 40% disaring. |

---

## 11. Tahapan pengembangan **[Usulan]**

| Tahap | Isi | Tujuan |
|---|---|---|
| **1 — Inti buku tani** | Pilih negara & bahasa, login OTP, daftar (termasuk dibantu kader), petak, musim & tugas, Usaha tani (biaya, penjualan, untung), info tanaman & hama (offline), persetujuan data, audit dasar | Uji coba di Kemlagi dengan petani dan kader |
| **2 — Lapangan & AI** | Aplikasi petugas (verifikasi, GPS), catatan gangguan + foto, AI Tani + rujukan agronom, portal agronom, peringatan wilayah, perjalanan tanam, cuaca, pengingat WhatsApp | |
| **3 — Rumah dagang** | Toko input & pesanan, pasar panen & kontrak, koperasi (anggota, rapat, batch), logistik, jasa, komunitas | |
| **4 — Mitra keuangan & riset** | Bank, pembayaran, asuransi (sandbox dulu, baru produksi), NDVI, uji lapang, dasbor pusat, model AI foto (Python) | Butuh mitra berizin |

---

## 12. Tim dan cara kerja

- **Penulis kode:** Claude Code.
- **Pengawas:** satu programmer **paruh waktu**. Tugasnya memeriksa, menyetujui, dan menjaga keamanan, bukan menulis semua kode.

### 12.1 Keahlian pengawas
| Prioritas | Keahlian |
|---|---|
| Wajib 1 | **Dart + Flutter**, karena sebagian besar kode ditulis dengan ini |
| Wajib 2 | **SQL / PostgreSQL, terutama Row Level Security**, karena mengatur siapa boleh melihat data siapa |
| Wajib 3 | **Supabase**: login nomor HP, Storage, Edge Functions, pengaturan server |
| Sebaiknya | TypeScript (Edge Functions), Git & GitHub (review PR), dasar keamanan aplikasi dan pelindungan data pribadi |
| Belum perlu | Python, untuk melatih AI foto. Nanti bisa dikerjakan ahli data/AI. |

- Programmer Java, Kotlin, atau JavaScript biasanya cepat belajar Dart. Tetapi lebih baik cari yang **sudah pernah merilis aplikasi Flutter**.
- Programmer yang hanya menguasai C++, PHP, atau .NET kurang cocok sebagai pengawas utama.

### 12.2 Pertanyaan wawancara
1. "Pernah membuat aplikasi Flutter yang sudah dipakai orang? Boleh lihat contohnya?"
2. "Pernah memakai Supabase atau PostgreSQL? Bagaimana cara Anda memastikan petani A tidak bisa melihat data petani B?" Jawaban yang baik menyebut **Row Level Security**.
3. "Bagaimana cara membuat aplikasi tetap bisa mencatat saat tidak ada sinyal, lalu menyinkronkan datanya nanti?"
4. "Pernah memeriksa kode yang ditulis AI? Apa yang biasanya Anda cek?"

### 12.3 Alur kerja
1. Pemilik produk menulis kebutuhan dalam bahasa sehari-hari, merujuk ke dokumen ini.
2. Claude Code membuat perubahan di *branch* terpisah, lalu membuka Pull Request di GitHub.
3. Pengawas memeriksa PR memakai daftar periksa di bawah, lalu menyetujui atau meminta perbaikan.
4. Perubahan digabung, lalu diuji di HP sungguhan (termasuk mode pesawat/offline).

### 12.4 Daftar periksa review PR
- [ ] Tabel baru sudah `enable row level security` dan punya policy yang benar.
- [ ] Tes RLS "petani A tidak bisa baca data petani B" lulus.
- [ ] Tidak ada kunci rahasia (`service_role`, token WhatsApp/mitra) di kode Flutter atau di repo.
- [ ] GPS, HP, dan NIK tidak bocor ke layar, log, atau pesan WhatsApp.
- [ ] Uang memakai `numeric` atau bilangan bulat, bukan `double`.
- [ ] Data riwayat (buku kas, tindakan, uji lapang) tidak bisa di-*update* atau dihapus, hanya ditambah.
- [ ] Fitur tetap jalan saat offline dan tidak membuat data ganda saat sinkron.
- [ ] Jawaban AI menyertakan sumber dan punya jalur "teruskan ke agronom".
- [ ] Teks baru tersedia dalam id/en/km. Teks Khmer ditandai "perlu tinjau".
- [ ] Aksi penting tercatat di `audit_log`.

---

## 13. Hal yang belum diputuskan

1. Kadar P₂O₅ resmi PrimePhos. Dosis dan pembanding harga bergantung pada angka ini.
2. Lokasi uji coba di Kamboja dan daftar wilayah resminya.
3. Peninjau bahasa Khmer (penutur asli).
4. Mitra berizin untuk bank, pembayaran, dan asuransi.
5. Penyedia AI teks, serta siapa agronom yang meninjau konten dan menjawab rujukan.
6. Sumber data cuaca, satelit, dan harga pasar.
7. Kebijakan privasi v1.0 (teks resmi) dan penanggung jawab pelindungan data.
8. Penyedia WhatsApp Business API / SMS untuk OTP.
9. Besaran fee koperasi (2%) dan iuran dana stabilisasi (1%). Keduanya masih angka contoh dan perlu keputusan rapat anggota.
