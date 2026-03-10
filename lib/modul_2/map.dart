import 'dart:io';

void main() {
  // INPUT SINGLE MAHASISWA
  Map<String, dynamic> mahasiswa = {};

  print('=== INPUT DATA MAHASISWA ===');

  stdout.write('Masukkan NIM: ');
  mahasiswa['nim'] = stdin.readLineSync();

  stdout.write('Masukkan Nama: ');
  mahasiswa['nama'] = stdin.readLineSync();

  stdout.write('Masukkan Jurusan: ');
  mahasiswa['jurusan'] = stdin.readLineSync();

  stdout.write('Masukkan IPK: ');
  mahasiswa['ipk'] = stdin.readLineSync();

  print('\nData Mahasiswa: $mahasiswa');

  // INPUT MULTIPLE MAHASISWA
  print('\n=== INPUT MULTIPLE MAHASISWA ===');

  stdout.write('Masukkan jumlah mahasiswa: ');
  int jumlah = int.parse(stdin.readLineSync()!);

  List<Map<String, dynamic>> daftarMahasiswa = [];

  for (int i = 0; i < jumlah; i++) {
    print('\n--- Mahasiswa ke-${i + 1} ---');

    Map<String, dynamic> mhs = {};

    stdout.write('Masukkan NIM: ');
    mhs['nim'] = stdin.readLineSync();

    stdout.write('Masukkan Nama: ');
    mhs['nama'] = stdin.readLineSync();

    stdout.write('Masukkan Jurusan: ');
    mhs['jurusan'] = stdin.readLineSync();

    stdout.write('Masukkan IPK: ');
    mhs['ipk'] = stdin.readLineSync();

    daftarMahasiswa.add(mhs);
  }

  print('\n=== SEMUA DATA MAHASISWA ===');
  for (var mhs in daftarMahasiswa) {
    print(mhs);
  }
}