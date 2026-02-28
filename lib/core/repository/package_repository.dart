import 'package:hello_tpop/core/api/core_api.dart';
import 'package:hello_tpop/models/mock.dart';
import 'package:hello_tpop/models/entity/package_item_entity.dart';
import 'package:hello_tpop/models/entity/product_entity.dart';

class PackageRepository {
  final CoreApi _coreApi;

  PackageRepository({required CoreApi coreApi}) : _coreApi = coreApi;

  Future<ProductEntity> getProduct(int id) async {
    // await _coreApi.get(endpoint.packageApi.getProductById(id), null);
    await _coreApi.get('/todos/1', null);

    await Future.delayed(Duration(milliseconds: 1500));
    return ProductEntity.fromJson(Mock.productJson);
  }

  Future<PackageItemEntity> getPackageByProductId(int productId) async {
    // await _coreApi.get(endpoint.packageApi.getPackageByProductId(productId), null);
    await _coreApi.get('/todos/1', null);

    await Future.delayed(Duration(milliseconds: 1500));
    return PackageItemEntity.fromJson(Mock.packageItemsJson);
  }
}
