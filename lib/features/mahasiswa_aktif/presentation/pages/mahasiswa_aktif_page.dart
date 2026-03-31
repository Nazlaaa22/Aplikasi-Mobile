import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/mahasiswa_aktif_provider.dart';

class MahasiswaAktifPage extends ConsumerWidget {
  const MahasiswaAktifPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataAsync = ref.watch(mahasiswaAktifProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mahasiswa Aktif"),
      ),
      body: dataAsync.when(
        loading: () =>
        const Center(child: CircularProgressIndicator()),

        error: (e, _) => Center(
          child: Text("Error: $e"),
        ),

        data: (list) {
          if (list.isEmpty) {
            return const Center(
              child: Text("Belum ada mahasiswa aktif"),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final data = list[index];

              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.green,
                    child: Text(
                      (data['username'] ?? '-')[0].toUpperCase(),
                    ),
                  ),
                  title: Text(data['username'] ?? '-'),
                  subtitle: Text("ID: ${data['user_id']}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () async {
                      final storage =
                      ref.read(localStorageServiceProvider);

                      await storage.removeSavedUser(
                        data['user_id'] ?? '',
                      );

                      ref.invalidate(mahasiswaAktifProvider);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}