import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_tpop/app/router.dart';
import 'package:hello_tpop/core/api/exception/network_exception.dart';
import 'package:hello_tpop/core/repository/package_repository.dart';
import 'package:hello_tpop/models/base_state.dart';
import 'package:hello_tpop/models/entity/package_item_entity.dart';
import 'package:hello_tpop/models/entity/product_entity.dart';
import 'package:hello_tpop/providers/cart_provider.dart';
import 'package:hello_tpop/providers/language_provider.dart';
import 'package:hello_tpop/providers/repository_provider.dart';
import 'package:hello_tpop/utils/app_loading.dart';

final packageSelectionProvider = StateNotifierProvider<PackageSelectionNotify,
    BaseState<PackageSelectionState>>((ref) {
  final packageRepository = ref.watch(packageRepositoryProvider);
  return PackageSelectionNotify(ref: ref, packageRepository: packageRepository);
});

class PackageSelectionNotify
    extends StateNotifier<BaseState<PackageSelectionState>> {
  final Ref ref;
  final PackageRepository packageRepository;
  late PackageSelectionState model;

  PackageSelectionNotify({required this.ref, required this.packageRepository})
      : super(const BaseState.init()) {
    model = PackageSelectionState();
    getData();
  }

  Future<void> getData({bool? isFetch}) async {
    state = const BaseState.loading();
    try {
      final (product, packageItems) = await (
        packageRepository.getProduct(1),
        packageRepository.getPackageByProductId(1),
      ).wait;

      model = model.copyWith(
        product: product,
        tickets: packageItems.data ?? [],
      );
      state = BaseState.data(data: model);
    } on NetworkException catch (e) {
      state = BaseState.error(reason: e.message);
    }
  }

  void increment(int packageId) {
    final updated = Map<int, int>.from(model.selected);
    updated[packageId] = (updated[packageId] ?? 0) + 1;
    model = model.copyWith(selected: updated);
    state = BaseState.data(data: model);
  }

  void decrement(int packageId) {
    final updated = Map<int, int>.from(model.selected);
    final current = updated[packageId] ?? 0;
    if (current <= 1) {
      updated.remove(packageId);
    } else {
      updated[packageId] = current - 1;
    }
    model = model.copyWith(selected: updated);
    state = BaseState.data(data: model);
  }

  void onTapCheckOut() async {
    final t = ref.read(languageProvider);
    AppLoading.show(t.loadingProcess);

    await Future.delayed(Duration(milliseconds: 1500));

    //จริงๆตรงนี้ต้องยิง crate cart ก่อน ขออนุญาต mock ไว้นะครับ
    ref.read(cartProvider.notifier).setCart(
          product: model.product!,
          selectedPackages: model.selectedPackages,
          selected: model.selected,
        );

    AppLoading.dismiss();
    appRouter.push(AppRoute.purchase);
  }
}

class PackageSelectionState {
  final ProductEntity? product;
  final List<PackageItemData> packages;
  final Map<int, int> selected;

  PackageSelectionState({
    this.product,
    this.packages = const [],
    this.selected = const {},
  });

  List<PackageItemData> get selectedPackages =>
      packages.where((t) => selected.containsKey(t.id)).toList();

  int get totalQty => selected.values.fold(0, (a, b) => a + b);

  double get grandTotal => selectedPackages.fold(
        0,
        (sum, t) => sum + (t.price ?? 0) * (selected[t.id] ?? 0),
      );

  PackageSelectionState copyWith({
    ProductEntity? product,
    List<PackageItemData>? tickets,
    Map<int, int>? selected,
  }) {
    return PackageSelectionState(
      product: product ?? this.product,
      packages: tickets ?? packages,
      selected: selected ?? this.selected,
    );
  }
}
