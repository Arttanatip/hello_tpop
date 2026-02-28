import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_tpop/core/repository/purchase_repository.dart';
import 'package:hello_tpop/models/base_state.dart';
import 'package:hello_tpop/models/entity/order_history_entity.dart';
import 'package:hello_tpop/providers/repository_provider.dart';

final purchaseHistoryProvider = StateNotifierProvider.autoDispose<
    PurchaseHistoryNotify, BaseState<PurchaseHistoryState>>((ref) {
  final purchaseRepository = ref.watch(purchaseRepositoryProvider);
  return PurchaseHistoryNotify(
    ref: ref,
    purchaseRepository: purchaseRepository,
  );
});

class PurchaseHistoryNotify
    extends StateNotifier<BaseState<PurchaseHistoryState>> {
  late PurchaseHistoryState model;
  final Ref ref;
  final PurchaseRepository purchaseRepository;

  PurchaseHistoryNotify({
    required this.ref,
    required this.purchaseRepository,
  }) : super(const BaseState.init()) {
    state = const BaseState.loading();
    model = PurchaseHistoryState.init();
    loadData();
  }

  Future<void> loadData({bool? isFetch, bool? isRefresh}) async {
    try {
      if (isRefresh == true) {
        model = model.copyWith(isLoadingTab: true);
        state = BaseState.data(data: model);
      }

      final result = await purchaseRepository.getPurchaseHistory(null);
      model = model.copyWith(
        allRecords: result.data ?? [],
        isLoadingTab: false,
      );
      state = BaseState.data(data: model);
    } catch (e, trace) {
      state = BaseState.error(reason: e.toString());
      print('Error loading purchase history: $e');
      print(trace);
    }
  }

  // จริงแล้วตรงนี้ต้อง request api และส่ง fitlers ไปด้วย แต่ขอ mock ง่ายๆ ก่อนนะครับ
  void setTab(int index) async {
    model = model.copyWith(selectedTab: index, isLoadingTab: true);
    state = BaseState.data(data: model);

    await Future.delayed(const Duration(milliseconds: 1500));

    model = model.copyWith(isLoadingTab: false);
    state = BaseState.data(data: model);
  }
}

class PurchaseHistoryState {
  final List<OrderHistoryData> _allRecords;
  final int selectedTab;
  final bool isLoadingTab;

  PurchaseHistoryState({
    required List<OrderHistoryData> allRecords,
    this.selectedTab = 0,
    this.isLoadingTab = false,
  }) : _allRecords = allRecords;

  PurchaseHistoryState copyWith({
    List<OrderHistoryData>? allRecords,
    int? selectedTab,
    bool? isLoadingTab,
  }) {
    return PurchaseHistoryState(
      allRecords: allRecords ?? _allRecords,
      selectedTab: selectedTab ?? this.selectedTab,
      isLoadingTab: isLoadingTab ?? this.isLoadingTab,
    );
  }

  static PurchaseHistoryState init() {
    return PurchaseHistoryState(allRecords: []);
  }

  List<OrderHistoryData> get record => selectedTab == 0
      ? _allRecords.where((o) => o.status == 'active').toList()
      : _allRecords.where((o) => o.status == 'expired').toList();
}

