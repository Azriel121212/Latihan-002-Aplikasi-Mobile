void main() {
  tampilkanSkenario(1, 80000, false);
  tampilkanSkenario(2, 150000, false);
  tampilkanSkenario(3, 150000, true);
  tampilkanSkenario(4, 300000, true);
}

void tampilkanSkenario(int nomor, int totalBelanja, bool member) {
  int persenDiskon = hitungPersenDiskon(totalBelanja, member);
  int potongan = hitungPotongan(totalBelanja, persenDiskon);
  int totalBayar = hitungTotalBayar(totalBelanja, member);

  print("Skenario $nomor");
  print("Total Belanja: ${formatRupiah(totalBelanja)}");
  print("Member: ${member ? 'Ya' : 'Tidak'}");
  print("Persen Diskon: $persenDiskon%");
  print("Potongan: ${formatRupiah(potongan)}");
  print("Total Bayar: ${formatRupiah(totalBayar)}");
  print("");
}

// Fungsi untuk menentukan persentase diskon
int hitungPersenDiskon(int totalBelanja, bool member) {
  if (totalBelanja < 0) {
    throw ArgumentError.value(
      totalBelanja,
      'totalBelanja',
      'Total belanja tidak boleh negatif',
    );
  }

  int persenDiskon = 0;

  // BR-01
  // Jika total belanja >= 100.000, berikan diskon 10%
  if (totalBelanja >= 100000) {
    persenDiskon = 10;

    // BR-02
    // Jika pelanggan adalah member, tambahkan diskon 5%
    if (member) {
      persenDiskon += 5;
    }
  }

  return persenDiskon;
}

// Fungsi untuk menghitung nominal potongan
int hitungPotongan(int totalBelanja, int persenDiskon) {
  if (totalBelanja < 0) {
    throw ArgumentError.value(
      totalBelanja,
      'totalBelanja',
      'Total belanja tidak boleh negatif',
    );
  }
  if (persenDiskon < 0 || persenDiskon > 100) {
    throw ArgumentError.value(
      persenDiskon,
      'persenDiskon',
      'Persen diskon harus antara 0 sampai 100',
    );
  }

  int potongan = totalBelanja * persenDiskon ~/ 100;

  // BR-03
  // Jika potongan > 25.000, batasi maksimal 25.000
  if (potongan > 25000) {
    potongan = 25000;
  }

  return potongan;
}

// Fungsi untuk menghitung total bayar
int hitungTotalBayar(int totalBelanja, bool member) {
  // Hitung persentase diskon
  int persenDiskon = hitungPersenDiskon(totalBelanja, member);

  // Hitung nominal potongan
  int potongan = hitungPotongan(totalBelanja, persenDiskon);

  return totalBelanja - potongan;
}

String formatRupiah(int nilai) {
  String angka = nilai.toString();
  String hasil = '';
  while (angka.length > 3) {
    hasil = '.${angka.substring(angka.length - 3)}$hasil';
    angka = angka.substring(0, angka.length - 3);
  }
  return 'Rp$angka$hasil';
}
