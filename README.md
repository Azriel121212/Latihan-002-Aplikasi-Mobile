# Latihan Dart - Sistem Diskon

Latihan pertemuan ke 2 menggunakan **Dart** untuk menghitung total pembayaran berdasarkan jumlah belanja dan status member.

## Deskripsi

Program menerapkan beberapa aturan diskon:

* Belanja minimal Rp100.000 mendapatkan diskon 10%.
* Member mendapatkan tambahan diskon 5%.
* Potongan diskon maksimal Rp25.000.

Kode saat ini memberi tambahan member hanya bila belanja minimal Rp100.000. Aturan member di bawah Rp100.000 perlu dipastikan oleh pemilik repo. PR ini tidak mengubah aturan itu.

Total belanja negatif ditolak dengan `ArgumentError`. Persen diskon di luar 0 sampai 100 juga ditolak.

## Kelompok

Deny Dermawan & Chairul Azriel

## Cara menjalankan

Perlu Dart SDK. Jalankan perintah ini dari folder repo:

```bash
dart run latihan002.dart
```

## Contoh output

```text
Skenario 1
Total Belanja: Rp80.000
Member: Tidak
Persen Diskon: 0%
Potongan: Rp0
Total Bayar: Rp80.000

Skenario 2
Total Belanja: Rp150.000
Member: Tidak
Persen Diskon: 10%
Potongan: Rp15.000
Total Bayar: Rp135.000

Skenario 3
Total Belanja: Rp150.000
Member: Ya
Persen Diskon: 15%
Potongan: Rp22.500
Total Bayar: Rp127.500

Skenario 4
Total Belanja: Rp300.000
Member: Ya
Persen Diskon: 15%
Potongan: Rp25.000
Total Bayar: Rp275.000

```
