import 'package:hello_tpop/core/api/core_api.dart';
import 'package:hello_tpop/models/entity/base_response_entity.dart';
import 'package:hello_tpop/models/mock.dart';
import 'package:hello_tpop/models/entity/order_history_entity.dart';
import 'package:hello_tpop/models/requests/request_create_purchase.dart';

class PurchaseRepository {
  final CoreApi _coreApi;

  PurchaseRepository({required CoreApi coreApi}) : _coreApi = coreApi;

  Future<BaseResponseEntity> createPurchase(
    List<RequestCreatePurchase> requests,
  ) async {
    // await _coreApi.post(endpoint.purchase.createPurchase(), RequestCreatePurchaseBody(packages: requests).toJson());
    await _coreApi.get('/todos/1', null);

    await Future.delayed(Duration(milliseconds: 1500));
    return BaseResponseEntity.fromJson(Mock.baseResponseJson);
  }

  Future<OrderHistoryEntity> getPurchaseHistory(
    Map<String, dynamic>? params,
  ) async {
    // await _coreApi.get(endpoint.purchase.getPurchaseHistory(), params);
    await _coreApi.get('/todos/1', params);

    await Future.delayed(Duration(milliseconds: 1500));
    return Mock.orderHistoryEntity;
  }
}
