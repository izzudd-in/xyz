# Jadwal Fase 1

> [!note] Dasar: Q-BY-6 ✅, Q-JD-1 ✅, Q-JD-2 ✅. Mulai **7 Des 2026**. Sampai 19 Des tim masih terbagi dengan kuliah, jadi masa itu dipakai untuk **persiapan** dan **prototipe tampilan untuk diskusi publik** (pertengahan Des). Pengerjaan penuh **21 Des 2026 – 19 Feb 2027**. Pembangunan di minggu 3–5 memakai dua jalur paralel, jadi butuh 2 developer penuh waktu. Kapasitas: [[Estimasi & Harga]] bagian 2.

```mermaid
gantt
  title Fase 1 PrimePhos Tani
  dateFormat YYYY-MM-DD
  axisFormat %d %b
  excludes weekends, 2026-12-25, 2027-01-01

  section Persiapan (kapasitas terbatas)
  Mulai                                  :milestone, m0, 2026-12-07, 0d
  Akun atas nama PT baru (VPS, domain, payment gateway) :p1, 2026-12-07, 10d
  Prototipe tampilan app petani (desainer) :crit, p2, 2026-12-07, 6d
  Diskusi publik (tanggal menyusul)      :milestone, m3, 2026-12-15, 0d
  Desain tampilan lengkap (desainer)     :p4, after p2, 4d
  Fondasi awal (repo, VPS, database)     :p3, 2026-12-07, 10d

  section Bulan 1 · Bangun
  Fondasi teknis + kerangka web admin    :b1, 2026-12-21, 8d
  Akun, lahan & tanaman                  :b2, after b1, 5d
  Verifikasi petugas (offline, GPS)      :b3, after b2, 5d
  Toko + pembayaran                      :b4, after b2, 5d
  Rekomendasi PrimePhos + data tanah     :b5, after b3, 5d
  Dasbor, audit, menu agronom            :b6, after b4, 5d
  Demo prototipe ke owner                :milestone, m1, 2027-01-25, 0d

  section Bulan 2 · Uji & revisi
  QA internal + uji kualitas rekomendasi :q1, 2027-01-25, 5d
  UAT lapangan di Kemlagi                :q2, after q1, 5d
  Revisi hasil UAT                       :q3, after q2, 5d
  APK final + serah terima               :q4, after q3, 5d
  Rilis uji coba (APK lewat petugas)     :milestone, m2, 2027-02-22, 0d

  section Dari owner
  Nama PT & nama aplikasi, tanggal diskusi publik :crit, o5, 2026-12-07, 3d
  Data produk, gudang, petugas           :crit, o1, 2026-12-07, 2026-12-18
  Dokumen PT baru (payment gateway, domain) :crit, o0, 2026-12-07, 2027-01-08
  Rumus & takaran awal dari agronom      :crit, o2, 2026-12-21, 2027-01-22
  Petugas, petani & HP uji siap          :o4, 2027-01-25, 5d
  Persetujuan kebijakan privasi          :o3, 2027-01-11, 2027-02-05
```

## Tonggak
| Tanggal | Tonggak |
|---|---|
| 1 Des 2026 | Rapat dengan owner |
| 7 Des | **Mulai**. Kesepakatan & termin 1, akun atas nama PT baru, desain tampilan, fondasi awal |
| Pertengahan Des | **Diskusi publik**: prototipe tampilan app petani (tampilan & gambaran fitur, belum tersambung server). Tanggal & bentuk: Q-JD-3 |
| 21 Des | Pengerjaan penuh dimulai |
| 25 Jan 2027 | **Demo prototipe** app & web admin ke owner (termin 2) |
| 1–5 Feb | Uji pengguna di lapangan bersama petani & petugas |
| 22 Feb 2027 | **Rilis uji coba** sebagai APK (termin 3). Garansi sampai ±22 Mar |

Libur yang sudah dihitung: 25 Des dan 1 Jan. Cuti bersama lain belum (cek ulang).
Musim (Q-CL-3 ✅): sekarang masih masa tanam, olah tanah/tanam berikutnya sekitar **Januari atau Februari 2027**. Rilis 22 Feb bisa terlambat untuk pupuk dasar musim itu, jadi uji rekomendasi di lapangan mungkin baru terpakai di musim sesudahnya. Uji lapangan 1–5 Feb tetap bisa menguji pendaftaran, verifikasi, dan pemesanan.

## Pertanyaan
> [!success] Q-JD-1 · untuk: owner
> Setuju jadwal ini: persiapan 1–19 Des, pengerjaan penuh mulai **21 Des**, demo prototipe **25 Jan**, rilis uji coba **22 Feb 2027**? Atau owner punya tanggal target lain?
> **Jawab:** jadwal pertama dimulai tanggal 7 desember besok saja
> **Hasil:** Jadwal mulai **7 Des 2026**. Pengerjaan penuh tetap mulai 21 Des (kapasitas kuliah, Q-BY-6), demo 25 Jan, rilis uji coba 22 Feb 2027.

> [!success] Q-JD-2 · untuk: owner
> Owner bisa hadir untuk **demo 25 Jan** dan memberi masukan dalam 2–3 hari kerja? Masukan yang terlambat menggeser jadwal revisi.
> **Jawab:** iya nanti di pertengahan bulan desember akan ada diskusi publik dan prototipe desain aplikasi petaninya sudah ada, cukup frontendnya dan fitur gambaran umumnya saja
> **Hasil:** Tonggak baru: **diskusi publik pertengahan Des**. Prototipe tampilan aplikasi petani harus siap, cukup tampilan dan gambaran fitur. Tanggal dan bentuknya: Q-JD-3.

> [!question] Q-JD-3 · untuk: Anda
> Kapan tanggal pasti **diskusi publik** (tanyakan owner), dan prototipenya berbentuk apa: (a) desain klik (misalnya Figma) atau (b) aplikasi Expo dengan data contoh yang bisa dipasang di HP?
> Rekomendasi: (a), dikerjakan desainer mulai 7 Des, karena pengerjaan penuh baru 21 Des. Waktunya hanya ±1 minggu, jadi cukup layar utama petani: daftar, kartu anggota, lahan, rekomendasi, pesan.
> **Jawab:**
