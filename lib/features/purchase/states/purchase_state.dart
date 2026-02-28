import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_tpop/app/router.dart';
import 'package:hello_tpop/models/base_state.dart';
import 'package:hello_tpop/models/entity/package_item_entity.dart';
import 'package:hello_tpop/models/entity/product_entity.dart';
import 'package:hello_tpop/providers/cart_provider.dart';
import 'package:hello_tpop/providers/language_provider.dart';
import 'package:hello_tpop/utils/app_loading.dart';

enum PaymentMethod { creditCard, promptPay, trueMoney, rabbitLinePay }

extension PaymentMethodExt on PaymentMethod {
  String get label {
    switch (this) {
      case PaymentMethod.creditCard:
        return 'บัตรเครดิต / เดบิต';
      case PaymentMethod.promptPay:
        return 'PromptPay';
      case PaymentMethod.trueMoney:
        return 'TrueMoney Wallet';
      case PaymentMethod.rabbitLinePay:
        return 'Rabbit LINE Pay';
    }
  }
}

final purchaseProvider =
    StateNotifierProvider.autoDispose<PurchaseNotify, BaseState<PurchaseState>>(
        (ref) {
  return PurchaseNotify(ref: ref);
});

class PurchaseNotify extends StateNotifier<BaseState<PurchaseState>> {
  final Ref ref;
  late PurchaseState model;
  Timer? _timer;
  late DateTime _expireAt;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  PurchaseNotify({required this.ref}) : super(const BaseState.init()) {
    model = PurchaseState.init();
    getData();
  }

  Future<void> getData() async {
    state = const BaseState.loading();

    // เรียกข้อมูลที่ mock ไว้ครับ
    final cart = ref.read(cartProvider);
    model = model.copyWith(
      product: cart.product,
      selectedPackages: cart.selectedPackages,
      selected: cart.selected,
    );
    await Future.delayed(const Duration(milliseconds: 2000));
    state = BaseState.data(data: model);
    _startCountdown();
  }

  // ขอ mock expireAt 15 นาทีนะครับ
  void _startCountdown() {
    _expireAt = DateTime.now().add(const Duration(minutes: 15));
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      final remaining = _expireAt.difference(DateTime.now()).inSeconds;
      if (remaining <= 0) {
        _timer?.cancel();
        model = model.copyWith(remainingSeconds: 0);
        state = BaseState.data(data: model);
        appRouter.pop();
      } else {
        model = model.copyWith(remainingSeconds: remaining);
        state = BaseState.data(data: model);
      }
    });
  }

  void selectPayment(PaymentMethod method) {
    model = model.copyWith(paymentMethod: method);
    state = BaseState.data(data: model);
  }

  void checkOut() async {
    final t = ref.read(languageProvider);
    _timer?.cancel();

    AppLoading.show(t.loadingPayment);
    await Future.delayed(const Duration(milliseconds: 2000));
    AppLoading.dismiss();

    // กรณี place order สำเร็จแล้ว เพื่อไม่ให้กด back กลับมาหน้า purchase ได้อีกครั้งครับ
    appRouter.pushReplacement(AppRoute.purchaseHistory);
  }
}

class PurchaseState {
  final ProductEntity? product;
  final List<PackageItemData> selectedPackages;
  final Map<int, int> selected;
  final PaymentMethod? paymentMethod;
  final int remainingSeconds;

  PurchaseState({
    this.product,
    this.selectedPackages = const [],
    this.selected = const {},
    this.paymentMethod,
    this.remainingSeconds = 15 * 60,
  });

  double get grandTotal => selectedPackages.fold(
        0,
        (sum, z) => sum + (z.price ?? 0) * (selected[z.id] ?? 0),
      );

  int get totalQty => selected.values.fold(0, (a, b) => a + b);

  double get serviceFee => grandTotal * 0.03;

  double get paymentFee => grandTotal * 0.03;

  double get totalWithFees => grandTotal + serviceFee + paymentFee;

  String get countdownText {
    final m = remainingSeconds ~/ 60;
    final s = remainingSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  bool get isUrgent => remainingSeconds <= 60;

  PurchaseState copyWith({
    ProductEntity? product,
    List<PackageItemData>? selectedPackages,
    Map<int, int>? selected,
    PaymentMethod? paymentMethod,
    int? remainingSeconds,
  }) {
    return PurchaseState(
      product: product ?? this.product,
      selectedPackages: selectedPackages ?? this.selectedPackages,
      selected: selected ?? this.selected,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
    );
  }

  static PurchaseState init() {
    return PurchaseState(
      product: null,
      selectedPackages: [],
      selected: {},
      paymentMethod: null,
    );
  }
}
