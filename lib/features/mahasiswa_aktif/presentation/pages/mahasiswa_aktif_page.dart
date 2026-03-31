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
        /// LOADING
        loading: () =>
        const Center(child: CircularProgressIndicator()),

        /// ERROR
        error: (e, _) => Center(
          child: Text("Error: $e"),
        ),

        /// DATA
        data: (list) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final data = list[index];

              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                margin: const EdgeInsets.only(bottom: 16),
                elevation: 3,

                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),

                  /// AVATAR
                  leading: CircleAvatar(
                    backgroundColor: Colors.green,
                    child: Text(
                      data.title[0].toUpperCase(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),

                  /// TITLE
                  title: Text(
                    data.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  /// SUBTITLE
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),

                      /// USER ID
                      Row(
                        children: [
                          const Icon(Icons.person,
                              size: 16, color: Colors.grey),
                          const SizedBox(width: 6),
                          Text("User ID: ${data.userId}"),
                        ],
                      ),

                      const SizedBox(height: 6),

                      /// BODY
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.description,
                              size: 16, color: Colors.grey),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              data.body,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  trailing:
                  const Icon(Icons.arrow_forward_ios_rounded),
                ),
              );
            },
          );
        },
      ),
    );
  }
}