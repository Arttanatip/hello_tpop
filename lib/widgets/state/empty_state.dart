import 'package:flutter/material.dart';
import 'package:hello_tpop/providers/language_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class EmptyState extends ConsumerWidget {
  final IconData icon;
  final String? description;

  const EmptyState({
    super.key,
    this.icon = Icons.inbox_outlined,
    this.description,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(languageProvider);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white24, size: 56),
          const SizedBox(height: 12),
          Text(
            description ?? t.emptyStateDescription,
            style: const TextStyle(color: Colors.white38, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
