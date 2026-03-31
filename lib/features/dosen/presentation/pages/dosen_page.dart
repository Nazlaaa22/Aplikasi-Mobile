import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projekbaru/core/widgets/common_widgets.dart';
import 'package:projekbaru/features/dosen/data/models/dosen_model.dart';
import 'package:projekbaru/features/dosen/presentation/providers/dosen_provider.dart';

class DosenPage extends ConsumerWidget {
  const DosenPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dosenState = ref.watch(dosenNotifierProvider);
    final savedUsers = ref.watch(savedUsersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Dosen'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              ref.invalidate(dosenNotifierProvider);
            },
          ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// =========================
          /// SAVED USERS SECTION
          /// =========================
          _SavedUserSection(savedUsers: savedUsers, ref: ref),

          /// TITLE
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text(
              'Daftar Dosen',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),

          /// =========================
          /// LIST DOSEN
          /// =========================
          Expanded(
            child: dosenState.when(
              loading: () => const LoadingWidget(),

              error: (error, stack) => CustomErrorWidget(
                message: 'Gagal memuat data dosen: ${error.toString()}',
                onRetry: () {
                  ref.read(dosenNotifierProvider.notifier).refresh();
                },
              ),

              data: (dosenList) {
                return _DosenListWithSave(
                  dosenList: dosenList,
                  onRefresh: () {
                    ref.invalidate(dosenNotifierProvider);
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







/// =================================
/// SECTION: SAVED USERS
/// =================================
class _SavedUserSection extends ConsumerWidget {
  final AsyncValue<List<Map<String, String>>> savedUsers;
  final WidgetRef ref;

  const _SavedUserSection({
    required this.savedUsers,
    required this.ref,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// HEADER
          Row(
            children: [
              const Icon(Icons.storage, size: 16),
              const SizedBox(width: 6),
              const Text(
                'Data Tersimpan di Local Storage',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const Spacer(),

              /// BUTTON CLEAR
              savedUsers.maybeWhen(
                data: (users) => users.isNotEmpty
                    ? TextButton.icon(
                  onPressed: () async {
                    await ref
                        .read(dosenNotifierProvider.notifier)
                        .clearSavedUsers();

                    ref.invalidate(savedUsersProvider);

                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Semua data dihapus"),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  label: const Text(
                    "Hapus Semua",
                    style: TextStyle(color: Colors.red),
                  ),
                )
                    : const SizedBox(),
                orElse: () => const SizedBox(),
              ),
            ],
          ),

          const SizedBox(height: 8),

          /// CONTENT
          savedUsers.when(
            loading: () => const LinearProgressIndicator(),

            error: (_, __) => const Text(
              "Gagal membaca data",
              style: TextStyle(color: Colors.red),
            ),

            data: (users) {
              if (users.isEmpty) {
                return const Text(
                  "Belum ada data tersimpan",
                  style: TextStyle(color: Colors.grey),
                );
              }

              return Container(
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: users.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final user = users[index];

                    return ListTile(
                      dense: true,
                      leading: CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.green.shade100,
                        child: Text(
                          user['username']?[0].toUpperCase() ?? '?',
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                      title: Text(user['username'] ?? '-'),
                      subtitle: Text("ID: ${user['user_id']}"),

                      trailing: IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () async {
                          await ref
                              .read(dosenNotifierProvider.notifier)
                              .removeSavedUser(user['user_id'] ?? '');

                          ref.invalidate(savedUsersProvider);

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("${user['username']} dihapus"),
                              ),
                            );
                          }
                        },
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}







/// =================================
/// LIST DOSEN + SAVE BUTTON
/// =================================
class _DosenListWithSave extends ConsumerWidget {
  final List<DosenModel> dosenList;
  final VoidCallback onRefresh;

  const _DosenListWithSave({
    required this.dosenList,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RefreshIndicator(
      onRefresh: () async => onRefresh(),
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: dosenList.length,
        itemBuilder: (context, index) {
          final dosen = dosenList[index];

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                child: Text('${dosen.id}'),
              ),
              title: Text(dosen.name),
              subtitle: Text(
                '@${dosen.username} • ${dosen.email}\n${dosen.address.city}',
              ),

              /// BUTTON SAVE
              trailing: IconButton(
                icon: const Icon(Icons.save, size: 18),
                onPressed: () async {
                  await ref
                      .read(dosenNotifierProvider.notifier)
                      .saveSelectedDosen(dosen);

                  ref.invalidate(savedUsersProvider);

                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            "${dosen.username} berhasil disimpan"),
                      ),
                    );
                  }
                },
              ),
            ),
          );
        },
      ),
    );
  }
}