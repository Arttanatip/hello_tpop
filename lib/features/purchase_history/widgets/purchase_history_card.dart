import 'package:flutter/material.dart';
import 'package:hello_tpop/models/entity/order_history_entity.dart';
import 'package:hello_tpop/models/order_history_item_model.dart';
import 'package:hello_tpop/providers/language_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

class PurchaseHistoryCard extends ConsumerWidget {
  final OrderHistoryData data;

  const PurchaseHistoryCard({super.key, required this.data});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(languageProvider);
    final locale = ref.watch(localeProvider);

    final f = NumberFormat('#,###', locale.languageCode);
    final dateFmt = DateFormat('dd MMM yyyy', locale.languageCode);

    final active = data.status == OrderStatus.active.name;

    return GestureDetector(
      onTap: () {},
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: active
                ? const Color(0xFFE91E8C).withValues(alpha: 0.3)
                : Colors.white.withValues(alpha: 0.06),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    data.concertName ?? '',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: active
                        ? const Color(0xFFE91E8C).withValues(alpha: 0.15)
                        : Colors.white.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    active ? t.orderStatusActive : t.orderStatusExpired,
                    style: TextStyle(
                      color: active ? const Color(0xFFE91E8C) : Colors.white38,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${data.venue}  •  ${data.date}',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.4),
                fontSize: 12,
              ),
            ),
            const Divider(color: Color(0xFF2A2A2A), height: 20),
            Row(
              children: [
                Text(
                  t.orderPackageCount
                      .replaceAll('{count}', '${data.packages?.length ?? 0}'),
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5),
                    fontSize: 12,
                  ),
                ),
                const Spacer(),
                Text(
                  '฿${f.format(data.totalWithFees)}',
                  style: const TextStyle(
                    color: Color(0xFFE91E8C),
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              active
                  ? t.orderExpiredAt.replaceAll(
                      '{date}',
                      dateFmt.format(data.expiredAt ?? DateTime.now()),
                    )
                  : t.orderPurchasedAt.replaceAll(
                      '{date}',
                      dateFmt.format(data.purchasedAt ?? DateTime.now()),
                    ),
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.3),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
