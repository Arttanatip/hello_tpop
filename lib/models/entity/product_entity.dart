import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'product_entity.g.dart';

@JsonSerializable()
class ProductEntity {
  ProductEntity({
    this.data,
    this.bench,
  });

  factory ProductEntity.fromJson(Map<String, dynamic> json) =>
      _$ProductEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProductEntityToJson(this);

  ProductData? data;
  ProductBench? bench;

  @override
  String toString() => jsonEncode(toJson());
}

@JsonSerializable()
class ProductData {
  ProductData({
    this.artistName,
    this.artistNameKr,
    this.packageName,
    this.venue,
    this.date,
    this.time,
    this.genre,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) =>
      _$ProductDataFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDataToJson(this);

  @JsonKey(name: 'artist_name')
  String? artistName;

  @JsonKey(name: 'artist_name_kr')
  String? artistNameKr;

  @JsonKey(name: 'package_name')
  String? packageName;

  String? venue;
  String? date;
  String? time;
  String? genre;

  @override
  String toString() => jsonEncode(toJson());
}

@JsonSerializable()
class ProductBench {
  ProductBench({this.second, this.millisecond, this.format});

  factory ProductBench.fromJson(Map<String, dynamic> json) =>
      _$ProductBenchFromJson(json);

  Map<String, dynamic> toJson() => _$ProductBenchToJson(this);

  int? second;
  double? millisecond;
  String? format;

  @override
  String toString() => jsonEncode(toJson());
}

