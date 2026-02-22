import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../l10n/app_localizations.dart';
import 'provider/history_provider.dart';

class HistoryPage extends ConsumerWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context)!;
    final historyState = ref.watch(historyProvider);

    return Scaffold(
      appBar: AppBar(title: Text(strings.titleHistory), centerTitle: true),
      body: SafeArea(
        child: historyState.when(
          // 1. Data State
          data: (history) {
            if (history.isEmpty) {
              return Center(child: Text(strings.noHistory));
            }

            return RefreshIndicator(
              onRefresh: () => ref.read(historyProvider.notifier).getHistory(),
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 10),
                itemCount: history.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) {
                  final item = history[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 20,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 5,
                                horizontal: 10,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.blueAccent,
                              ),
                              child: Text(
                                item.type == "clock-in"
                                    ? strings.navClockIn.toUpperCase()
                                    : strings.navClockOut.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              DateFormat.yMMMMd().format(item.createdAt),
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 5,
                                horizontal: 10,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: item.status == "Approved"
                                    ? Colors.green
                                    : Colors.red,
                              ),
                              child: Text(
                                item.status == "Approved"
                                    ? strings.approved
                                    : strings.rejected,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              DateFormat.Hm().format(item.createdAt),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
          // 2. Loading State
          loading: () => const Center(child: CircularProgressIndicator()),
          // 3. Error State
          error: (error, stack) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: $error'),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () =>
                      ref.read(historyProvider.notifier).getHistory(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
