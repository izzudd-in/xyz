---
fase: Nanti
prioritas:
platform: [app-petani, web-admin, server]
status: fix
estimasi_hari:
tahap_owner: "2"
---
# M04 Asisten AI (AI Tani)

Harapan owner (disampaikan PM, Q-M04-3): petani tahu **berapa PrimePhos yang dibutuhkan** tanamannya, sesuai wilayah, jenis tanaman, dan kondisi tanah. Fase 1 hanya teks (Q-M04-5).

> [!important] 2 Des: modul ini pindah ke **fase berikutnya** (Q-M04-6)
> Fase 1 tidak memakai AI. Rekomendasi pupuk memakai **rumus tetap yang diisi agronom** di [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)|M06]]. Pencatatan data latih dan tinjauan agronom juga ditunda. Isi di bawah ini menjadi bahan fase berikutnya.

Catatan PM (2 Des): sistem yang digunakan di fase 1 itu bukan ai, tapi pakai rumus tetap, jadi informasi mengenai rumus penggunaan itu tidak menjadi souce of truth bagi petani untuk penggunaan/pembelian pupuknya, jadi sistem hanya memberikan rekomendasi saran penggunaan untuk 1 lahan yang dimiliki petani beserta komoditinya, jadi misal sistem memberi rekomendasi 100kg untuk 1 ha dan user petani membeli 200kg tidak masalah yang penting sistem sudah memberikan rekomendasi penggunaan yang sudah ada

## Yang sudah ada di prototipe owner
- Tab AI: tanya lewat teks dan suara. Hasil transkripsi suara ditampilkan dulu untuk dikonfirmasi.
- "Jawaban selalu menyebut sumber. Kasus yang tidak pasti diteruskan ke agronom."
- Contoh pertanyaan siap klik.
- AI memberi tebakan "belum pasti" pada catatan gangguan, lalu agronom memastikan (bagian dari [[M05 Hama & Penyakit]]).

## Konsep AI fase 1 (disetujui PM 1 Des, menunggu konfirmasi owner Q-M04-6)
Yang dibutuhkan owner adalah **angka dosis**, bukan percakapan. Angka dosis adalah hasil perhitungan dari data. Model bahasa (LLM) justru lemah di sini: angkanya bisa berubah-ubah dan sulit dipertanggungjawabkan.

| Pendekatan | Fase 1? | Yang dibutuhkan | Catatan |
|---|---|---|---|
| Membangun LLM sendiri dari nol | Tidak | Teks dalam jumlah sangat besar, GPU mahal, tim riset ML, berbulan-bulan | Biayanya jauh di atas proyek ini, dan tetap tidak tahu dosis tanpa data lapangan |
| *Fine-tune* LLM open-source | Tidak | Ribuan contoh tanya-jawab yang disetujui agronom, server GPU | Masih bisa mengarang angka |
| **Mesin rekomendasi: tabel dosis + data wilayah** | **Ya** | Tabel per komoditas × status hara P × kecamatan, kadar P₂O₅ PrimePhos | Angka konsisten dan bisa diaudit. Detail di [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] |
| **Model AI milik MGI**, dilatih dari data lapangan | Fase 2+ | Catatan nyata: lokasi, tanah, dosis yang dipakai, hasil panen. Minimal 1–2 musim uji coba | Inilah "AI yang dilatih sendiri". Datanya dikumpulkan aplikasi sejak fase 1 |

Ide "AI dilatih untuk Mojokerto dulu" (Q-M06-5) tetap tercapai: di fase 1 tabelnya hanya berisi Kab. Mojokerto, dan wilayah lain mendapat pesan *belum tersedia di wilayah Anda*.

### Data uji coba yang sudah ada (Q-M04-6)
Menurut PM, sudah ada **1 daerah yang memakai PrimePhos dalam uji coba**. Datanya dipakai untuk dua hal: dasar tabel dosis yang sudah teruji di lapangan, dan contoh hasil nyata yang ditampilkan ke petani. Rincian data yang diminta: Q-M06-7 di [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]].

### Peran agronom dalam konsep ini
| Kapan | Tugas |
|---|---|
| Sebelum 8 Jan 2027 | Menyusun dan menyetujui tabel dosis tiap komoditas, berangkat dari data uji coba (Q-M06-7) dan acuan Kementan per kecamatan (Q-M06-2) |
| Selama uji coba, misalnya mingguan | Meninjau contoh rekomendasi di web admin: *sesuai* / *perlu koreksi* + alasan |
| Fase berikutnya | Koreksi tersebut menjadi bahan revisi tabel dan data latih model |

Di fase 1 **tidak ada janji waktu respons ke petani**, karena tidak ada chat yang dirujuk ke agronom. Ini menjawab kebingungan di Q-M04-1: masukan agronom dipakai untuk memperbaiki tabel dan melatih model, bukan untuk membalas chat.

## Isi fase 1
| Fitur | Platform | Catatan |
|---|---|---|
| Layar "Hitung kebutuhan PrimePhos" | App | Diisi otomatis dari data petak. Hasil dan penjelasannya dari template teks, bukan LLM. Layarnya bagian dari [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] |
| Pencatatan data latih | Server | Setiap rekomendasi disimpan: masukan, versi tabel, hasil, dan apakah jadi dibeli. Nanti ditambah hasil panen (Q-M07-3) |
| Tinjauan agronom | Web admin | Daftar rekomendasi + tombol *sesuai* / *perlu koreksi* |

Estimasi M04 turun dari ±7 menjadi **±2 hari** (pencatatan data latih + layar tinjauan agronom), dan tidak ada biaya LLM bulanan di fase 1. Kalau owner menolak Q-M04-6, estimasinya kembali ±7 hari dan ada biaya LLM bulanan.

## Ditunda
- **Chat teks dengan LLM** (rancangan sebelumnya: basis pengetahuan disetujui agronom, rujukan ke agronom, kuota harian). Materi untuk menjawab belum ada (Q-M04-2), jadi chat belum punya sumber. Kalau nanti dibuat, cukup memakai LLM yang sudah ada lewat API, dibatasi materi agronom, dengan angka dosis tetap dari M06.
- Tanya dengan suara dan gambar (Q-M04-5).
- Diagnosis hama dari foto (model Python, dok. owner §6) dan alur kasus gangguan ([[M05 Hama & Penyakit]]).
- Model AI milik MGI (fase 2+, setelah data uji coba terkumpul).

## Celah yang belum dikonsep owner
- **Data dan materi belum ada sama sekali** (Q-M04-2, Q-M06-1, Q-M06-2). Kualitas rekomendasi ditentukan oleh tabel dari agronom, bukan oleh developer. Ini ketergantungan terbesar fase 1.
- **Agronom belum ada.** Satu agronom yang paham lahan Mojokerto cukup untuk fase 1.
- **Uji kualitas sebelum rilis.** Usulan: agronom menyiapkan ±20 kasus contoh (petak + jawaban dosis yang benar), lalu hasil kalkulator dicocokkan sebelum dibuka ke petani.
- **Ekspektasi "AI".** Owner mungkin membayangkan chatbot. Perlu disepakati bahwa "AI" di fase 1 berupa rekomendasi pintar dari data (Q-M04-6).

## Pertanyaan
> [!success] Q-M04-6 · konfirmasi: owner
> Setuju "AI" di fase 1 berupa **rekomendasi dosis PrimePhos** dari data petak dan wilayah (tanpa chat), sementara chat AI dan model AI milik MGI menyusul setelah data dan materi terkumpul?
> Rekomendasi: **ya**. Lebih cepat dibangun, angkanya bisa dipertanggungjawabkan, tidak ada biaya AI bulanan, dan sejak hari pertama aplikasi sudah mengumpulkan data untuk melatih AI sendiri.
> **Jawab PM:** iya benar, jadi fase saat ini hanya untuk rekomendasi dosis yang sudah diuji berdasarkan data petak yang sudah ada, karena sudah ada 1 daerah yang sudah diuji coba menggunakan produk ini yang nantinya akan digunakan juga sebagai contoh hasil implementasi langsungnya, dan terkait chat ai itu akan dikerjakan di fase selanjutnya bukan sekarang dengan data pendukung yang sudah ada
> **Analisis:** Sejalan dengan rekomendasi. Konsep AI fase 1 dikunci di sisi tim: rekomendasi dosis tanpa chat (M04 ±2 hari, tanpa biaya LLM). Info baru yang penting: sudah ada **1 daerah uji coba PrimePhos**. Datanya bisa menjadi dasar tabel dosis dan bukti hasil untuk petani, jadi perlu diminta lengkap (Q-M06-7). Uji coba biasanya hanya mencakup sedikit komoditas dan lokasi, jadi komoditas lain tetap butuh tabel dari agronom atau acuan Kementan.
> **Konfirmasi:** ada perubahan, untuk ai ini akan didevelop di tahap selanjutnya, jadi untuk fase 1 itu pakai rumus tetap yang sudah diisi oleh agronom, jadi datanya mengambil dari sana saja
> **Hasil:** **AI tidak masuk fase 1.** Fase 1 memakai rumus tetap yang diisi agronom (lihat [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)|M06]]). Chat AI dan model AI di fase berikutnya. Modul ini pindah ke `Nanti`.

> [!success] Q-M04-1 · konfirmasi: owner
> Siapa **agronom** yang menyiapkan dan menyetujui materi, sekaligus menjawab rujukan? Berapa lama waktu respons yang dijanjikan ke petani (misalnya 1×24 jam)?
> **Jawab PM:** nah sebenarnya terkait ai ini perlu dimatangkan lagi konsepnya, saya awalnya mau mengonsep untuk membuat llm atau model sendiri yang sudah dilatih berdasarkan dataset ataupun data pendukung termasuk persetujuan dari agronomnya sebagai ahli dalam bidangnya, tapi ini perlu penyesuaian lagi, soalnya masih belum ada agronomnya, tapi sepertinya akan mencari, cuman ya gitu paling hanya 1 saja yang memang itu sudah paham dengan lahan di mojokertonya, dan terkait waktu merespon ini saya masih agak bingung konsepnya mau dibuat seperti apa, apakah sebagai feedback atau masukan untuk nantinya ai itu dilatih lagi dengan inputan yang terbaru atau bagaimana, nanti diskusikan lagi terkait hal ini 
> **Analisis:** Lihat *Peran agronom* di atas. Satu agronom lokal cukup, dan perannya memang sebagai **pemberi masukan untuk tabel dan data latih**, bukan penjawab chat. Jadi tidak perlu janji waktu respons di fase 1. Yang perlu dari owner: siapa agronomnya, mulai kapan, dan siapa yang membayar.
> **Konfirmasi:** masih belum ada fitur untuk ini di fase 1 karena masih belum ada chatnya
> **Hasil:** Tidak ada fitur agronom menjawab petani di fase 1, karena tidak ada chat. Tinjauan rekomendasi juga ditunda. Peran agronom fase 1: mengisi komoditas, rumus, takaran, dan hasil uji tanah di web admin.

> [!success] Q-M04-2 · konfirmasi: owner
> Materi apa yang **sudah ada**? Contoh: brosur & hasil uji PrimePhos, panduan budidaya, acuan pemupukan Kementan, hasil uji lapang.
> **Jawab PM:** ini masih belum ada datanya sama sekali saya, besok akan saya tanyakan, tapi sepertinya tidak banyak data pendukungnya, kalo data terkait primephosnya itu harusnya punya sih, cuman data terkait general seperti luas lahan lalu materi tiap2 tanaman itu butuh berapa dll itu kayaknya ga ada dan akan mencari dulu 
> **Analisis:** Minimal yang dibutuhkan fase 1: (1) **data produk PrimePhos**: hasil lab kadar P₂O₅, nomor pendaftaran pupuk, kemasan, cara pakai, hasil uji lapang kalau ada; (2) **acuan dosis umum per tanaman**: tidak perlu dicari dari nol, karena Kementan sudah menerbitkan buku dosis pupuk N, P, K per kecamatan untuk padi, jagung, dan kedelai di lahan sawah (edisi terbaru cek ulang). Data luas lahan tidak perlu dari owner, karena berasal dari petak yang didaftarkan.
> **Konfirmasi:** ini akan disiapkan nantinya karena masih on going untuk testing awalnya
> **Hasil:** Materi dan data disiapkan owner. Masih menunggu uji coba awal yang sedang berjalan.

> [!success] Q-M04-3 · konfirmasi: owner
> AI hanya menjawab soal **pupuk & nutrisi**, atau juga hama, cuaca, dan harga? Rekomendasi fase 1: pupuk & nutrisi, ditambah budidaya umum sejauh materinya ada.
> **Jawab PM:** benar fase 1 itu cukup berapa pupuk dan nutrisinya, jadi kurang lebih harapan owner itu nanti ai ini bisa digunakan petani untuk menentukan berapa total jumlah pupuk primephos yang akan digunakan di tanamannya disesuaikan dengan wilayah kondisi geografis lalu tipe tanamannya kadar tanah air dll yang dimana itu nanti sudah ditrain di ainya ini
> **Analisis:** Sejalan. Jawaban ini menegaskan bahwa inti fase 1 adalah **angka dosis PrimePhos**, sehingga konsepnya diarahkan ke mesin rekomendasi (lihat Q-M04-6).
> **Konfirmasi:** di skip dulu, tidak masuk fase 1, jadi fase 1 cukup pakai rumus tetap dari agronom
> **Hasil:** Tidak masuk fase 1. Fase 1 cukup rumus tetap dari agronom.

> [!success] Q-M04-4 · untuk: Anda
> Penyedia AI (LLM) mana yang dipakai? Biayanya dihitung per pertanyaan, jadi perlu perkiraan jumlah petani dan pertanyaan per hari (Q-BY-2).
> **Jawab PM:** nah terkait ini seperti yang saya katakan diawal itu, rencana mau membuat llm nya langsung dengan mencari data pendukung yang lengkap lalu merancang modelnya sendiri, jadi ngga pake model yang sudah ada, ini gimana ya kira2, apakah bisa dirancang sendiri
> **Analisis:** **Bisa dirancang sendiri, tapi bentuknya bukan LLM.** Lihat tabel *Konsep AI*. Membangun LLM sendiri tidak sebanding biayanya dan tetap tidak menjawab soal dosis. Yang realistis: fase 1 memakai mesin rekomendasi berbasis tabel sambil mengumpulkan data, lalu di fase 2+ dilatih **model prediksi dosis milik MGI** dari data tersebut (model data tabel biasa, bisa dijalankan di server biasa tanpa GPU). Kalau Anda setuju, Q-BY-2 (biaya LLM) tidak relevan untuk fase 1.
> **Hasil:** Disetujui lewat jawaban Q-M04-6 (1 Des): fase 1 **tanpa LLM** dan tanpa penyedia AI. "AI" fase 1 adalah mesin rekomendasi dosis berbasis tabel + data wilayah. Chat AI dan model AI milik MGI dikerjakan di fase berikutnya dari data uji coba.

> [!success] Q-M04-5 · konfirmasi: owner
> Tanya dengan **suara** perlu ada di fase 1? Rekomendasi: ditunda, karena butuh uji khusus untuk bahasa Jawa.
> **Jawab PM:** ngga di fase 1, untuk voice gambar dll itu fase berikutnya, pokoknya fase 1 hanya berupa text saja,
> **Analisis:** Sejalan dengan rekomendasi.
> **Konfirmasi:** bukan di fase 1
> **Hasil:** Suara dan gambar bukan fase 1.

## Terkait
[[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] · [[M07 Kesuburan Tanah]] · [[U01 Web Admin & Back-office]]
