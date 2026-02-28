import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_tpop/models/entity/package_item_entity.dart';
import 'package:hello_tpop/models/entity/product_entity.dart';

class CartState {
  final ProductEntity? product;
  final List<PackageItemData> selectedPackages;
  final Map<int, int> selected;

  CartState({
    this.product,
    this.selectedPackages = const [],
    this.selected = const {},
  });

  CartState copyWith({
    ProductEntity? product,
    List<PackageItemData>? selectedPackages,
    Map<int, int>? selected,
  }) {
    return CartState(
      product: product ?? this.product,
      selectedPackages: selectedPackages ?? this.selectedPackages,
      selected: selected ?? this.selected,
    );
  }
}

final cartProvider = StateNotifierProvider<CartNotify, CartState>((ref) {
  return CartNotify();
});

class CartNotify extends StateNotifier<CartState> {
  CartNotify() : super(CartState());

  void setCart({
    required ProductEntity product,
    required List<PackageItemData> selectedPackages,
    required Map<int, int> selected,
  }) {
    state = state.copyWith(
      product: product,
      selectedPackages: selectedPackages,
      selected: selected,
    );
  }

  void clear() {
    state = CartState();
  }
}
