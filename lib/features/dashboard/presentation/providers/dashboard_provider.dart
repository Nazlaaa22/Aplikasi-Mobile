import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/dashboard_model.dart';
import '../../data/repositories/dashboard_repository.dart';

/// Provider repository
final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository();
});

/// FutureProvider untuk fetch data dashboard
final dashboardDataProvider =
FutureProvider.autoDispose<DashboardData>((ref) async {
  final repository = ref.watch(dashboardRepositoryProvider);
  return repository.getDashboardData();
});

/// StateNotifier untuk mengelola state dashboard
class DashboardNotifier extends StateNotifier<AsyncValue<DashboardData>> {
  final DashboardRepository _repository;

  DashboardNotifier(this._repository)
      : super(const AsyncValue.loading()) {
    loadDashboard();
  }

  /// Load data dashboard
  Future<void> loadDashboard() async {
    state = const AsyncValue.loading();
    try {
      final data = await _repository.getDashboardData();
      state = AsyncValue.data(data);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  /// Refresh dashboard
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    try {
      final data = await _repository.refreshDashboard();
      state = AsyncValue.data(data);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  /// Update user name
  void updateUserName(String newName) {
    state.whenData((data) {
      state = AsyncValue.data(
        data.copyWith(userName: newName),
      );
    });
  }
}

/// Provider untuk DashboardNotifier
final dashboardNotifierProvider = StateNotifierProvider.autoDispose<
    DashboardNotifier, AsyncValue<DashboardData>>((ref) {
  final repository = ref.watch(dashboardRepositoryProvider);
  return DashboardNotifier(repository);
});

/// Provider untuk stat yang dipilih
final selectedStatIndexProvider = StateProvider<int>((ref) => 0);

/// Theme mode provider
final themeModeProvider = StateProvider<bool>((ref) => false);