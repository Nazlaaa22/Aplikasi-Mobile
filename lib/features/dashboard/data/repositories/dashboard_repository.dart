import '../models/dashboard_model.dart';

class DashboardRepository {

  /// Mendapatkan data dashboard
  Future<DashboardData> getDashboardData() async {

    // network delay
    await Future.delayed(const Duration(seconds: 1));

    // Data dummy
    return DashboardData(
      userName: 'Admin D4TI',
      lastUpdate: DateTime.now(),
      stats: [

        DashboardStats(
          title: 'Total Mahasiswa',
          value: '1,200',
          subtitle: 'Total Mahasiswa',
          percentage: 8.5,
          isIncrease: true,
        ),

        DashboardStats(
          title: 'Mahasiswa Aktif',
          value: '550',
          subtitle: 'Mahasiswa Aktif',
          percentage: 5.2,
          isIncrease: true,
        ),

        DashboardStats(
          title: 'Dosen',
          value: '60',
          subtitle: 'Total Dosen',
          percentage: 2.1,
          isIncrease: false,
        ),

        DashboardStats(
          title: 'Profile',
          value: '',
          subtitle: 'Admin Profile',
          percentage: 0,
          isIncrease: true,
        ),

      ],
    );
  }

  /// Refresh dashboard data
  Future<DashboardData> refreshDashboard() async {
    return getDashboardData();
  }

  /// Get specific stat by title
  Future<DashboardStats?> getStatByTitle(String title) async {
    final data = await getDashboardData();

    try {
      return data.stats.firstWhere((stat) => stat.title == title);
    } catch (e) {
      return null;
    }
  }
}