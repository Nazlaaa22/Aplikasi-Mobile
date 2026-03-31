import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/mahasiswa_aktif_repositories.dart';
import '../../data/models/mahasiswa_aktif_model.dart';

final mahasiswaAktifProvider =
FutureProvider<List<MahasiswaAktifModel>>((ref) async {
  final repo = MahasiswaAktifRepository();
  return repo.getMahasiswaAktif();
});