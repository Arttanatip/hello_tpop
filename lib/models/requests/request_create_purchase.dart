import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'request_create_purchase.g.dart';

@JsonSerializable()
class RequestCreatePurchaseBody {
  RequestCreatePurchaseBody({
    this.packages,
  });

  factory RequestCreatePurchaseBody.fromJson(Map<String, dynamic> json) =>
      _$RequestCreatePurchaseBodyFromJson(json);

  Map<String, dynamic> toJson() => _$RequestCreatePurchaseBodyToJson(this);

  List<RequestCreatePurchase>? packages;

  @override
  String toString() => jsonEncode(toJson());
}

@JsonSerializable()
class RequestCreatePurchase {
  RequestCreatePurchase({
    this.packageId,
    this.quantity,
  });

  factory RequestCreatePurchase.fromJson(Map<String, dynamic> json) =>
      _$RequestCreatePurchaseFromJson(json);

  Map<String, dynamic> toJson() => _$RequestCreatePurchaseToJson(this);

  @JsonKey(name: 'package_id')
  int? packageId;

  int? quantity;

  @override
  String toString() => jsonEncode(toJson());
}
