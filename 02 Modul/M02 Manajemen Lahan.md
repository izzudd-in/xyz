---
fase: Fase 1
prioritas: inti
platform: [app-petani, app-petugas, web-admin]
status: perlu-jawab
estimasi_hari: 5
tahap_owner: "1"
---
# M02 Manajemen Lahan

Petani mencatat petak yang dimiliki atau digarap. Petak menjadi dasar verifikasi dan rekomendasi pupuk.

## Yang sudah ada di prototipe owner
- "Petak saya": daftar petak, total luas, status *Terverifikasi* atau *Menunggu kader*.
- Tambah petak. "Kader akan memetakan batas petak saat kunjungan."
- Detail petak: nama (mis. "Petak timur"), luas, tanaman + tanggal tanam + perkiraan panen, sketsa batas, status milik/sewa ("0,4 ha sewa").
- Dari detail petak ada pintasan ke uji tanah, rencana PrimePhos, perjalanan tanam, gangguan, dan NDVI.
- Titik GPS petak bersifat pribadi, tidak ditampilkan ke pihak lain.

## Usulan isi fase 1
| Fitur                        | Platform    | Catatan                                                                                                  |
| ---------------------------- | ----------- | -------------------------------------------------------------------------------------------------------- |
| Tambah/ubah petak            | App petani  | Nama, desa, perkiraan luas, status lahan, jenis lahan (sawah/tegal), pin lokasi kasar (opsional)         |
| Status petak                 | App + web   | Draf → Menunggu verifikasi → Terverifikasi / Perlu perbaikan / Eskalasi                                  |
| Batas petak (GPS)            | App petugas | Direkam saat verifikasi, luas dihitung otomatis. Lihat [[M22 Manajemen Jaringan (Petugas & Verifikasi)]] |
| Tanaman aktif per petak      | App petani  | Dari [[M03 Musim Tanam]] versi ringan                                                                    |
| Daftar & peta semua petak    | Web admin   | Filter per desa dan status                                                                               |
| Deteksi batas tumpang tindih | Server      | Usulan: beri tanda kalau batas dua petak saling menimpa                                                  |

## Ditunda
Sketsa batas oleh petani sendiri, NDVI ([[M09 Pantauan Satelit]]), perjalanan tanam, catatan gangguan.

## Celah yang belum dikonsep owner
- **Bukti kepemilikan/sewa.** Prototipe hanya memeriksa "petak ditemukan di lapangan" dan GPS, tanpa dokumen. Kalau nanti data lahan dipakai untuk kredit atau asuransi ([[M13 Pembiayaan Bank]], [[M15 Asuransi Pertanian]]), lembaganya biasanya meminta bukti.
- **Pemilik vs penggarap.** Banyak petak digarap orang lain (sewa, bagi hasil). Satu petak bisa diklaim dua akun. Siapa yang berhak mencatatnya?
- **Peta dasar** untuk petugas perlu citra satelit supaya pematang terlihat. Ada yang berbayar, ada yang gratis.
- **Akurasi GPS HP** sekitar 5–10 meter. Untuk petak 0,25 ha (±50×50 m) selisih luasnya terasa. Luas dari GPS sebaiknya diberi label "perkiraan".

## Pertanyaan
> [!question] Q-M02-1 · untuk: owner
> Status lahan apa saja yang dicatat? Usulan: **milik, sewa, bagi hasil, lainnya**.
> **Jawab:**

> [!question] Q-M02-2 · untuk: owner
> Perlu **foto bukti** (SPPT PBB, sertifikat, letter C, surat sewa)? Rekomendasi: opsional di fase 1, disimpan privat, hanya dilihat petugas dan admin.
> **Jawab:**

> [!question] Q-M02-3 · untuk: owner
> Kalau **dua orang mengklaim petak yang sama**, siapa yang memutuskan?
> **Jawab:**

> [!question] Q-M02-4 · untuk: Anda
> Peta pakai apa? Google Maps (rapi, berbayar setelah kuota gratis) atau OpenStreetMap + citra satelit gratis. Pilihan ini memengaruhi biaya bulanan.
> **Jawab:**

## Terkait
[[M01 Identitas & Akun Petani]] · [[M03 Musim Tanam]] · [[M22 Manajemen Jaringan (Petugas & Verifikasi)]]
