import 'package:flutter/material.dart';

class MahasiswaPage extends StatelessWidget {
  const MahasiswaPage({super.key});

  @override
  Widget build(BuildContext context) {

    final mahasiswaList = [
      {
        "nama": "Budi Santoso",
        "nim": "22010001",
        "email": "budi@kampus.ac.id",
        "prodi": "Teknik Informatika"
      },
      {
        "nama": "Siti Rahma",
        "nim": "22010002",
        "email": "siti@kampus.ac.id",
        "prodi": "Teknik Informatika"
      },
      {
        "nama": "Andi Pratama",
        "nim": "22010003",
        "email": "andi@kampus.ac.id",
        "prodi": "Teknik Informatika"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Mahasiswa"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mahasiswaList.length,
        itemBuilder: (context, index) {

          final mhs = mahasiswaList[index];

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  mhs["nama"]![0],
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: Colors.blue,
              ),
              title: Text(mhs["nama"]!),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("NIM: ${mhs["nim"]}"),
                  Text(mhs["email"]!),
                  Text(mhs["prodi"]!),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded),
            ),
          );
        },
      ),
    );
  }
}