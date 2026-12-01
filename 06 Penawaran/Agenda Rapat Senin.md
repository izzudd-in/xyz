# Agenda Rapat dengan Owner — Selasa, 1 Desember 2026 (malam)

> [!note] Diundur dari Senin 30 Nov. Semua pertanyaan yang belum terjawab: [[00 Pertanyaan Terbuka]].

> [!info] Pratinjau untuk owner (tanpa pertanyaan, hanya pemahaman prototipe): [[PrimePhos Tani - Pemahaman Prototipe.pdf]]
> Sumbernya ada di `sumber pdf/Pemahaman Prototipe.html`. Kalau isinya diubah, cetak ulang PDF-nya.

## Tujuan rapat
1. Menyepakati **scope fase 1**: apa yang dikerjakan dan apa yang ditunda.
2. Menjawab pertanyaan yang menentukan rancangan.
3. Menyepakati jadwal, ketergantungan dari owner, dan cara kerja.
4. Kalau sudah siap, menyampaikan penawaran harga.

## Urutan bahasan (usulan)
| # | Topik | Bahan | Waktu |
|---|---|---|---|
| 1 | Pemahaman produk & tujuan uji coba | [[00 Beranda]] | 10' |
| 2 | Scope fase 1 vs yang ditunda; perbedaan dengan tahap di dokumen owner | [[00 Beranda]] (tabel modul) | 20' |
| 3 | Alur utama: daftar → petak → verifikasi → rekomendasi → beli → AI | [[Alur Utama Fase 1]] | 15' |
| 4 | E-commerce: model penjual, pembayaran, ambil/antar | [[M16 Pasar Input (E-commerce)]], [[M14 Pembayaran Digital]] | 15' |
| 5 | AI & rekomendasi fosfat: materi, kadar P₂O₅, agronom | [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]], [[M04 Asisten AI]] | 20' |
| 6 | Ketergantungan dari owner & akun-akun | [[Celah Prototipe Owner]] | 10' |
| 7 | Jadwal, tim, harga, termin | [[Jadwal 8 Minggu]], [[Draf Penawaran Fase 1]] | 20' |

## Disampaikan di awal rapat
> [!warning] Dua hal yang perlu diketahui owner
> 1. Jawaban di vault ini ditulis **PM, bukan owner**. Semua di bawah adalah usulan yang perlu owner setujui atau koreksi.
> 2. Prototipe HTML hanya dipakai sebagai **acuan konsep dan alur**. Aplikasi, web admin, dan server dibangun baru, dan rancangannya bisa berbeda dari prototipe.

## Daftar konfirmasi owner (hasil analisis jawaban PM, 30 Nov)
Isi hasilnya di baris **Konfirmasi:** atau **Jawab:** di catatan masing-masing.

### A. Penentu rancangan — wajib dijawab di rapat ini
| # | Q-id | Yang ditanyakan | Usulan yang dibawa |
|---|---|---|---|
| 1 | [[M04 Asisten AI\|Q-M04-6]] | "AI" fase 1 berupa **rekomendasi dosis** dari tabel + data wilayah, tanpa chat? Model AI milik MGI dilatih di fase 2+ dari data uji coba | Ya |
| 2 | [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)\|Q-M06-6]] | Prinsip no. 8 owner (bebas merek, pembanding SP-36) vs **tidak menyarankan produk lain** | Tanpa pembanding di fase 1 |
| 3 | [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)\|Q-M06-1]] | Kadar P₂O₅ PrimePhos dari lab: kapan? (PrimePhos bukan 100% P) | Paling lambat 24 Des |
| 4 | [[M04 Asisten AI\|Q-M04-1]], [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)\|Q-M06-2]] | Agronom: siapa, mulai kapan, siapa yang membayar. Tabel dosis dari acuan Kementan per kecamatan | 1 agronom lokal, tabel siap 24 Des |
| 5 | [[M03 Musim Tanam\|Q-M03-1]] | 4 komoditas fase 1 | Padi, jagung, tebu, cabai |
| 6 | [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)\|Q-M06-3]] | Hanya P, atau N & K juga ditampilkan sebagai angka acuan tanpa merek? | P dihitung, N & K sebagai info |
| 7 | [[M16 Pasar Input (E-commerce)\|Q-M16-7]], [[M16 Pasar Input (E-commerce)\|Q-M16-3]] | Barang diambil/dikirim dari mana? Desa yang dilayani, tarif ongkir, siapa yang mengantar | Titik ambil jelas + ongkir per desa/zona |
| 8 | [[M14 Pembayaran Digital\|Q-M14-1]] | Bayar online lewat payment gateway, ditambah tunai saat ambil/antar? | Online + tunai |
| 9 | [[U01 Web Admin & Back-office\|Q-U01-3]] | Siapa yang menjalankan operasional harian (pesanan, barang, eskalasi)? | Staf MGI, developer di sisi teknis |
| 10 | [[M07 Kesuburan Tanah\|Q-M07-1]], [[M07 Kesuburan Tanah\|Q-M07-3]] | Data tanah per wilayah (petani tidak uji tanah). Petugas mengambil sampel per desa dan mencatat hasil panen | Ya |
| 11 | [[Celah Prototipe Owner\|Q-CL-3]] | Kapan petani Kemlagi mulai olah tanah & tanam musim berikutnya? | Untuk mencocokkan jadwal rilis |

### B. Konfirmasi cepat — PM sudah punya jawaban, owner cukup setuju atau tidak
| Q-id | Jawaban sementara PM |
|---|---|
| Q-M01-1 | Fase 1 hanya Kab. Mojokerto, bahasa Indonesia |
| Q-M01-2, Q-M22-2 | 1 nomor HP = 1 akun, tanpa NIK/KTP. Petani tidak wajib terverifikasi |
| Q-M01-3 | Setiap petani punya akun sendiri, boleh memakai HP keluarga (ada isian "HP milik siapa") |
| Q-M01-5 | Kebijakan privasi & syarat layanan disusun developer, **disetujui MGI** paling lambat 15 Jan |
| Q-M02-1, Q-M02-2 | Status lahan: milik & sewa. Tanpa foto dokumen lahan |
| Q-M02-3 | Klaim diputuskan petugas. Pemilik + penyewa pada satu petak bukan konflik |
| Q-M04-3, Q-M04-5 | AI hanya soal pupuk & nutrisi, teks saja |
| Q-M06-4, Q-M06-5 | Tidak menyarankan pupuk lain. Rekomendasi berlabel *perkiraan*, hanya untuk wilayah yang tabelnya ada |
| Q-M11-1 | Pembukuan tani ditunda ke fase berikutnya |
| Q-M14-2, Q-M16-1 | Model A: MGI penjual tunggal, uang ke rekening MGI |
| Q-M16-2 | Hanya PrimePhos, beberapa kemasan (20/50 kg?) |
| Q-M16-4, Q-M16-5, Q-M16-6 | Tanpa retur (batal oleh admin + refund manual). Harga kelompok ditunda. Produk subsidi tidak dijual |
| Q-U01-1, Q-U01-2 | Developer memegang super admin. Admin operasional boleh melihat data per petani, dengan audit |
| Q-U02-1, Q-U02-2, Q-U02-3 | Developer membuat akun atas nama MGI. Android saja. Aplikasi ringan untuk HP biasa |
| Q-M25-1 | Angka dasbor default (lihat [[M25 Dasbor Pusat]]) |
| Q-U02-4 | PM menjadi PIC IT MGI dan mendaftarkan semua akun. Dokumen badan usaha dari owner |
| Q-CL-1 | PM mengoordinasi item penghambat. Isinya tetap dari lab, agronom, dan direksi MGI |
| Q-CL-2 | CS awal: tim MGI + PM + kenalan petani, nanti merekrut CS. Nomor WhatsApp atas nama MGI |
| Q-BY-2 | Uji coba hingga 100 petani |
| Q-BY-5 | Termin 30/40/30, garansi 1 bulan gratis |
| — | Teknologi: web admin Next.js, app dan server ditentukan developer. Dokumen owner §6 menyebut Flutter + Supabase "sudah disepakati", jadi perlu persetujuan owner |

### C. Data & dokumen yang diminta dari owner
| Apa | Untuk | Paling lambat |
|---|---|---|
| Dokumen badan usaha + persetujuan PM mendaftar atas nama MGI (Q-U02-4) | Play Console, payment gateway, domain, email | Minggu 0 (4 Des) |
| Data petugas: nama, desa tugas, status, HP (Q-M22-1) | M22 | 18 Des |
| Kemasan, berat, harga, nomor pendaftaran PrimePhos (Q-M16-2) | M16, M06 | 18 Des |
| Alamat titik ambil, desa yang diantar, tarif (Q-M16-7, Q-M16-3) | M16 | 18 Des |
| Materi PrimePhos yang ada: brosur, hasil uji lapang (Q-M04-2) | M04, M06 | 18 Des |
| Hasil lab kadar P₂O₅ (Q-M06-1) + tabel dosis dari agronom (Q-M06-2) | M06 | 24 Des |
| Target petani & petak per desa (Q-M22-4) | M22, M25 | Sebelum UAT (12 Jan) |
| Lab/alat uji tanah yang dipakai (Q-M07-2) dan siapa yang memutuskan eskalasi (Q-M22-3) | M07, M22 | Sebelum UAT |

## Semua pertanyaan untuk owner (otomatis dari seluruh vault)
```query
/\[!(question|todo)\].*(untuk|konfirmasi): owner/ -file:CLAUDE
```

## Catatan rapat
- 
