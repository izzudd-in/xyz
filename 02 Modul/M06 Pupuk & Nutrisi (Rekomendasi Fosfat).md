---
fase: Fase 1
prioritas: inti
platform: [app-petani, web-admin, server]
status: fix
estimasi_hari: 5
tahap_owner: tidak disebut
---
# M06 Pupuk & Nutrisi (Rekomendasi Fosfat)

Inti fase 1. Dari data petak, tanaman, dan kondisi tanah, aplikasi menghitung kebutuhan fosfat dan jumlah kemasan PrimePhos memakai **rumus tetap yang diisi agronom** (bukan AI, Q-M04-6).

> [!important] 2 Des (konfirmasi owner)
> - Rekomendasi hanya **saran pemakaian**, bukan patokan. Petani boleh memesan berapa pun.
> - Komoditas tidak dibatasi: agronom mengisi komoditas, rumus, dan takarannya sendiri di web admin (Q-M03-1).
> - Fase 1 **P saja**, kolom N dan K disiapkan (Q-M06-3). Hanya PrimePhos, tanpa pembanding (Q-M06-6).
> - Daerah yang belum diuji coba tetap mendapat rekomendasi dengan keterangan *mengacu data daerah X yang sudah diuji coba* (Q-M06-5).
> - Tanpa keranjang: tombol *Pesan PrimePhos* membuka form pesan, jumlahnya diisi petani (Q-ID-1).

## Yang sudah ada di prototipe owner
- "Rencana pupuk musim ini". Dasar: uji tanah 12 Okt (P rendah), cabai 0,25 ha.
- PrimePhos sebagai pupuk dasar, dibenam saat olah tanah. Dosis contoh 1.000 kg/ha, jadi 250 kg (5 karung).
- Tabel tahap: Dasar, Susulan 1, Susulan 2 (pupuk, jumlah, tanggal).
- Catatan: kadar P₂O₅ PrimePhos menunggu lab resmi, **dosis final ditetapkan agronom**, aplikasi membedakan P dan P₂O₅ (P = P₂O₅ × 0,436).
- Pembanding: SP-36 atau pupuk P lain, dalam harga per kg P₂O₅ (prinsip bebas merek).
- Tombol "Pesan PrimePhos di toko". Di beranda: "Jadwal pupuk dasar Anda: 24 Nov".
- Bagian 11 dokumen owner tidak menyebut modul ini di tahap mana pun.

## Rancangan yang diusulkan: dua lapis
| Lapis | Tugas | Kenapa dipisah |
|---|---|---|
| **1. Kalkulator dosis** (aturan pasti) | Menghitung kg P₂O₅/ha → kg PrimePhos → jumlah karung untuk luas petak | Angkanya harus sama setiap kali dihitung dan bisa dipertanggungjawabkan. Tabel acuannya disusun agronom dan bisa diubah admin tanpa mengubah kode. |
| **2. Penjelasan** | Menjelaskan alasan, waktu, dan cara pemupukan, serta menyebut sumber | Fase 1 memakai **template teks** (tanpa LLM, lihat Q-M04-6). Chat AI menyusul di [[M04 Asisten AI]], dan tetap hanya mengutip angka dari kalkulator. |

### Sumber angka dosis
Urutannya: (1) **data uji coba PrimePhos** di daerah yang sudah diuji (Q-M06-7), (2) acuan dosis Kementan per kecamatan, (3) penilaian agronom untuk komoditas yang belum punya acuan. Semuanya disetujui agronom sebelum dipakai.

### Alur hitung (usulan, perlu disetujui agronom)
1. Ambil kebutuhan **P₂O₅ (kg/ha)** dari tabel: komoditas × status hara P × kecamatan.
   Kalau acuan Kementan menulis dosis dalam kg SP-36/ha: P₂O₅ = kg SP-36 × 0,36.
2. Bagi dengan **kadar P₂O₅ PrimePhos** (Q-M06-1), lalu kalikan faktor efektivitas fosfat alam dari agronom → kg PrimePhos/ha.
3. Kalikan **luas petak** → kg PrimePhos, lalu bulatkan ke kombinasi kemasan (misalnya 20 kg dan 50 kg, Q-M16-2).
4. Daerah tanpa data uji coba → pakai rumus **daerah acuan** yang dipilih agronom, dengan keterangan *mengacu data daerah X* (Q-M06-5).

### Data masukan (usulan, perlu dikonfirmasi agronom)
| Indikator | Sumber data | Wajib? |
|---|---|---|
| Tanaman & tanggal tanam | [[M03 Musim Tanam]] | Ya |
| Luas petak | [[M02 Manajemen Lahan]] (terukur atau perkiraan) | Ya |
| Status P tanah | [[M07 Kesuburan Tanah]]: **data hara per desa/kecamatan** sebagai default, hasil uji petak kalau ada. Petani tidak mengisi apa pun | Ya (otomatis dari wilayah) |
| pH tanah | [[M07 Kesuburan Tanah]], sama seperti status P | Sebaiknya. Efektivitas fosfat alam kemungkinan dipengaruhi pH; perlu konfirmasi agronom |
| Jenis lahan | [[M02 Manajemen Lahan]] (sawah / tegal) | Ya |
| Pupuk P musim lalu | Isian petani | Opsional |
| Target hasil | Isian petani | Opsional |

### Hasil yang ditampilkan ke petani
1. Kebutuhan P₂O₅ (kg/ha) beserta dasarnya, misalnya "tabel acuan v1, disetujui agronom …".
2. Jumlah PrimePhos untuk petak ini (kg dan karung), serta kapan dan bagaimana memberikannya.
3. Tanpa pembanding pupuk lain (Q-M06-6).
4. Label **"perkiraan"** kalau tidak ada data uji petak (hampir selalu di fase 1).
5. Tombol **"Pesan PrimePhos"** ke [[M16 Pasar Input (E-commerce)]]. Jumlahnya diisi petani, rekomendasi hanya ditampilkan sebagai acuan.
6. **Contoh hasil uji coba** PrimePhos (dosis, foto, hasil panen) dari daerah yang sudah diuji, kalau owner mengizinkan (Q-M06-7).

### Di web admin
- **Menu agronom:** kelola daftar komoditas, rumus dan takaran per komoditas × status P tanah × daerah, dan daerah acuan untuk daerah yang belum diuji coba. Berversi dan mencatat nama pengisi. Kolom N dan K disiapkan, belum ditampilkan.
- Kelola kadar P₂O₅ PrimePhos per kemasan.
- ~~Tinjauan agronom atas contoh rekomendasi~~ → ditunda bersama [[M04 Asisten AI]].

## Celah yang belum dikonsep owner
- **Kadar P₂O₅ resmi belum ada** (dok. owner §13 no. 1). Tanpa angka ini kalkulator tidak bisa menghitung jumlah karung. **Penghambat utama.**
- **Tabel acuan dosis per tanaman belum ada.** Siapa yang menyusun dan kapan? Data uji coba PrimePhos (Q-M06-7) dan acuan Kementan per kecamatan bisa menjadi titik awal.
- **Sebagian besar petani tidak punya hasil uji tanah.** → *Sementara: default dari data hara wilayah, berlabel perkiraan (Q-M06-5, Q-M07-1).*
- **Bertentangan dengan prinsip owner no. 8.** Dokumen owner meminta aplikasi bebas merek dan menampilkan pembanding SP-36, sedangkan PM mengusulkan tidak menyarankan produk lain (Q-M06-4). Perlu keputusan owner (Q-M06-6).
- Prototipe juga punya jadwal pupuk susulan (pupuk lain). Apakah fase 1 menghitung N dan K juga? (Q-M06-3)

## Pertanyaan
> [!success] Q-M06-6 · untuk: owner
> Prinsip no. 8 dokumen owner: aplikasi **bebas merek** dan menampilkan pembanding (misalnya SP-36) dalam harga per kg P₂O₅. PM mengusulkan aplikasi **tidak menyarankan produk lain** (Q-M06-4). Mana yang dipakai di fase 1?
> Pilihan: (a) tanpa pembanding sama sekali; (b) pembanding harga per kg P₂O₅ tampil sebagai info, tanpa tombol beli. Rekomendasi: **(a)** untuk fase 1, lebih sederhana dan sesuai tujuan bisnis. Prinsip no. 8 lalu perlu diubah owner secara sadar.
> **Jawab:** ngga, jadi aplikasi ini hanya menyediakan market place untuk 1 produk pupuk fosfat saja dan itu milik perusahaan ini juga, jadi tidak menjual produk dari lain, dan tidak ada pembandingnya juga  
> **Hasil:** Aplikasi hanya menjual **satu produk pupuk fosfat (PrimePhos)** milik perusahaan. Tanpa produk lain dan tanpa pembanding. Prinsip no. 8 dokumen owner tidak dipakai.

> [!success] Q-M06-7 · untuk: owner
> Uji coba PrimePhos yang sudah berjalan: di **desa/kecamatan mana**, **tanaman apa**, **dosis berapa per ha**, berapa luasnya, dan apa hasilnya dibanding tanpa PrimePhos (hasil panen, foto, data tanah kalau ada)? Bentuk datanya apa (laporan, Excel, foto)? Bolehkah hasilnya ditampilkan ke petani di aplikasi?
> Rekomendasi: data mentahnya dikirim paling lambat **18 Des 2026**. Dipakai sebagai dasar tabel dosis dan sebagai contoh hasil di aplikasi.
> **Jawab:** ini akan dikirm setelah uji coba sudah selesai
> **Hasil:** Data uji coba dikirim setelah uji coba selesai. Pembangunan tidak menunggu: agronom mengisi rumus awal di web admin, lalu memperbaruinya setelah data keluar.

> [!success] Q-M06-1 · konfirmasi: owner
> Kapan **kadar P₂O₅ resmi** dari lab keluar? Ini penghambat kalkulator.
> **Jawab PM:** ini saya nanti akan konfirmasikan lagi ke owner, soalnya saya selaku developer masih belum dapat data pemahaman dari owner lebih lanjut lagi
> **Analisis:** Masih penghambat utama, dibutuhkan paling lambat **8 Jan 2027** (lihat [[Jadwal Fase 1]]). Minta hasil lab lengkapnya, bukan hanya satu angka: kadar P₂O₅ total dan yang tersedia bagi tanaman. Jumlah karung berbanding terbalik dengan kadar ini.
> **Konfirmasi:** tunggu hasil dari uji coba 
> **Hasil:** Kadar P₂O₅ menunggu hasil uji coba. Angkanya diisi lewat web admin, jadi pembangunan tidak terhambat. Isinya tetap dibutuhkan sebelum uji lapangan.

> [!success] Q-M06-2 · konfirmasi: owner
> Siapa yang menyusun **tabel acuan dosis** dan kapan siap? Rekomendasi: paling lambat minggu ke-3 pengerjaan.
> **Jawab PM:** oke nanti saya tanyakan juga, pokoknya terkait aturan pemakaian lalu pemahaman materi dll masih belum ada sama sekali saya
> **Analisis:** Tidak perlu dari nol. Kementan sudah menerbitkan **dosis pupuk N, P, K per kecamatan** untuk padi, jagung, dan kedelai di lahan sawah (edisi dan isi untuk Mojokerto cek ulang). Agronom tinggal mengonversinya ke PrimePhos dan menambah komoditas lain (tebu, cabai). Tenggat **8 Jan 2027**. Data uji coba PrimePhos (Q-M06-7) bisa menjadi titik awal untuk komoditas yang sudah diuji.
> **Konfirmasi:** iya benar nanti tunggu hasil dari uji coba
> **Hasil:** Rumus dan takaran disusun agronom, menunggu hasil uji coba. Diisi lewat menu agronom di web admin. Rumus awal paling lambat **22 Jan 2027**.

> [!success] Q-M06-3 · konfirmasi: owner
> Hanya **fosfat**, atau lengkap **N-P-K**? Rekomendasi fase 1: hitungan pasti untuk P. N dan K hanya ditampilkan sebagai acuan umum dari materi.
> **Jawab PM:** nah ini juga nanti akan saya konfirmasi lagi, soalnya gini kalo nyari simpelnya untuk fase 1 cukup P saja tapi kan dalam realitanya di lapangan kadang banyak juga petani yang juga menggunakan N dan K juga mungkin, sedangkan kalo model ainya dilatih sekalian dengan n dan k juga takutnya malah makin kompleks, jadi nanti akan saya konfirmasi lagi aja enaknya ini gimana 
> **Analisis:** Kekhawatiran "model makin kompleks" hilang kalau fase 1 memakai tabel (Q-M04-6), karena tabel Kementan sudah memuat N, P, dan K sekaligus. Usulan: hitung pasti **P (PrimePhos)**, sedangkan N dan K ditampilkan sebagai **angka acuan tanpa merek** (kg N/ha, kg K₂O/ha). Owner tinggal memilih: tampilkan N & K sebagai info, atau P saja.
> **Konfirmasi:** untuk sementara p saja, tapi kemungkinan ada informasi n dan k juga nantinya, jadi disiapkan aja untuk jaga2
> **Hasil:** Fase 1 **P saja**. Kolom N dan K disiapkan di data rumus untuk nanti.

> [!success] Q-M06-4 · konfirmasi: owner
> Kalau hitungan menunjukkan PrimePhos kurang cocok untuk suatu lahan, bolehkah aplikasi **menyarankan pupuk lain**?
> **Jawab PM:** jujur sebenarnya jangan, jadi tujuan aplikasi ini pun sebenarnya milik companynya primephos juga, jadi untuk kebutuhan yang menyangkut P tidak bisa direkomendasikan ke produk lain, toh juga secara kandungan sepertinya primephos ini 100% p kalo gasalah
> **Analisis:** (1) Jawaban ini **bertentangan dengan prinsip no. 8 dokumen owner** (bebas merek), jadi owner perlu memutuskan secara sadar → Q-M06-6. (2) Koreksi: **tidak ada pupuk yang 100% P.** Kadar pupuk fosfat ditulis dalam % P₂O₅ (SP-36 artinya 36% P₂O₅), dan PrimePhos juga punya angka sendiri dari lab (Q-M06-1). (3) Jalan tengah untuk lahan yang kurang cocok: aplikasi tidak menyebut merek lain, cukup menampilkan *kurang disarankan untuk lahan ini, hubungi petugas*. Ini menjaga kepercayaan petani.
> **Konfirmasi:** secara rillnya gabisa, jadi tetap menggunakan produk dari kita, 
> **Hasil:** Tetap hanya produk perusahaan. Aplikasi tidak menyarankan pupuk lain.

> [!success] Q-M06-5 · konfirmasi: owner
> Petani tanpa uji tanah boleh mendapat rekomendasi dari **acuan default berlabel "perkiraan"**?
> **Jawab PM:** iya basicnya emang perkiraan ga sih, dan juga nanti di latih modelnya itu salah satau parameternya juga ada data tanah, letak geografis daerah itu dll, biar ai itu "menebaknya" berdasarkan data yang ada, jadi misal ai masih dilatih untuk daerah mojokerto aja, jadi daerah jember jika mau menggunakan ainya ini masih belum bisa karena ai belum di latih khusus untuk daerah jember
> **Analisis:** Sejalan, dan menjadi dua aturan: rekomendasi selalu berlabel *perkiraan* kecuali ada uji petak, dan rekomendasi hanya keluar untuk wilayah yang tabelnya sudah ada (fase 1: Kab. Mojokerto). Di fase 1 "dilatih" artinya tabelnya sudah disusun untuk wilayah itu. Model yang benar-benar dilatih menyusul di fase 2+ (lihat [[M04 Asisten AI]]).
> **Konfirmasi:** gini aja dari sistem ini kan hanya rekomendasi, nanti dibedakan aja jadi daerah yang memang sudah menggunakan itu datanya seperti apa, dan misal ada daerah yang belum di uji coba, nanti jawabannya itu diberi keterangan kalo ini hanya sekedar rekomendasi pemakaian mengambil dari data daerah aa (yang udah diuji coba) 
> **Hasil:** Rekomendasi dibedakan per daerah. Daerah yang sudah diuji coba memakai datanya sendiri. Daerah lain tetap mendapat rekomendasi dengan keterangan *hanya rekomendasi pemakaian, mengacu data daerah X yang sudah diuji coba*. Pesan *belum tersedia di wilayah Anda* tidak dipakai.

## Terkait
[[M04 Asisten AI]] · [[M07 Kesuburan Tanah]] · [[M16 Pasar Input (E-commerce)]]
