import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'package_item_entity.g.dart';

@JsonSerializable()
class PackageItemEntity {
  PackageItemEntity({
    this.data,
    this.bench,
  });

  factory PackageItemEntity.fromJson(Map<String, dynamic> json) =>
      _$PackageItemEntityFromJson(json);

  Map<String, dynamic> toJson() => _$PackageItemEntityToJson(this);

  List<PackageItemData>? data;
  PackageItemBench? bench;

  @override
  String toString() => jsonEncode(toJson());
}

@JsonSerializable()
class PackageItemData {
  PackageItemData({
    this.id,
    this.name,
    this.price,
    this.description,
  });

  factory PackageItemData.fromJson(Map<String, dynamic> json) =>
      _$PackageItemDataFromJson(json);

  Map<String, dynamic> toJson() => _$PackageItemDataToJson(this);

  int? id;
  String? name;
  double? price;
  String? description;

  @override
  String toString() => jsonEncode(toJson());
}

@JsonSerializable()
class PackageItemBench {
  PackageItemBench({this.second, this.millisecond, this.format});

  factory PackageItemBench.fromJson(Map<String, dynamic> json) =>
      _$PackageItemBenchFromJson(json);

  Map<String, dynamic> toJson() => _$PackageItemBenchToJson(this);

  int? second;
  double? millisecond;
  String? format;

  @override
  String toString() => jsonEncode(toJson());
}

