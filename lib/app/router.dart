import 'package:go_router/go_router.dart';
import 'package:hello_tpop/features/package_selection/package_selection_screen.dart';
import 'package:hello_tpop/features/purchase/purchase_screen.dart';
import 'package:hello_tpop/features/purchase_history/puschase_history_screen.dart';

abstract class AppRoute {
  static const packageSelection = '/';
  static const purchase = '/purchase';
  static const purchaseHistory = '/purchase-history';
}

final appRouter = GoRouter(
  initialLocation: AppRoute.packageSelection,
  routes: [
    GoRoute(
      path: AppRoute.packageSelection,
      builder: (context, state) => const PackageSelectionScreen(),
    ),
    GoRoute(
      path: AppRoute.purchase,
      builder: (context, state) => const PurchaseScreen(),
    ),
    GoRoute(
      path: AppRoute.purchaseHistory,
      builder: (context, state) {
        return PurchaseHistoryScreen();
      },
    ),
  ],
);
