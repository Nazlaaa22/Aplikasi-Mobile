import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projekbaru/core/services/local_storage_service.dart';

final localStorageServiceProvider =
Provider<LocalStorageService>((ref) {
  return LocalStorageService();
});

final mahasiswaAktifProvider =
FutureProvider<List<Map<String, String>>>((ref) async {
  final storage = ref.watch(localStorageServiceProvider);
  return storage.getSavedUsers();
});