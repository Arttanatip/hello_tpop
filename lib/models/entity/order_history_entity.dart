import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'order_history_entity.g.dart';

@JsonSerializable()
class OrderHistoryEntity {
  OrderHistoryEntity({
    this.data,
    this.bench,
  });

  factory OrderHistoryEntity.fromJson(Map<String, dynamic> json) =>
      _$OrderHistoryEntityFromJson(json);

  Map<String, dynamic> toJson() => _$OrderHistoryEntityToJson(this);

  List<OrderHistoryData>? data;
  OrderHistoryBench? bench;

  @override
  String toString() => jsonEncode(toJson());
}

@JsonSerializable()
class OrderHistoryData {
  OrderHistoryData({
    this.orderId,
    this.concertName,
    this.artistName,
    this.venue,
    this.date,
    this.time,
    this.packages,
    this.selected,
    this.paymentMethod,
    this.purchasedAt,
    this.expiredAt,
    this.totalWithFees,
    this.status,
  });

  factory OrderHistoryData.fromJson(Map<String, dynamic> json) =>
      _$OrderHistoryDataFromJson(json);

  Map<String, dynamic> toJson() => _$OrderHistoryDataToJson(this);

  @JsonKey(name: 'order_id')
  String? orderId;

  @JsonKey(name: 'concert_name')
  String? concertName;

  @JsonKey(name: 'artist_name')
  String? artistName;

  String? venue;
  String? date;
  String? time;

  List<OrderHistoryPackage>? packages;

  /// key = package id, value = quantity
  Map<String, int>? selected;

  @JsonKey(name: 'payment_method')
  String? paymentMethod;

  @JsonKey(name: 'purchased_at')
  DateTime? purchasedAt;

  @JsonKey(name: 'expired_at')
  DateTime? expiredAt;

  @JsonKey(name: 'total_with_fees')
  double? totalWithFees;

  /// "active" | "expired"
  String? status;

  @override
  String toString() => jsonEncode(toJson());
}

@JsonSerializable()
class OrderHistoryPackage {
  OrderHistoryPackage({
    this.id,
    this.name,
    this.price,
    this.description,
  });

  factory OrderHistoryPackage.fromJson(Map<String, dynamic> json) =>
      _$OrderHistoryPackageFromJson(json);

  Map<String, dynamic> toJson() => _$OrderHistoryPackageToJson(this);

  int? id;
  String? name;
  double? price;
  String? description;

  @override
  String toString() => jsonEncode(toJson());
}

@JsonSerializable()
class OrderHistoryBench {
  OrderHistoryBench({this.second, this.millisecond, this.format});

  factory OrderHistoryBench.fromJson(Map<String, dynamic> json) =>
      _$OrderHistoryBenchFromJson(json);

  Map<String, dynamic> toJson() => _$OrderHistoryBenchToJson(this);

  int? second;
  double? millisecond;
  String? format;

  @override
  String toString() => jsonEncode(toJson());
}

