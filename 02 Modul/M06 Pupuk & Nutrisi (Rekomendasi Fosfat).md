---
fase: Fase 1
prioritas: inti
platform: [app-petani, web-admin, server]
status: perlu-jawab
estimasi_hari: 5
tahap_owner: tidak disebut
---
# M06 Pupuk & Nutrisi (Rekomendasi Fosfat)

Inti fase 1. Dari data petak, tanaman, dan kondisi tanah, aplikasi menghitung kebutuhan fosfat dan jumlah karung PrimePhos yang dibutuhkan. Petani lalu bisa langsung memesan.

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
| **2. AI penjelas** ([[M04 Asisten AI]]) | Menjelaskan alasan, waktu, dan cara pemupukan, menjawab pertanyaan lanjutan, menyebut sumber | AI bagus untuk menjelaskan, tapi angka buatan AI bisa berubah-ubah. Jadi AI hanya mengutip angka dari kalkulator. |

### Data masukan (usulan, perlu dikonfirmasi agronom)
| Indikator | Sumber data | Wajib? |
|---|---|---|
| Tanaman & tanggal tanam | [[M03 Musim Tanam]] | Ya |
| Luas petak | [[M02 Manajemen Lahan]] (terukur atau perkiraan) | Ya |
| Status P tanah | [[M07 Kesuburan Tanah]]: hasil lab, uji cepat (PUTS), atau acuan default | Ya (boleh default) |
| pH tanah | [[M07 Kesuburan Tanah]] | Sebaiknya. Efektivitas fosfat alam kemungkinan dipengaruhi pH; perlu konfirmasi agronom |
| Jenis lahan | [[M02 Manajemen Lahan]] (sawah / tegal) | Ya |
| Pupuk P musim lalu | Isian petani | Opsional |
| Target hasil | Isian petani | Opsional |

### Hasil yang ditampilkan ke petani
1. Kebutuhan P₂O₅ (kg/ha) beserta dasarnya, misalnya "tabel acuan v1, disetujui agronom …".
2. Jumlah PrimePhos untuk petak ini (kg dan karung), serta kapan dan bagaimana memberikannya.
3. Pembanding pupuk P lain per kg P₂O₅.
4. Label **"perkiraan"** kalau tidak ada data uji tanah.
5. Tombol **"Masukkan ke keranjang"** yang langsung ke [[M16 Pasar Input (E-commerce)]].

### Di web admin
- Kelola tabel acuan dosis per tanaman × status P tanah. Tabel berversi dan mencatat nama penyetuju.
- Kelola kadar P₂O₅ setiap produk.

## Celah yang belum dikonsep owner
- **Kadar P₂O₅ resmi belum ada** (dok. owner §13 no. 1). Tanpa angka ini kalkulator tidak bisa menghitung jumlah karung. **Penghambat utama.**
- **Tabel acuan dosis per tanaman belum ada.** Siapa yang menyusun dan kapan?
- **Sebagian besar petani tidak punya hasil uji tanah.** Perlu acuan default (per kecamatan atau jenis lahan) yang jelas diberi label perkiraan.
- **Kalau PrimePhos kurang cocok untuk suatu lahan**, prinsip "bebas merek" berarti aplikasi harus jujur. Ini menyangkut penjualan, jadi owner perlu menyetujuinya secara sadar.
- Prototipe juga punya jadwal pupuk susulan (pupuk lain). Apakah fase 1 menghitung N dan K juga?

## Pertanyaan
> [!question] Q-M06-1 · untuk: owner
> Kapan **kadar P₂O₅ resmi** dari lab keluar? Ini penghambat kalkulator.
> **Jawab:**

> [!question] Q-M06-2 · untuk: owner
> Siapa yang menyusun **tabel acuan dosis** dan kapan siap? Rekomendasi: paling lambat minggu ke-3 pengerjaan.
> **Jawab:**

> [!question] Q-M06-3 · untuk: owner
> Hanya **fosfat**, atau lengkap **N-P-K**? Rekomendasi fase 1: hitungan pasti untuk P. N dan K hanya ditampilkan sebagai acuan umum dari materi.
> **Jawab:**

> [!question] Q-M06-4 · untuk: owner
> Kalau hitungan menunjukkan PrimePhos kurang cocok untuk suatu lahan, bolehkah aplikasi **menyarankan pupuk lain**?
> **Jawab:**

> [!question] Q-M06-5 · untuk: owner
> Petani tanpa uji tanah boleh mendapat rekomendasi dari **acuan default berlabel "perkiraan"**?
> **Jawab:**

## Terkait
[[M04 Asisten AI]] · [[M07 Kesuburan Tanah]] · [[M16 Pasar Input (E-commerce)]]
