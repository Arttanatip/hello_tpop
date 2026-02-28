import 'package:flutter/material.dart';
import 'package:hello_tpop/models/entity/package_item_entity.dart';
import 'package:intl/intl.dart';

class PackageSelectCard extends StatelessWidget {
  final PackageItemData item;
  final int quantity;
  final Function(int id) onIncrement;
  final Function(int id) onDecrement;

  const PackageSelectCard({
    super.key,
    required this.item,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final f = NumberFormat('#,###', 'th');
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color:
              quantity > 0
                  ? const Color(0xFFFF2D78)
                  : Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                item.name ?? '',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                '฿${f.format(item.price ?? 0)}',
                style: const TextStyle(
                  color: Color(0xFFFF2D78),
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            item.description ?? '',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.4),
              fontSize: 12,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _StepButton(
                icon: Icons.remove,
                onTap: quantity > 0 ? () => onDecrement(item.id ?? 0) : null,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Text(
                  '$quantity',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              _StepButton(
                icon: Icons.add,
                onTap: () => onIncrement(item.id ?? 0),
                active: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final bool active;

  const _StepButton({required this.icon, this.onTap, this.active = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color:
              active
                  ? const Color(0xFFFF2D78)
                  : const Color(
                    0xFFFF2D78,
                  ).withValues(alpha: onTap != null ? 0.2 : 0.05),
        ),
        child: Icon(
          icon,
          size: 15,
          color: Colors.white.withValues(alpha: onTap != null ? 1 : 0.2),
        ),
      ),
    );
  }
}
