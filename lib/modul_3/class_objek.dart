import 'dart:io';

class Mahasiswa {
  String? nama;
  String? nim;

  void tampilkanData() {
    print("Nama: ${nama ?? "Belum diisi"}");
    print("NIM: ${nim ?? "Belum diisi"}");
  }
}

//Extends
class MahasiswaAktif extends Mahasiswa {
  String? semester;

  void tampilkanMahasiswaAktif() {
    tampilkanData(); // ambil dari class Mahasiswa
    print("Semester: ${semester ?? "Belum diisi"}");
  }
}

class MahasiswaAlumni extends Mahasiswa {
  String? tahunLulus;

  void tampilkanMahasiswaAlumni() {
    tampilkanData(); // ambil dari class Mahasiswa
    print("Tahun Lulus: ${tahunLulus ?? "Belum diisi"}");
  }
}

// MIXIN
mixin BisaMengajar {
  void mengajar() {
    print("Sedang mengajar mahasiswa.");
  }
}
mixin BisaMeneliti {
  void meneliti() {
    print("Sedang melakukan penelitian.");
  }
}
mixin BisaAdministrasi {
  void administrasi() {
    print("Mengurus administrasi kampus.");
  }
}

class Dosen extends Mahasiswa
    with BisaMengajar, BisaMeneliti, BisaAdministrasi {}
class Fakultas extends Mahasiswa
    with BisaAdministrasi {}

void main() {

  print("=== MAHASISWA AKTIF ===");
  MahasiswaAktif aktif = MahasiswaAktif();
  aktif.nama = "Nazlatul Khoiriyah";
  aktif.nim = "434241133";
  aktif.semester = "4";
  aktif.tampilkanMahasiswaAktif();

  print("\n=== MAHASISWA ALUMNI ===");
  MahasiswaAlumni alumni = MahasiswaAlumni();
  alumni.nama = "Muhammad Labib";
  alumni.nim = "45345534";
  alumni.tahunLulus = "2024";
  alumni.tampilkanMahasiswaAlumni();

  print("\n=== DOSEN ===");
  Dosen dosen = Dosen();
  dosen.nama = "Pak Budi";
  dosen.nim = "D001";
  dosen.tampilkanData();
  dosen.mengajar();
  dosen.meneliti();
  dosen.administrasi();

  print("\n=== FAKULTAS ===");
  Fakultas fakultas = Fakultas();
  fakultas.nama = "Fakultas Teknik";
  fakultas.nim = "F001";
  fakultas.tampilkanData();
  fakultas.administrasi();
}