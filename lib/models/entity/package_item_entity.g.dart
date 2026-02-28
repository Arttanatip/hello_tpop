// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'package_item_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PackageItemEntity _$PackageItemEntityFromJson(Map<String, dynamic> json) =>
    PackageItemEntity(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => PackageItemData.fromJson(e as Map<String, dynamic>))
          .toList(),
      bench: json['bench'] == null
          ? null
          : PackageItemBench.fromJson(json['bench'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PackageItemEntityToJson(PackageItemEntity instance) =>
    <String, dynamic>{
      'data': instance.data,
      'bench': instance.bench,
    };

PackageItemData _$PackageItemDataFromJson(Map<String, dynamic> json) =>
    PackageItemData(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      description: json['description'] as String?,
    );

Map<String, dynamic> _$PackageItemDataToJson(PackageItemData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'description': instance.description,
    };

PackageItemBench _$PackageItemBenchFromJson(Map<String, dynamic> json) =>
    PackageItemBench(
      second: (json['second'] as num?)?.toInt(),
      millisecond: (json['millisecond'] as num?)?.toDouble(),
      format: json['format'] as String?,
    );

Map<String, dynamic> _$PackageItemBenchToJson(PackageItemBench instance) =>
    <String, dynamic>{
      'second': instance.second,
      'millisecond': instance.millisecond,
      'format': instance.format,
    };
