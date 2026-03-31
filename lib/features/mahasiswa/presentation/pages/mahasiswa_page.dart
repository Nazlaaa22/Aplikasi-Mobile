import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/mahasiswa_provider.dart';

class MahasiswaPage extends ConsumerWidget {
  const MahasiswaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mahasiswaAsync = ref.watch(mahasiswaProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Mahasiswa"),
      ),

      body: mahasiswaAsync.when(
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
                    backgroundColor: Colors.blue.shade400,
                    child: Text(
                      data.name[0].toUpperCase(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),

                  /// TITLE
                  title: Text(
                    data.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  /// SUBTITLE (ICON STYLE 🔥)
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),

                      /// EMAIL
                      Row(
                        children: [
                          const Icon(Icons.email,
                              size: 16, color: Colors.grey),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              data.email,
                              style: const TextStyle(fontSize: 13),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      /// DESKRIPSI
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
                              style:
                              const TextStyle(fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  /// ARROW
                  trailing: const Icon(Icons.arrow_forward_ios_rounded),
                ),
              );
            },
          );
        },
      ),
    );
  }
}