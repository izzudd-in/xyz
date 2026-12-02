---
fase: Fase 1 (sebagian)
prioritas: pendukung
platform: [app-petani]
status: fix
estimasi_hari: 1
tahap_owner: "1"
---
# M03 Musim Tanam

Di fase 1 hanya diambil bagian yang dibutuhkan rekomendasi pupuk: **tanaman apa, ditanam kapan, di petak mana**.

## Yang sudah ada di prototipe owner
- Kalender musim per tanaman (contoh: cabai) berisi tugas bertanggal yang bisa dicentang. Tugas yang selesai tetap tercatat.
- Tugas minggu ini muncul di beranda.
- Tombol "Tutup musim" setelah panen terakhir dicatat.
- Rencana tanam dipakai kader untuk rekap rencana tanam desa.

## Usulan isi fase 1
| Fitur | Catatan |
|---|---|
| Isi tanaman aktif per petak | Pilih komoditas dari daftar yang diisi agronom (tanpa batas jumlah, Q-M03-1), tanggal tanam, perkiraan umur panen |
| Riwayat tanaman per petak | Musim lalu tetap tersimpan, berguna untuk rekomendasi berikutnya |

## Ditunda
Kalender tugas, tugas mingguan di beranda, tutup musim, rekap rencana tanam desa.

## Pertanyaan
> [!success] Q-M03-1 · konfirmasi: owner
> Komoditas apa saja di fase 1? Prototipe punya 8 (padi, cabai, jagung, bawang, dan lainnya). Rekomendasi: **3–4 komoditas utama di Kemlagi**, karena setiap komoditas butuh tabel dosis dan materi AI yang disetujui agronom.
> **Jawab PM:** untuk saat ini pakai yang umum di mojokerto dulu aja, benar anda pakai 4 komoditas dulu saja dan sebutkan apa saja, biar saya konfirmasi ke owner lagi nanti
> **Analisis:** Usulan 4 komoditas (dari berita Disperta & BPS Kab. Mojokerto, angka cek ulang):
> 
> | Komoditas | Alasan | Acuan dosis Kementan per kecamatan |
> |---|---|---|
> | **Padi** | Komoditas utama Kab. Mojokerto | Ada (lahan sawah) |
> | **Jagung** | Palawija dengan produksi terbesar | Ada |
> | **Tebu** | Perkebunan unggulan Mojokerto | Tidak ada di seri itu, perlu agronom |
> | **Cabai** | Contoh di prototipe, hortikultura bernilai tinggi | Tidak ada, perlu agronom |
> 
> Alternatif: **kedelai** menggantikan tebu atau cabai. Acuan Kementan-nya ada, tapi produksinya di Mojokerto kecil. Makin banyak komoditas yang punya acuan Kementan, makin ringan kerja agronom.
> **Konfirmasi:** terkait ini, nanti disediakan inputan sendiri aja, karena masih belum menggunakan ai, jadi sistemnya nanti terserah di bagian agronom mau komoditas apa saja yang diinputkan, jadi tidak ada batasan, pokoknya data inputnya untuk resep dan takaran pupuknya itu lengkap
> **Hasil:** **Komoditas tidak dibatasi.** Agronom mengisi daftar komoditas sendiri di web admin, lengkap dengan resep dan takaran pupuknya. Usulan 4 komoditas tidak dipakai.

## Terkait
[[M02 Manajemen Lahan]] · [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] · [[M11 Pembukuan Tani]]
