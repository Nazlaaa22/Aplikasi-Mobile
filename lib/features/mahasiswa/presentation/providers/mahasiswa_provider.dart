import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projekbaru/core/services/local_storage_service.dart';
import 'package:projekbaru/features/mahasiswa/data/models/mahasiswa_model.dart';
import 'package:projekbaru/features/mahasiswa/data/repositories/mahasiswa_repositories.dart';

/// REPOSITORY
final mahasiswaRepositoryProvider =
Provider<MahasiswaRepository>((ref) {
  return MahasiswaRepository();
});

/// LOCAL STORAGE
final localStorageServiceProvider =
Provider<LocalStorageService>((ref) {
  return LocalStorageService();
});

/// DATA TERSIMPAN
final savedMahasiswaProvider =
FutureProvider<List<Map<String, String>>>((ref) async {
  final storage = ref.watch(localStorageServiceProvider);
  return storage.getSavedUsers();
});

/// NOTIFIER
class MahasiswaNotifier
    extends StateNotifier<AsyncValue<List<MahasiswaModel>>> {
  final MahasiswaRepository _repository;
  final LocalStorageService _storage;

  MahasiswaNotifier(this._repository, this._storage)
      : super(const AsyncValue.loading()) {
    loadMahasiswa();
  }

  Future<void> loadMahasiswa() async {
    state = const AsyncValue.loading();
    try {
      final data = await _repository.getMahasiswaList();
      state = AsyncValue.data(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> refresh() async {
    await loadMahasiswa();
  }

  Future<void> saveMahasiswa(MahasiswaModel mhs) async {
    await _storage.addUserToSavedList(
      userId: mhs.id.toString(),
      username: mhs.title,
    );
  }
}

/// PROVIDER
final mahasiswaNotifierProvider =
StateNotifierProvider.autoDispose<MahasiswaNotifier,
    AsyncValue<List<MahasiswaModel>>>((ref) {
  final repo = ref.watch(mahasiswaRepositoryProvider);
  final storage = ref.watch(localStorageServiceProvider);
  return MahasiswaNotifier(repo, storage);
});