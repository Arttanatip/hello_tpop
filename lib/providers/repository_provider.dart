import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hello_tpop/core/api/core_api.dart';
import 'package:hello_tpop/core/api/interceptors/authen_interceptors.dart';
import 'package:hello_tpop/core/repository/package_repository.dart';
import 'package:hello_tpop/core/repository/purchase_repository.dart';
import 'package:hello_tpop/flavor_config.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final packageRepositoryProvider = Provider<PackageRepository>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: FlavorConfig.instance.apiBaseUrl,
      contentType: Headers.jsonContentType,
    ),
  );
  final coreApi = CoreApi(
    dioClient: dio,
    interceptors: [
      AuthenticatedInterceptor(ref, dio),
      if (kDebugMode) LogInterceptor(responseBody: false, requestBody: true),
    ],
  );
  return PackageRepository(coreApi: coreApi);
});

final purchaseRepositoryProvider = Provider<PurchaseRepository>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: FlavorConfig.instance.apiBaseUrl,
      contentType: Headers.jsonContentType,
    ),
  );
  final coreApi = CoreApi(
    dioClient: dio,
    interceptors: [
      AuthenticatedInterceptor(ref, dio),
      if (kDebugMode) LogInterceptor(responseBody: false, requestBody: true),
    ],
  );
  return PurchaseRepository(coreApi: coreApi);
});
