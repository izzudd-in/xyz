# Jadwal Fase 1

> [!note] Dasar: Q-BY-6 ✅. Pada 1–19 Des tim masih terbagi dengan kuliah, jadi masa itu dipakai untuk **persiapan**. Pengerjaan penuh **2 bulan: 21 Des 2026 – 19 Feb 2027**. Pembangunan di minggu 3–5 memakai dua jalur paralel, jadi butuh 2 developer penuh waktu. Tanggal menunggu persetujuan owner (Q-JD-1). Kapasitas: [[Estimasi & Harga]] bagian 2.

```mermaid
gantt
  title Fase 1 PrimePhos Tani
  dateFormat YYYY-MM-DD
  axisFormat %d %b
  excludes weekends, 2026-12-25, 2027-01-01

  section Persiapan (kapasitas terbatas)
  Rapat & kesepakatan scope              :milestone, m0, 2026-12-01, 0d
  Akun atas nama MGI (VPS, domain, Play Console, payment gateway, OTP) :p1, 2026-12-02, 10d
  Desain tampilan (desainer)             :p2, 2026-12-07, 10d
  Fondasi awal (repo, VPS, database)     :p3, 2026-12-07, 10d

  section Bulan 1 · Bangun
  Fondasi teknis + kerangka web admin    :b1, 2026-12-21, 8d
  Akun, lahan & tanaman                  :b2, after b1, 5d
  Verifikasi petugas (offline, GPS)      :b3, after b2, 5d
  Toko + pembayaran                      :b4, after b2, 5d
  Rekomendasi PrimePhos + data tanah     :b5, after b3, 5d
  Dasbor, audit, tinjauan agronom        :b6, after b4, 5d
  Demo prototipe ke owner                :milestone, m1, 2027-01-25, 0d

  section Bulan 2 · Uji & revisi
  QA internal + uji kualitas rekomendasi :q1, 2027-01-25, 5d
  UAT lapangan di Kemlagi                :q2, after q1, 5d
  Revisi hasil UAT                       :q3, after q2, 5d
  Uji tertutup Google Play + serah terima :q4, after q3, 5d
  Rilis uji coba                         :milestone, m2, 2027-02-22, 0d

  section Dari owner
  Dokumen badan usaha                    :crit, o0, 2026-12-02, 5d
  Data produk, titik ambil, petugas, data uji coba :crit, o1, 2026-12-02, 13d
  Kadar P2O5 + tabel dosis agronom       :crit, o2, 2026-12-07, 2027-01-08
  Petugas, petani & HP uji siap          :o4, 2027-01-25, 5d
  Persetujuan kebijakan privasi          :o3, 2027-01-11, 2027-02-05
```

## Tonggak
| Tanggal | Tonggak |
|---|---|
| 1 Des 2026 | Rapat: kesepakatan scope & harga. Termin 1 setelah tanda tangan |
| 1–19 Des | Persiapan: akun atas nama MGI, data dari owner, desain tampilan, fondasi awal |
| 21 Des | Pengerjaan penuh dimulai |
| 25 Jan 2027 | **Demo prototipe** app & web admin ke owner (termin 2) |
| 1–5 Feb | Uji pengguna di lapangan bersama petani & petugas |
| 22 Feb 2027 | **Rilis uji coba** (termin 3). Garansi sampai ±22 Mar |

Libur yang sudah dihitung: 25 Des dan 1 Jan. Cuti bersama lain belum (cek ulang).
Musim: kalau olah tanah musim berikutnya di Kemlagi jatuh sekitar Maret, rilis 22 Feb masih sempat dipakai untuk rekomendasi pupuk dasar (Q-CL-3).

## Pertanyaan
> [!question] Q-JD-1 · untuk: owner
> Setuju jadwal ini: persiapan 1–19 Des, pengerjaan penuh mulai **21 Des**, demo prototipe **25 Jan**, rilis uji coba **22 Feb 2027**? Atau owner punya tanggal target lain?
> **Jawab:**

> [!question] Q-JD-2 · untuk: owner
> Owner bisa hadir untuk **demo 25 Jan** dan memberi masukan dalam 2–3 hari kerja? Masukan yang terlambat menggeser jadwal revisi.
> **Jawab:**
