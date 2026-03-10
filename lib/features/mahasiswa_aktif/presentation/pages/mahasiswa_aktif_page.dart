import 'package:flutter/material.dart';

class MahasiswaAktifPage extends StatelessWidget {
  const MahasiswaAktifPage({super.key});

  @override
  Widget build(BuildContext context) {

    final mahasiswaAktif = [
      {
        "nama": "Budi Santoso",
        "nim": "22010001",
        "status": "Aktif"
      },
      {
        "nama": "Siti Rahma",
        "nim": "22010002",
        "status": "Aktif"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mahasiswa Aktif"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mahasiswaAktif.length,
        itemBuilder: (context, index) {

          final mhs = mahasiswaAktif[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green,
                child: Text(
                  mhs["nama"]![0],
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(mhs["nama"]!),
              subtitle: Text("NIM: ${mhs["nim"]}"),
              trailing: const Chip(
                label: Text("Aktif"),
                backgroundColor: Colors.green,
              ),
            ),
          );
        },
      ),
    );
  }
}