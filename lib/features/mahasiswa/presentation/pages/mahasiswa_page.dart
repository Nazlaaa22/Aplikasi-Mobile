import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/mahasiswa_provider.dart';

class MahasiswaPage extends ConsumerWidget {
  const MahasiswaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mahasiswaAsync = ref.watch(mahasiswaNotifierProvider);
    final savedUsers = ref.watch(savedMahasiswaProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Mahasiswa"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.invalidate(mahasiswaNotifierProvider);
            },
          ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔥 DATA TERSIMPAN
          savedUsers.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(),
            ),

            error: (e, _) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text("Error: $e"),
            ),

            data: (users) {
              if (users.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text("Belum ada data tersimpan"),
                );
              }

              return Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Data Tersimpan di Local Storage",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),

                    ...users.map((u) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text("• ${u['username']}"),
                      );
                    }),
                  ],
                ),
              );
            },
          ),

          /// 🔥 LIST DATA API
          Expanded(
            child: mahasiswaAsync.when(
              loading: () =>
              const Center(child: CircularProgressIndicator()),

              error: (e, _) => Center(
                child: Text("Error: $e"),
              ),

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
                            data.title[0].toUpperCase(),
                            style:
                            const TextStyle(color: Colors.white),
                          ),
                        ),

                        /// TITLE
                        title: Text(
                          data.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        /// BODY
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            data.body,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        /// 🔥 SAVE BUTTON
                        trailing: IconButton(
                          icon: const Icon(Icons.save),
                          onPressed: () async {
                            await ref
                                .read(mahasiswaNotifierProvider.notifier)
                                .saveMahasiswa(data);

                            /// refresh saved list
                            ref.invalidate(savedMahasiswaProvider);

                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Berhasil disimpan ke local storage"),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}