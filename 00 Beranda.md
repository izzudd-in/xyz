# PrimePhos Tani — Rancangan Fase 1

> [!abstract] Ruang kerja perencanaan fase 1 (±2 bulan) untuk penawaran ke owner (PT Madura Guano Industri).
> Rapat berikutnya dengan owner: **Senin, 30 November 2026** → [[Agenda Rapat Senin]]

## Ringkasan
- Owner merancang **25 modul (M01–M25)** dan **8 peran pengguna** ([[RANCANGAN_PrimePhos_Tani|dokumen owner]], [prototipe HTML](<file:///D:/xyz/01 Sumber Owner/edisi 2 PrimePhos_Tani_Prototype.html>)).
- Usulan fase 1: **10 modul owner** (5 di antaranya hanya sebagian) + **2 modul usulan baru** ([[U01 Web Admin & Back-office]], [[U02 Fondasi Teknis & Rilis]]). 15 modul lain ditunda.
- Estimasi kasar pembangunan fase 1 **±52 hari kerja**, sedangkan bulan 1 hanya ±19 hari kerja per developer. Perlu diputuskan: tambah developer, geser sebagian ke bulan 2, atau potong scope. Lihat [[Estimasi & Harga]].
- Ada 3 penghambat dari sisi owner: **kadar P₂O₅ resmi**, **tabel dosis**, dan **materi AI dari agronom**. Lihat [[Celah Prototipe Owner]].

## Pembagian layanan (usulan)
| Layanan | Platform | Pengguna |
|---|---|---|
| App Android **PrimePhos Tani** | Flutter Android | Petani, ditambah mode petugas/kader (muncul sesuai peran akun) |
| **Web Admin** | Flutter Web atau Next.js (Q-PL-1) | Admin operasional MGI, agronom, manajemen, (kios mitra) |
| **Server** | Supabase | — |

Detail: [[Pembagian Platform]] · gambar: [[Peta Platform.canvas|Peta Platform]] · alur: [[Alur Utama Fase 1]]

## Peta modul
Kolom diambil dari properti tiap catatan di `02 Modul`. Ubah properti di catatannya, tabel ini ikut berubah.

![[Peta Modul.base]]

## Urutan baca yang disarankan
1. [[Alur Utama Fase 1]] — gambaran besar
2. Modul inti: [[M01 Identitas & Akun Petani]] → [[M02 Manajemen Lahan]] → [[M22 Manajemen Jaringan (Petugas & Verifikasi)]] → [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] → [[M04 Asisten AI]] → [[M16 Pasar Input (E-commerce)]]
3. [[Celah Prototipe Owner]] dan [[Ide Fitur Lanjutan]]
4. [[Jadwal 8 Minggu]] dan [[Estimasi & Harga]]
5. [[Draf Penawaran Fase 1]]

## Pertanyaan yang belum dijawab
Jawab langsung di file masing-masing, pada baris **Jawab:**. Setelah diproses, pertanyaan berubah menjadi ✅ dan hilang dari daftar ini.

### Untuk Anda (PM / developer)
```query
/\[!question\].*untuk: Anda/ -file:CLAUDE
```

### Untuk dibawa ke owner
```query
/\[!question\].*untuk: owner/ -file:CLAUDE
```
