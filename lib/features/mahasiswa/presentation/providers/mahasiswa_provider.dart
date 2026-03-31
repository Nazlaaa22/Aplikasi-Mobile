import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projekbaru/features/mahasiswa/data/models/mahasiswa_model.dart';
import 'package:projekbaru/features/mahasiswa/data/repositories/mahasiswa_repositories.dart';

final mahasiswaProvider =
FutureProvider<List<MahasiswaModel>>((ref) async {
  final repo = MahasiswaRepository();
  return repo.getMahasiswaList();
});