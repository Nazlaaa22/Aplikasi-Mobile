import 'dart:io';

void main() {
  List<String> dataList = [];
  print('Data list kosong: $dataList');

  int count = 0;
  while (count <= 0) {
    stdout.write('Masukkan jumlah list: ');
    String? input = stdin.readLineSync();
    try {
      count = int.parse(input!);
      if (count <= 0) {
        print('Masukkan angka lebih dari 0!');
      }
    } catch (e) {
      print('Input tidak valid! Masukkan angka yang benar.');
    }
  }

  for (int i=0; i < count; i++) {
    stdout.write('data ke-${i + 1}: ');
    String x =stdin.readLineSync()!;
    dataList.add(x);
  }
  
  print('Data list:');
  print(dataList);

  // Tampil berdasarkan index tertentu
  stdout.write('\nMasukkan index yang ingin ditampilkan: ');
  int tampilIndex = int.parse(stdin.readLineSync()!);
  print('Data pada index $tampilIndex: ${dataList[tampilIndex]}');

  // Ubah berdasarkan index tertentu
  stdout.write('\nMasukkan index yang ingin diubah: ');
  int ubahIndex = int.parse(stdin.readLineSync()!);
  stdout.write('Masukkan data baru: ');
  String? dataBaru = stdin.readLineSync();
  dataList[ubahIndex] = dataBaru!;

  // Hapus berdasarkan index tertentu
  stdout.write('\nMasukkan index yang ingin dihapus: ');
  int hapusIndex = int.parse(stdin.readLineSync()!);
  dataList.removeAt(hapusIndex);

  // Tampilkan hasil akhir
  print('\n=== HASIL AKHIR ===');
  for (int i = 0; i < dataList.length; i++) {
    print('Index $i: ${dataList[i]}');
  }
}
