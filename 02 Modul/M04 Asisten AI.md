---
fase: Fase 1
prioritas: inti
platform: [app-petani, web-admin, server]
status: perlu-jawab
estimasi_hari: 7
tahap_owner: "2"
---
# M04 Asisten AI (AI Tani)

Tanya jawab untuk petani. Di fase 1 fokusnya kebutuhan pupuk dan nutrisi, terutama fosfat, dan setiap jawaban menyebut sumber.
**Angka dosis tidak dibuat oleh AI**, melainkan oleh kalkulator di [[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]].

## Yang sudah ada di prototipe owner
- Tab AI: tanya lewat teks dan suara. Hasil transkripsi suara ditampilkan dulu untuk dikonfirmasi.
- "Jawaban selalu menyebut sumber. Kasus yang tidak pasti diteruskan ke agronom."
- Contoh pertanyaan siap klik.
- AI memberi tebakan "belum pasti" pada catatan gangguan, lalu agronom memastikan (bagian dari [[M05 Hama & Penyakit]]).

## Cara kerja yang diusulkan
```mermaid
flowchart TD
  A[Petani bertanya] --> B[Ambil data petak milik petani:<br/>tanaman, luas, hasil uji tanah]
  B --> C[Cari di basis pengetahuan<br/>yang sudah disetujui agronom]
  C --> D{Ada sumber yang cukup?}
  D -- Ya --> E[Jawab + sebut sumber]
  D -- Tidak --> F[Bilang belum pasti,<br/>teruskan ke agronom]
  E --> G{Menyangkut dosis?}
  G -- Ya --> H[Angka diambil dari kalkulator M06,<br/>bukan dikarang AI]
  F --> I[Agronom menjawab di web admin,<br/>jawaban dikirim ke petani]
```

## Usulan isi fase 1
| Fitur | Platform | Catatan |
|---|---|---|
| Chat teks | App | Setiap jawaban menyebut sumber |
| Konteks petak otomatis | App + server | AI tahu tanaman, luas, dan hasil uji tanah milik petani yang bertanya |
| Basis pengetahuan | Web admin + server | Admin mengunggah dokumen, agronom menandai "disetujui" sebelum dipakai AI |
| Batas topik | Server | Hanya budidaya dan pupuk. Di luar itu AI menolak dengan sopan |
| Rujukan ke agronom | Web admin | Kotak masuk untuk pertanyaan "belum pasti". Agronom menjawab, jawaban dikirim ke petani |
| Riwayat & penilaian jawaban | App + web | Tombol membantu/tidak membantu. Semua tanya-jawab tercatat untuk evaluasi |
| Batas pemakaian | Server | Kuota pertanyaan per petani per hari supaya biaya terkendali |

## Ditunda
- Tanya dengan suara. Pengenalan suara untuk bahasa Jawa atau bahasa campuran belum tentu andal, perlu diuji tersendiri.
- Diagnosis hama dari foto (model Python, dok. owner §6) dan alur kasus gangguan ([[M05 Hama & Penyakit]]).
- Portal agronom lengkap dan peringatan wilayah. Di fase 1 cukup satu layar rujukan di web admin.

## Celah yang belum dikonsep owner
- **Materi pengetahuan belum ada.** Prinsip owner: AI tidak boleh menebak tanpa sumber. Artinya kualitas AI ditentukan oleh materi yang disiapkan agronom owner, bukan oleh developer. Ini ketergantungan terbesar fase 1.
- **Uji kualitas sebelum rilis.** Usulan: agronom menyiapkan ±50 pertanyaan uji beserta jawaban yang benar. Jawaban AI dinilai dulu sebelum dibuka ke petani.
- **Bahasa petani.** Petani Kemlagi kemungkinan bertanya dengan bahasa Jawa atau campuran.
- **Penyedia AI dan biaya bulanan** belum dipilih (dok. owner §13 no. 5).

## Pertanyaan
> [!question] Q-M04-1 · untuk: owner
> Siapa **agronom** yang menyiapkan dan menyetujui materi, sekaligus menjawab rujukan? Berapa lama waktu respons yang dijanjikan ke petani (misalnya 1×24 jam)?
> **Jawab:**

> [!question] Q-M04-2 · untuk: owner
> Materi apa yang **sudah ada**? Contoh: brosur & hasil uji PrimePhos, panduan budidaya, acuan pemupukan Kementan, hasil uji lapang.
> **Jawab:**

> [!question] Q-M04-3 · untuk: owner
> AI hanya menjawab soal **pupuk & nutrisi**, atau juga hama, cuaca, dan harga? Rekomendasi fase 1: pupuk & nutrisi, ditambah budidaya umum sejauh materinya ada.
> **Jawab:**

> [!question] Q-M04-4 · untuk: Anda
> Penyedia AI (LLM) mana yang dipakai? Biayanya dihitung per pertanyaan, jadi perlu perkiraan jumlah petani dan pertanyaan per hari (Q-BY-2).
> **Jawab:**

> [!question] Q-M04-5 · untuk: owner
> Tanya dengan **suara** perlu ada di fase 1? Rekomendasi: ditunda, karena butuh uji khusus untuk bahasa Jawa.
> **Jawab:**

## Terkait
[[M06 Pupuk & Nutrisi (Rekomendasi Fosfat)]] · [[M07 Kesuburan Tanah]] · [[U01 Web Admin & Back-office]]
