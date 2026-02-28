// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_create_purchase.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestCreatePurchaseBody _$RequestCreatePurchaseBodyFromJson(
        Map<String, dynamic> json) =>
    RequestCreatePurchaseBody(
      packages: (json['packages'] as List<dynamic>?)
          ?.map(
              (e) => RequestCreatePurchase.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RequestCreatePurchaseBodyToJson(
        RequestCreatePurchaseBody instance) =>
    <String, dynamic>{
      'packages': instance.packages,
    };

RequestCreatePurchase _$RequestCreatePurchaseFromJson(
        Map<String, dynamic> json) =>
    RequestCreatePurchase(
      packageId: (json['package_id'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
    );

Map<String, dynamic> _$RequestCreatePurchaseToJson(
        RequestCreatePurchase instance) =>
    <String, dynamic>{
      'package_id': instance.packageId,
      'quantity': instance.quantity,
    };
