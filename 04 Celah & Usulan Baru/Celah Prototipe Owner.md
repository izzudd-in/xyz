# Celah Prototipe Owner

Hal-hal yang belum disiapkan di prototipe dan dokumen owner. Celah yang khusus satu modul ditulis di bagian "Celah" catatan modulnya. Di sini hanya yang menyangkut banyak modul.

## 1. Penghambat: harus ada sebelum atau selama pengerjaan
| Celah | Dampak kalau tidak ada | Siapa | Paling lambat |
|---|---|---|---|
| Kadar P₂O₅ resmi PrimePhos | Kalkulator pupuk tidak bisa menghitung jumlah karung | Owner (lab) | 8 Jan 2027 |
| Tabel acuan dosis per tanaman | Rekomendasi tidak bisa dibuat | Agronom owner | 8 Jan 2027 |
| Data uji coba PrimePhos yang sudah ada (Q-M06-7) | Tabel dosis tanpa bukti lapangan, tidak ada contoh hasil untuk petani | Owner | 18 Des 2026 |
| Persetujuan Kebijakan Privasi & Syarat Layanan | Tidak bisa rilis di Google Play | Owner (direksi) | 5 Feb 2027 |
| Dokumen badan usaha untuk akun Google Play organisasi | Rilis bisa tertunda | Owner | 8 Des 2026 |
| Akun layanan atas nama PT MGI | Serah terima repot | Owner + Anda | 8 Des 2026 |
| Penyedia OTP (WhatsApp/SMS) | Petani tidak bisa masuk | Anda | 18 Des 2026 |
| Petugas/kader uji coba & HP-nya | Verifikasi tidak bisa diuji di lapangan | Owner | 29 Jan 2027 |

## 2. Peran yang belum ada
- **Admin operasional MGI.** Lihat [[U01 Web Admin & Back-office]].
- **Manajer wilayah** (tujuan eskalasi petugas) disebut di prototipe, tapi tidak punya layar. Di fase 1 perannya diambil admin.

## 3. Hal operasional
- **Layanan pelanggan:** ke mana petani mengadu kalau pesanan bermasalah atau tidak bisa masuk? Usulan: tombol WhatsApp ke nomor CS MGI.
- **Pelatihan** petugas/kader dan petani uji coba. Siapa yang melatih?
- **Ukuran berhasil uji coba** belum ditulis (Q-M25-1).
- **Setelah 2 bulan:** siapa yang merawat aplikasi, memperbaiki bug, dan memperbarui server? Lihat [[Estimasi & Harga]] bagian garansi & perawatan.

## 4. Asumsi dokumen owner yang perlu diluruskan
- **Bagian 12 dokumen owner menulis "Penulis kode: Claude Code, pengawas: satu programmer paruh waktu."** Owner membayangkan kodenya ditulis AI dan cukup diawasi satu orang paruh waktu. Ini perlu dibahas terbuka karena memengaruhi harga yang dianggap wajar. Pekerjaan yang tetap butuh manusia: analisis, keputusan desain, pemeriksaan keamanan & RLS, uji di HP dan di lapangan, rilis, dan tanggung jawab kalau ada masalah.
- **Pembagian tahap owner (§11) berbeda dengan prioritas fase 1.** Toko input ada di Tahap 3, AI dan aplikasi petugas di Tahap 2, sedangkan Usaha tani (pembukuan) ada di Tahap 1 tapi di sini ditunda. Perlu disepakati ulang. Lihat kolom "Tahap di dok. owner" di [[00 Beranda]].
- **Waktu:** rilis uji coba kini **22 Feb 2027** (Q-BY-6). Rekomendasi pupuk dasar paling berguna menjelang olah tanah. Kalau olah tanah musim berikutnya di Kemlagi jatuh sekitar Maret, rekomendasi masih sempat dipakai. Perlu dikonfirmasi owner (Q-CL-3).

## Pertanyaan
> [!success] Q-CL-1 · konfirmasi: owner
> Siapa **penanggung jawab dari pihak owner** yang menyiapkan item penghambat di tabel 1?
> **Jawab PM:** ini akan saya lakukan juga selaku developer, jadi nantinya yang mengurus ini juga saya, bukan hanya code saja, tapi sistem analis dan juga persiapan dokumen atau apapun itu include di saya juga
> **Analisis:** Pengurusan dan koordinasi bisa dipegang PM, tetapi **isi** penghambat utama tetap harus datang dari pihak lain: kadar P₂O₅ dari lab, tabel dosis dari agronom, dan persetujuan kebijakan privasi dari direksi MGI. Yang perlu dari owner: siapa pemberi data atau penanda tangan untuk tiap item. Pekerjaan non-kode ini (koordinasi, dokumen, akun) ikut dihitung di harga.
> **Konfirmasi:**iya benar
> **Hasil:** Koordinasi dipegang PM. Isi datanya tetap dari lab, agronom, dan owner.

> [!success] Q-CL-2 · konfirmasi: owner
> Setelah rilis, siapa yang menjadi **CS untuk petani**?
> **Jawab PM:** nanti dari tim mgi termasuk saya dan juga beberapa kenalan dari petani langsung cuman ini di tahap pengenalan awal saja, sepertinya kalo udah running auto pilot nanti akan ngehire orang
> **Analisis:** Tombol CS ([[Ide Fitur Lanjutan]]) butuh **satu nomor WhatsApp atas nama MGI**, bukan nomor pribadi, supaya mudah dialihkan ke staf CS nanti. Masa "pengenalan awal" sebaiknya diberi batas, misalnya selama uji coba. Kalau PM tetap menjadi CS setelah masa garansi, itu masuk layanan bulanan terpisah ([[Estimasi & Harga]]).
> **Konfirmasi:** masih belum ada CS dari wa, jadi cs secara ga lagsung itu dari petugasnya, karena scope pengguna petaninya juga bukan yang umum, tapi yang sudah di organize oleh kita, jadi usernya itu khusus
> **Hasil:** Tidak ada CS WhatsApp. CS dijalankan petugas, karena penggunanya petani anggota yang sudah diorganisasi. Tombol CS dihapus dari fase 1.

> [!success] Q-CL-3 · konfirmasi: owner
> Kapan petani Kemlagi biasanya mulai **olah tanah dan tanam** di musim berikutnya? Ini menentukan kapan rekomendasi pupuk dasar benar-benar dipakai.
> **Jawab PM:** oke akan saya konfirmasi lagi nanti ke owner, soalnya belum tau tanggal pastinya
> **Analisis:** Masih terbuka. Jawabannya menentukan apakah rekomendasi pupuk dasar sempat dipakai setelah rilis uji coba (rencana 22 Feb 2027). Kalau olah tanah berikutnya jatuh sebelum akhir Februari, uji rekomendasi di lapangan baru terjadi di musim sesudahnya.
> **Konfirmasi:** masih masa tanam sekarang, paling ya bulan depan atau februari
> **Hasil:** Sekarang masih masa tanam. Olah tanah/tanam berikutnya sekitar **Januari atau Februari 2027**. Risiko: rilis uji coba 22 Feb bisa terlambat untuk pupuk dasar musim itu, jadi uji lapangan rekomendasi mungkin baru terjadi di musim sesudahnya.

> [!success] Q-CL-4 · untuk: Anda
> Asumsi "Claude Code penulis kode" mau dibahas **terbuka di rapat**, atau cukup lewat struktur harga? Rekomendasi: terbuka. Jelaskan bahwa AI mempercepat penulisan kode, tapi harga membayar analisis, keputusan, pengujian, dan tanggung jawab.
> **Jawab:** iya benar nanti dibahas juga di rapat
> **Hasil:** Dibahas terbuka di rapat, di topik harga: AI mempercepat penulisan kode, tetapi harga membayar analisis, keputusan, pengujian, dan tanggung jawab.
