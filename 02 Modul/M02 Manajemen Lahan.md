---
fase: Fase 1
prioritas: inti
platform: [app-petani, app-petugas, web-admin]
status: fix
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
| Tambah/ubah petak            | App petani  | Nama, desa, perkiraan luas, jenis lahan (sawah/tegal), pin lokasi kasar (opsional). **Tanpa isian status lahan** (Q-M02-1) dan tanpa foto dokumen (Q-M02-2) |
| Peta petak                   | App + web   | OpenStreetMap + lapisan citra satelit. Petak tampil sebagai poligon beserta luasnya (Q-M02-4)            |
| Status petak                 | App + web   | Menunggu verifikasi → Terverifikasi / Perlu perbaikan, dan **Nonaktif** kalau klaimnya dialihkan ke petani lain |
| Batas petak (GPS)            | App petugas | Direkam saat verifikasi, luas dihitung otomatis. Lihat [[M22 Manajemen Jaringan (Petugas & Verifikasi)]] |
| Tanaman aktif per petak      | App petani  | Dari [[M03 Musim Tanam]] versi ringan                                                                    |
| Daftar & peta semua petak    | Web admin   | Filter per desa dan status                                                                               |
| Deteksi batas tumpang tindih | Server      | Usulan: beri tanda kalau batas dua petak saling menimpa                                                  |

### Aturan klaim petak (2 Des, Q-M02-3)
| Kasus | Perlakuan |
|---|---|
| Petak baru tumpang tindih dengan petak yang sudah terverifikasi | Server memberi tanda, petak masuk antrean petugas |
| Petugas memutuskan petak milik/digarap petani lain | Petugas mengalihkan klaim. Petak di akun lama menjadi **nonaktif**, akunnya tetap aktif. Riwayat tersimpan |

## Ditunda
Sketsa batas oleh petani sendiri, NDVI ([[M09 Pantauan Satelit]]), perjalanan tanam, catatan gangguan, foto bukti kepemilikan/sewa, status lahan (milik/sewa/bagi hasil).

## Celah yang belum dikonsep owner
- **Bukti kepemilikan/sewa.** Prototipe hanya memeriksa "petak ditemukan di lapangan" dan GPS, tanpa dokumen. Kalau nanti data lahan dipakai untuk kredit atau asuransi ([[M13 Pembiayaan Bank]], [[M15 Asuransi Pertanian]]), lembaganya biasanya meminta bukti. → *Sementara: tanpa dokumen di fase 1 (Q-M02-2).*
- **Pemilik vs penggarap.** Banyak petak digarap orang lain (sewa, bagi hasil). Satu petak bisa diklaim dua akun. → *Lihat aturan klaim di atas.*
- **Peta dasar** untuk petugas perlu citra satelit supaya pematang terlihat. OpenStreetMap sendiri hanya berisi jalan dan batas wilayah, tidak ada batas petak sawah. Jadi tetap perlu lapisan citra satelit (ada sumber gratis/berkuota, syarat lisensinya cek ulang). Batas petak tidak tersedia di peta mana pun: digambar dari rekaman GPS petugas, disimpan sebagai poligon, dan luasnya dihitung server.
- **Akurasi GPS HP** sekitar 5–10 meter. Untuk petak 0,25 ha (±50×50 m) selisih luasnya terasa. Luas dari GPS sebaiknya diberi label "perkiraan".

## Pertanyaan
> [!success] Q-M02-1 · konfirmasi: owner
> Status lahan apa saja yang dicatat? Usulan: **milik, sewa, bagi hasil, lainnya**.
> **Jawab PM:** milik pribadi dan sewa saja untuk sementara
> **Analisis:** Fase 1: *milik* dan *sewa*. Petani bagi hasil sementara dicatat sebagai *sewa*. Status lain bisa ditambah tanpa membongkar data.
> **Konfirmasi:** tidak ada status lahan, jadi dihapus saja field ini
> **Hasil:** **Isian status lahan dihapus.** Tidak ada milik/sewa.

> [!success] Q-M02-2 · konfirmasi: owner
> Perlu **foto bukti** (SPPT PBB, sertifikat, letter C, surat sewa)? Rekomendasi: opsional di fase 1, disimpan privat, hanya dilihat petugas dan admin.
> **Jawab PM:** untuk fase 1 tidak perlu dulu saja dan juga data tersebut adalah data pribadi dan lumayan rahasia, jadi skip dulu saja
> **Analisis:** Setuju, ini juga mengurangi risiko data pribadi. Verifikasi petak cukup dari kunjungan petugas dan rekaman GPS. Perlu diingat untuk fitur kredit/asuransi nanti.
> **Konfirmasi:** iya benar, jadi untuk fase 1 skip dulu aja
> **Hasil:** Tanpa foto bukti kepemilikan di fase 1.

> [!success] Q-M02-3 · konfirmasi: owner
> Kalau **dua orang mengklaim petak yang sama**, siapa yang memutuskan?
> **Jawab PM:** dari petugas lapangannya nantinya yang akan menentukan lahan ini milik siapa yang pasti, dan juga didukung dengan status kepemilikannya, misal ada owner lahan mengklaim petak tersebut, dan penyewa juga mengklaim petak lahan tersebut ini juga nanti bisa kelihatan
> **Analisis:** Dijabarkan di *Aturan klaim petak*. Poin penting: pemilik + penyewa pada satu petak **bukan konflik**, karena perannya berbeda. Konflik hanya kalau dua akun mengaku peran yang sama. Kalau petugas ragu, siapa yang memutuskan masih menunggu Q-M22-3.
> **Konfirmasi:** jadi terkait ini, yang memutuskan nanti di petugasnya, jadi misal petani a mengklaim petak tanah terlebih dulu dan petugas sudah menyetujuinya, lalu beberapa bulan setelahnya petani b mengklaim tanah serupa, jadi nanti yang memutuskan itu dari petugasnya, bisa jadi petani a ini yang menyewa dan petani b memang pemiliknya, jadi nanti jika memang petugas itu mengganti klaim tanahnya ke petani b, maka di aplikasi petani a akunnya tetap aktif tapi lahannya sudah nonaktif
> **Hasil:** Petugas yang memutuskan. Kalau klaim petak dialihkan dari petani A ke petani B, akun A tetap aktif, tetapi petaknya di akun A menjadi **nonaktif**.

> [!success] Q-M02-4 · untuk: Anda
> Peta pakai apa? Google Maps (rapi, berbayar setelah kuota gratis) atau OpenStreetMap + citra satelit gratis. Pilihan ini memengaruhi biaya bulanan.
> **Jawab:** pakai yang openstreetmap saja yang gratis dulu, tapi pastikan menampilkan gland measurenya gitu, atau petak2nya 
> **Hasil:** OpenStreetMap + lapisan citra satelit. Petak tampil sebagai poligon dengan luasnya. Catatan: batas petak tidak ada di OSM, jadi selalu berasal dari rekaman GPS petugas (lihat Celah). Sumber citra satelit dipilih di minggu 0 (lisensi cek ulang).

## Terkait
[[M01 Identitas & Akun Petani]] · [[M03 Musim Tanam]] · [[M22 Manajemen Jaringan (Petugas & Verifikasi)]]
