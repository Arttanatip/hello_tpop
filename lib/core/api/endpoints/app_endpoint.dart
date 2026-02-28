import 'package:hello_tpop/core/api/endpoints/auth_endpoint.dart';
import 'package:hello_tpop/core/api/endpoints/purchase_endpoint.dart';
import 'package:hello_tpop/core/api/endpoints/package_endpoint.dart';

class AppEndpoint {
  const AppEndpoint();

  final auth = const AuthEndpoint();
  final package = const PackageEndpoint();
  final purchase = const PurchaseEndpoint();
}

const endpoint = AppEndpoint();

