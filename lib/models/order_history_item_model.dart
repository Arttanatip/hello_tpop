import 'package:hello_tpop/features/purchase/states/purchase_state.dart';
import 'package:hello_tpop/models/entity/package_item_entity.dart';

enum OrderStatus { active, expired }

class OrderHistoryItem {
  final String orderId;
  final String packageName;
  final String artistName;
  final String venue;
  final String date;
  final String time;
  final List<PackageItemData> packages;
  final Map<int, int> selected;
  final PaymentMethod paymentMethod;
  final DateTime purchasedAt;
  final DateTime expiredAt;
  final double totalWithFees;
  final OrderStatus status;

  OrderHistoryItem({
    required this.orderId,
    required this.packageName,
    required this.artistName,
    required this.venue,
    required this.date,
    required this.time,
    required this.packages,
    required this.selected,
    required this.paymentMethod,
    required this.purchasedAt,
    required this.expiredAt,
    required this.totalWithFees,
    required this.status,
  });
}