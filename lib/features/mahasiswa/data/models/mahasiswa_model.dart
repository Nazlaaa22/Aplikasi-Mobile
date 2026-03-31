class MahasiswaModel {
  final int id;
  final String title;
  final String body;

  MahasiswaModel({
    required this.id,
    required this.title,
    required this.body,
  });

  factory MahasiswaModel.fromJson(Map<String, dynamic> json) {
    return MahasiswaModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? '',
    );
  }
}