import 'package:flutter/material.dart';
import 'package:hello_tpop/providers/language_provider.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hello_tpop/features/package_selection/states/package_selection_state.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

class PackageSelectBottomBar extends HookConsumerWidget {
  final PackageSelectionState state;
  final VoidCallback onTapCheckout;

  const PackageSelectBottomBar({
    super.key,
    required this.state,
    required this.onTapCheckout,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = NumberFormat('#,###', 'th');
    final expanded = useState(false);
    final controller = useAnimationController(
      duration: const Duration(milliseconds: 250),
    );
    final fade = CurvedAnimation(parent: controller, curve: Curves.easeInOut);

    final selected = state.selected ?? {};
    final selectedPackages = state.selectedPackages;
    final totalQty = state.totalQty;
    final grandTotal = state.grandTotal;

    final t = ref.watch(languageProvider);

    useEffect(() {
      if (totalQty > 0) {
        expanded.value = true;
        controller.forward();
      } else {
        expanded.value = false;
        controller.reverse();
      }
      return null;
    }, [totalQty],);

    void toggleExpanded() {
      expanded.value = !expanded.value;
      expanded.value ? controller.forward() : controller.reverse();
    }

    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).padding.bottom + 16,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF111111),
        border: Border(top: BorderSide(color: Color(0xFF222222))),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// expanded section
          SizeTransition(
            sizeFactor: fade,
            child: Column(
              children: [
                ...selectedPackages.map((z) {
                  final qty = selected[z.id] ?? 0;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        Text(
                          z.name ?? '',
                          style: const TextStyle(color: Colors.white),
                        ),
                        const Spacer(),
                        Text(
                          '฿${f.format(z.price)} × $qty',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.4),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                const Divider(color: Color(0xFF222222), height: 16),
              ],
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: totalQty > 0 ? toggleExpanded : null,
                child: AnimatedRotation(
                  turns: expanded.value ? 0.5 : 0,
                  duration: const Duration(milliseconds: 250),
                  child: Icon(
                    Icons.keyboard_arrow_up,
                    color:
                        totalQty > 0
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.2),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  totalQty > 0 ? t.bottomBarItemCount.replaceAll('{count}', '$totalQty') : t.bottomBarNoSelection,
                  style: TextStyle(
                    color:
                        totalQty > 0
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.3),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '฿${f.format(grandTotal)}',
                style: const TextStyle(
                  color: Color(0xFFE91E8C),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () {
                  if (totalQty > 0) {
                    onTapCheckout.call();
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color:
                        totalQty > 0
                            ? const Color(0xFFE91E8C)
                            : const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    t.bottomBarCheckout,
                    style: TextStyle(
                      color:
                          totalQty > 0
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.3),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
