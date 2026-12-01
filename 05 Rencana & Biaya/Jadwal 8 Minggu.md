# Jadwal 8 Minggu

> [!note] Asumsi: kesepakatan tercapai di rapat Selasa 1 Des, persiapan di minggu 0, pengerjaan mulai **Senin 7 Desember 2026** (Q-JD-1). Pembangunan di minggu 4 memakai dua jalur paralel (toko dan AI), jadi jadwal ini **butuh minimal 2 developer** penuh waktu (tim 2 orang sambil kuliah, lihat Q-BY-6). Lihat kapasitas di [[Estimasi & Harga]].

```mermaid
gantt
  title Fase 1 PrimePhos Tani
  dateFormat YYYY-MM-DD
  axisFormat %d %b
  excludes weekends, 2026-12-25, 2027-01-01

  section Persiapan
  Rapat & kesepakatan scope          :milestone, m0, 2026-12-01, 0d
  Akun-akun, Play Console, OTP       :p1, 2026-12-02, 3d

  section Bulan 1 · Bangun
  Fondasi teknis + kerangka admin    :b1, 2026-12-07, 5d
  Akun & lahan                       :b2, after b1, 5d
  Verifikasi petugas + uji tanah     :b3, after b2, 4d
  Toko + pembayaran                  :b4, after b3, 5d
  Kalkulator fosfat + AI             :b5, after b3, 5d
  Demo prototipe ke owner            :milestone, m1, 2027-01-05, 0d

  section Bulan 2 · Uji & revisi
  QA internal + uji kualitas AI      :q1, 2027-01-05, 5d
  UAT lapangan di Kemlagi            :q2, after q1, 5d
  Revisi hasil UAT                   :q3, after q2, 5d
  Uji tertutup Play Store + serah terima :q4, after q3, 5d
  Rilis uji coba                     :milestone, m2, 2027-02-02, 0d

  section Dari owner
  Kadar P2O5, tabel dosis, materi AI :crit, o1, 2026-12-07, 14d
  Kebijakan privasi & syarat layanan :o2, 2026-12-07, 2027-01-15
  Petugas, petani & HP uji siap      :o3, 2027-01-05, 5d
```

## Tonggak
| Minggu | Tanggal | Tonggak |
|---|---|---|
| 0 | 30 Nov – 4 Des | Kesepakatan scope & harga, akun-akun mulai diurus |
| 4 | 5 Jan 2027 | **Demo prototipe** aplikasi & web admin ke owner (termin 2) |
| 6 | 12–18 Jan | Uji pengguna di lapangan bersama petani & petugas |
| 8 | 2 Feb 2027 | **Rilis uji coba** (termin 3) |

## Pertanyaan
> [!question] Q-JD-1 · untuk: owner
> Tanggal mulai pengerjaan dan tanggal target rilis uji coba yang diinginkan owner?
> **Jawab:**

> [!question] Q-JD-2 · untuk: owner
> Owner bisa hadir untuk **demo akhir bulan 1** dan memberi masukan dalam 2–3 hari kerja? Masukan yang terlambat menggeser jadwal revisi.
> **Jawab:**
