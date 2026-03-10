import 'dart:io';

void main() {
  // Membuat Set dengan data awal
  Set<String> dataSet = {'a', 'b', 'c', 'd', 'e'};

  print('=== SEMUA DATA ===');
  int no = 1;
  for (String data in dataSet) {
    print('$no. $data');
    no++;
  }

  print('Total data: ${dataSet.length}');

  // Tambah data
  stdout.write('\nMasukkan data baru: ');
  String? dataBaru = stdin.readLineSync();

  // Tambah data duplicate
  dataSet.add(dataBaru!);
  print('Data "$dataBaru" berhasil ditambahkan!');

  // Hapus data
  stdout.write('\nMasukkan data yang ingin dihapus: ');
  String? hapusData = stdin.readLineSync();

  if (dataSet.contains(hapusData)) {
    dataSet.remove(hapusData);
    print('Data "$hapusData" berhasil dihapus!');
  } else {
    print('Data tidak ditemukan!');
  }

  // Cek data tertentu apakah ada
  stdout.write('\nMasukkan data yang ingin dicek: ');
  String? cekData = stdin.readLineSync();

  if (dataSet.contains(cekData)) {
    print('Data "$cekData" ada di Set!');
  } else {
    print('Data "$cekData" tidak ada di Set!');
  }

  // Hitung jumlah data
  print('\n=== HASIL AKHIR ===');
  no = 1;
  for (String data in dataSet) {
    print('$no. $data');
    no++;
  }
}