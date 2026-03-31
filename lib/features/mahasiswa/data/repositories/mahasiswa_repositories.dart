import 'package:dio/dio.dart';
import '../models/mahasiswa_model.dart';

class MahasiswaRepository {
  final Dio _dio = Dio(
    BaseOptions(
      headers: {
        "Accept": "application/json",
        "User-Agent": "Mozilla/5.0",
      },
    ),
  );

  Future<List<MahasiswaModel>> getMahasiswaList() async {
    try {
      final response = await _dio.get(
        'https://jsonplaceholder.typicode.com/comments',
      );

      final List data = response.data;

      return data.map((e) => MahasiswaModel.fromJson(e)).toList();
    } catch (e) {
      print("ERROR MAHASISWA: $e");
      rethrow;
    }
  }
}