import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../providers/home_providers.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final occurrencesAsync = ref.watch(homeOccurrencesProvider);
    final currencyFormat = NumberFormat.currency(symbol: 'R\$ ');
    final dateFormat = DateFormat('dd/MM/yyyy');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gnomo'),
      ),
      body: occurrencesAsync.when(
        data: (occurrences) {
          if (occurrences.isEmpty) {
            return const Center(child: Text('No occurrences found'));
          }

          return ListView.separated(
            itemCount: occurrences.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final occurrence = occurrences[index];
              return ListTile(
                title: Text(occurrence.titleSnapshot),
                subtitle: Text(
                  'Due: ${dateFormat.format(occurrence.dueDate)}\n'
                  'Status: ${occurrence.status.name.toUpperCase()}',
                ),
                isThreeLine: true,
                trailing: Text(currencyFormat.format(occurrence.valueSnapshot)),
              );
            },
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              error.toString(),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
