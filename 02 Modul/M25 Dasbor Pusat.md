---
fase: Fase 1 (sebagian)
prioritas: pendukung
platform: [web-admin]
status: perlu-jawab
estimasi_hari: 2
tahap_owner: "4"
---
# M25 Dasbor Pusat & Audit

## Yang sudah ada di prototipe owner
- Dasbor Kab. Mojokerto: petani terverifikasi, lahan terpetakan, kecamatan aktif, kelengkapan data. Ditampilkan per kecamatan, kelompok < 10 orang disembunyikan.
- Ekspor laporan tanpa nama (tercatat di audit).
- Jejak audit: waktu, pelaku, aksi, objek.

## Usulan isi fase 1 (di dalam web admin)
| Fitur | Catatan |
|---|---|
| Angka ringkas uji coba | Dipakai admin MGI (Q-M25-1). Usulan angka ada di Q-M25-1 |
| Jejak audit dasar | Verifikasi, perubahan peran, pemberian & pencabutan persetujuan, ekspor, akses data sensitif |

## Ditunda
Dasbor per kecamatan dengan penyembunyian kelompok kecil, ekspor laporan tanpa nama, data lintas negara.

## Celah yang belum dikonsep owner
- Prinsip owner no. 11: pusat **hanya melihat agregat**. Padahal di fase 1 harus ada orang MGI yang mengurus verifikasi, pesanan, dan rujukan, dan orang itu perlu melihat data per petani. Jadi perlu peran **admin operasional** yang boleh melihat data per petani, dengan setiap aksesnya tercatat di audit. Lihat [[U01 Web Admin & Back-office]].

## Pertanyaan
> [!todo] Q-M25-1 · konfirmasi: owner
> Angka apa yang paling ingin dilihat owner selama uji coba? Angka ini sekaligus menjadi **ukuran berhasil** fase 1.
> **Jawab PM:** nanti disesuaikan dengan apa saja yang sudah didevelop, sebenarnya bukan ownernya sih, tapi lebih tepatnya kayak dari admin companynya langsung
> **Analisis:** Pemakai dasbor: admin MGI. Usulan angka default dari fitur fase 1, cukup disetujui:
> 
> | Angka | Menjawab pertanyaan |
> |---|---|
> | Petani terdaftar & terverifikasi | Seberapa luas jangkauan uji coba? |
> | Petak & luas terdaftar / terpetakan | Seberapa lengkap data lahan? |
> | Rekomendasi dihitung | Apakah fitur inti dipakai? |
> | Pesanan, kg PrimePhos terjual, omzet | Hasil bisnis |
> | Rekomendasi → pesanan (%) | Apakah rekomendasi mendorong pembelian? |
> 
> Target angkanya diambil dari Q-M22-4.
> **Konfirmasi:**

## Terkait
[[U01 Web Admin & Back-office]]
