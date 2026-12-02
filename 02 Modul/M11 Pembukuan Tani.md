---
fase: Nanti
platform: [app-petani]
status: fix
tahap_owner: "1"
---
# M11 Pembukuan Tani (Usaha Tani Saya)

**Di prototipe:** alur 4 langkah Rencana → Biaya → Penjualan → Untung. Biaya per jenis (bibit, pupuk, obat, tenaga, sewa lahan, dll.). Hasilnya untung/rugi, harga pokok, titik impas. Buku kas hanya bisa ditambah; koreksi dicatat sebagai entri pembalik. Uang dihitung dengan angka tepat (bukan float).

**Kenapa ditunda:** di luar prioritas fase 1.

**Perlu dijelaskan ke owner:** owner menaruh modul ini di **Tahap 1** dan menjadikannya pintasan di beranda. Data tanaman dari [[M03 Musim Tanam]] fase 1 menjadi dasarnya nanti, dan pesanan pupuk dari [[M16 Pasar Input (E-commerce)]] bisa otomatis masuk sebagai biaya.

> [!success] Q-M11-1 · konfirmasi: owner
> Owner setuju pembukuan tani ditunda, padahal ada di Tahap 1 dokumen owner?
> **Jawab PM:** saya akan konfirmasi ke owner dulu terkait ini, tapi harusnya di fase selanjutnya aja ga sih, biar fokusannya di fase 1 itu production dulu, tapi lihat nanti saja
> **Analisis:** Sejalan dengan prioritas fase 1 di log 28 Nov. Bahan untuk owner: fase 1 sudah menyimpan data tanaman dan pesanan pupuk, jadi pembukuan nanti tinggal memakai data itu.
> **Konfirmasi:** iya nanti di fase selanjutnya aja
> **Hasil:** Pembukuan tani di fase berikutnya.
