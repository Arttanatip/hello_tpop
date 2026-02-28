// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_history_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderHistoryEntity _$OrderHistoryEntityFromJson(Map<String, dynamic> json) =>
    OrderHistoryEntity(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => OrderHistoryData.fromJson(e as Map<String, dynamic>))
          .toList(),
      bench: json['bench'] == null
          ? null
          : OrderHistoryBench.fromJson(json['bench'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderHistoryEntityToJson(OrderHistoryEntity instance) =>
    <String, dynamic>{
      'data': instance.data,
      'bench': instance.bench,
    };

OrderHistoryData _$OrderHistoryDataFromJson(Map<String, dynamic> json) =>
    OrderHistoryData(
      orderId: json['order_id'] as String?,
      concertName: json['concert_name'] as String?,
      artistName: json['artist_name'] as String?,
      venue: json['venue'] as String?,
      date: json['date'] as String?,
      time: json['time'] as String?,
      packages: (json['packages'] as List<dynamic>?)
          ?.map((e) => OrderHistoryPackage.fromJson(e as Map<String, dynamic>))
          .toList(),
      selected: (json['selected'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      paymentMethod: json['payment_method'] as String?,
      purchasedAt: json['purchased_at'] == null
          ? null
          : DateTime.parse(json['purchased_at'] as String),
      expiredAt: json['expired_at'] == null
          ? null
          : DateTime.parse(json['expired_at'] as String),
      totalWithFees: (json['total_with_fees'] as num?)?.toDouble(),
      status: json['status'] as String?,
    );

Map<String, dynamic> _$OrderHistoryDataToJson(OrderHistoryData instance) =>
    <String, dynamic>{
      'order_id': instance.orderId,
      'concert_name': instance.concertName,
      'artist_name': instance.artistName,
      'venue': instance.venue,
      'date': instance.date,
      'time': instance.time,
      'packages': instance.packages,
      'selected': instance.selected,
      'payment_method': instance.paymentMethod,
      'purchased_at': instance.purchasedAt?.toIso8601String(),
      'expired_at': instance.expiredAt?.toIso8601String(),
      'total_with_fees': instance.totalWithFees,
      'status': instance.status,
    };

OrderHistoryPackage _$OrderHistoryPackageFromJson(Map<String, dynamic> json) =>
    OrderHistoryPackage(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      description: json['description'] as String?,
    );

Map<String, dynamic> _$OrderHistoryPackageToJson(
        OrderHistoryPackage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'description': instance.description,
    };

OrderHistoryBench _$OrderHistoryBenchFromJson(Map<String, dynamic> json) =>
    OrderHistoryBench(
      second: (json['second'] as num?)?.toInt(),
      millisecond: (json['millisecond'] as num?)?.toDouble(),
      format: json['format'] as String?,
    );

Map<String, dynamic> _$OrderHistoryBenchToJson(OrderHistoryBench instance) =>
    <String, dynamic>{
      'second': instance.second,
      'millisecond': instance.millisecond,
      'format': instance.format,
    };
