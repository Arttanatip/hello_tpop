import 'package:flutter/material.dart';
import 'package:hello_tpop/features/purchase/states/purchase_state.dart';
import 'package:hello_tpop/providers/language_provider.dart';
import 'package:hello_tpop/widgets/app_bar_widget.dart';
import 'package:hello_tpop/widgets/skeletons/purchase_skeleton.dart';
import 'package:hello_tpop/widgets/state/error_state.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

class PurchaseScreen extends ConsumerWidget {
  const PurchaseScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(purchaseProvider);
    final notify = ref.read(purchaseProvider.notifier);
    final f = NumberFormat('#,###', 'th');
    final t = ref.watch(languageProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBarWidget(title: t.appBarPurchase),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: RefreshIndicator(
          onRefresh: () async {
            await notify.getData();
          },
          child: state.when(
            init: () => const PurchaseSkeleton(),
            loading: () => const PurchaseSkeleton(),
            error: (reason) => ErrorState(message: reason),
            data: (state) => Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  color: state.isUrgent
                      ? const Color(0xFFE91E8C).withValues(alpha: 0.15)
                      : const Color(0xFF1A1A1A),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.timer_outlined,
                        size: 16,
                        color: state.isUrgent
                            ? const Color(0xFFE91E8C)
                            : Colors.white54,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        t.countdownLabel,
                        style: TextStyle(
                          color: state.isUrgent
                              ? const Color(0xFFE91E8C)
                              : Colors.white54,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        state.countdownText,
                        style: TextStyle(
                          color: state.isUrgent
                              ? const Color(0xFFE91E8C)
                              : Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      _buildSection(
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFFE91E8C),
                                    Color(0xFFFF6BA8),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.music_note,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    state.product?.data?.packageName ?? '',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${state.product?.data?.venue ?? ''}  •  ${state.product?.data?.date ?? ''}',
                                    style: TextStyle(
                                      color: Colors.white.withValues(
                                        alpha: 0.4,
                                      ),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildSection(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel(t.summarySectionTitle),
                            const SizedBox(height: 12),
                            ...state.selectedPackages.map((package) {
                              final qty = state.selected[package.id] ?? 0;
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          package.name ?? '',
                                          style: const TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                        Text(
                                          t.packagePriceRow
                                              .replaceAll(
                                                '{price}',
                                                f.format(package.price ?? 0),
                                              )
                                              .replaceAll('{qty}', '$qty'),
                                          style: TextStyle(
                                            color: Colors.white.withValues(
                                              alpha: 0.5,
                                            ),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Spacer(),
                                    Text(
                                      '฿${f.format((package.price ?? 0) * qty)}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                            const Divider(color: Color(0xFF2A2A2A), height: 20),
                            _buildFeeRow(
                              label: t.serviceFeeLabel,
                              amount: state.serviceFee,
                              f: f,
                            ),
                            const SizedBox(height: 6),
                            _buildFeeRow(
                              label: t.paymentFeeLabel,
                              amount: state.paymentFee,
                              f: f,
                            ),
                            const Divider(color: Color(0xFF2A2A2A), height: 20),
                            Row(
                              children: [
                                Text(
                                  t.totalLabel,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '฿${f.format(state.totalWithFees)}',
                                  style: const TextStyle(
                                    color: Color(0xFFE91E8C),
                                    fontWeight: FontWeight.w700,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildSection(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel(t.paymentMethodSectionTitle),
                            const SizedBox(height: 12),
                            ...PaymentMethod.values.map(
                              (method) => _buildPaymentMethodTile(
                                method: method,
                                isSelected: state.paymentMethod == method,
                                onTap: () => notify.selectPayment(method),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: state.whenOrNull(
        data: (s) => Container(
          color: const Color(0xFF111111),
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).padding.bottom + 16,
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0xFF222222))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.bottomBarItemCount
                            .replaceAll('{count}', '${s.totalQty}'),
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        '฿${f.format(s.totalWithFees)}',
                        style: const TextStyle(
                          color: Color(0xFFE91E8C),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      if (s.paymentMethod != null) notify.checkOut();
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 50,
                      decoration: BoxDecoration(
                        color: s.paymentMethod != null
                            ? const Color(0xFFE91E8C)
                            : const Color(0xFF222222),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          t.confirmPayment,
                          style: TextStyle(
                            color: s.paymentMethod != null
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.3),
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection({required Widget child}) => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
        ),
        child: child,
      );

  Widget _buildLabel(String text) => Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      );

  Widget _buildFeeRow({
    required String label,
    required double amount,
    required NumberFormat f,
  }) =>
      Row(
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 13,
            ),
          ),
          const Spacer(),
          Text(
            '฿${f.format(amount)}',
            style: const TextStyle(color: Colors.white, fontSize: 13),
          ),
        ],
      );

  Widget _buildPaymentMethodTile({
    required PaymentMethod method,
    required bool isSelected,
    required VoidCallback onTap,
  }) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFFE91E8C).withValues(alpha: 0.1)
                : const Color(0xFF111111),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFFE91E8C)
                  : Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: Row(
            children: [
              Text(
                method.label,
                style: TextStyle(
                  color: isSelected ? const Color(0xFFE91E8C) : Colors.white,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              const Spacer(),
              if (isSelected)
                const Icon(
                  Icons.check_circle,
                  color: Color(0xFFE91E8C),
                  size: 18,
                ),
            ],
          ),
        ),
      );
}
