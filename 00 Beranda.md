# PrimePhos Tani — Rancangan Fase 1

> [!abstract] Ruang kerja perencanaan fase 1 (±2 bulan). Layanan digital keanggotaan petani di bawah **PT baru** (bukan PT MGI). Nama PT dan nama aplikasi menyusul, "PrimePhos Tani" adalah nama kerja.
> **Dokumen untuk owner (2 Des):** [[Rincian Fase 1 untuk Owner]] · PDF: [[PrimePhos Tani - Rincian Fase 1.pdf]]
> Bahan rapat 1 Des (sudah lewat, sebagian isinya berubah): [[Ringkasan Rancangan Fase 1]]
> Pertanyaan yang belum terjawab, dalam satu halaman: [[00 Pertanyaan Terbuka]]

## Ringkasan
- Owner merancang **25 modul (M01–M25)** dan **8 peran pengguna** ([[RANCANGAN_PrimePhos_Tani|dokumen owner]], [prototipe HTML](<file:///D:/xyz/01 Sumber Owner/edisi 2 PrimePhos_Tani_Prototype.html>)).
- Usulan fase 1: **10 modul owner** (5 di antaranya hanya sebagian) + **2 modul usulan baru** ([[U01 Web Admin & Back-office]], [[U02 Fondasi Teknis & Rilis]]). 15 modul lain ditunda.
- Estimasi fase 1 **±70 hari-orang** (±52 bangun + ±18 uji & rilis). Jadwal: persiapan 1–19 Des, pengerjaan penuh 21 Des – 19 Feb, **rilis uji coba 22 Feb 2027**. Harga borongan **Rp 30–50 juta**. Lihat [[Estimasi & Harga]] dan [[Jadwal Fase 1]].
- Penghambat dari sisi owner: **kadar P₂O₅ resmi**, **tabel dosis dari agronom**, dan **data uji coba PrimePhos** yang sudah ada. Lihat [[Celah Prototipe Owner]].

## Pembagian layanan (usulan)
| Layanan | Platform | Pengguna |
|---|---|---|
| App Android **PrimePhos Tani** | React Native / Expo (Q-PL-2 ✅) | Petani, ditambah mode petugas/kader (muncul sesuai peran akun) |
| **Web Admin** | Next.js (Q-PL-1 ✅) | Admin operasional MGI, agronom, manajemen, (kios mitra) |
| **Server** | VPS di Indonesia: backend TypeScript + PostgreSQL/PostGIS (Q-PL-3 ✅) | — |

Detail: [[Pembagian Platform]] · gambar: [[Peta Platform.canvas|Peta Platform]] · alur: [[Alur Utama Fase 1]]

## Peta modul
Kolom diambil dari properti tiap catatan di `02 Modul`. Ubah properti di catatannya, tabel ini ikut berubah.

![[Peta Modul.base]]

## Urutan baca yang disarankan
1. [[Rincian Fase 1 untuk Owner]] — dokumen owner terbaru (2 Des)
2. [[Alur Utama Fase 1]] — gambaran besar
3. Modul inti: [[M01 Identitas & Akun Petani]] → [[M02 Manajemen Lahan]] → [[M22 Manajemen Jaringan (Petugas & Verifikasi)]] → [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] → [[M04 Asisten AI]] → [[M16 Pasar Input (E-commerce)]]
4. [[Celah Prototipe Owner]] dan [[Ide Fitur Lanjutan]]
5. [[Jadwal Fase 1]] dan [[Estimasi & Harga]]
6. [[Draf Penawaran Fase 1]]

## Pertanyaan yang belum dijawab
Jawab langsung di file masing-masing, pada baris **Jawab:**. Jawaban PM yang masih perlu dikonfirmasi owner menjadi `[!todo]`. Setelah dikonfirmasi, pertanyaan berubah menjadi ✅ dan hilang dari daftar ini. Daftar yang sudah dikelompokkan untuk rapat ada di [[Agenda Rapat Senin]].

### Untuk Anda (PM / developer)
```query
/\[!(question|todo)\].*(untuk|konfirmasi): Anda/ -file:CLAUDE
```

### Untuk dibawa ke owner
```query
/\[!(question|todo)\].*(untuk|konfirmasi): owner/ -file:CLAUDE
```
