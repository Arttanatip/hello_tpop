// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductEntity _$ProductEntityFromJson(Map<String, dynamic> json) =>
    ProductEntity(
      data: json['data'] == null
          ? null
          : ProductData.fromJson(json['data'] as Map<String, dynamic>),
      bench: json['bench'] == null
          ? null
          : ProductBench.fromJson(json['bench'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProductEntityToJson(ProductEntity instance) =>
    <String, dynamic>{
      'data': instance.data,
      'bench': instance.bench,
    };

ProductData _$ProductDataFromJson(Map<String, dynamic> json) => ProductData(
      artistName: json['artist_name'] as String?,
      artistNameKr: json['artist_name_kr'] as String?,
      packageName: json['package_name'] as String?,
      venue: json['venue'] as String?,
      date: json['date'] as String?,
      time: json['time'] as String?,
      genre: json['genre'] as String?,
    );

Map<String, dynamic> _$ProductDataToJson(ProductData instance) =>
    <String, dynamic>{
      'artist_name': instance.artistName,
      'artist_name_kr': instance.artistNameKr,
      'package_name': instance.packageName,
      'venue': instance.venue,
      'date': instance.date,
      'time': instance.time,
      'genre': instance.genre,
    };

ProductBench _$ProductBenchFromJson(Map<String, dynamic> json) => ProductBench(
      second: (json['second'] as num?)?.toInt(),
      millisecond: (json['millisecond'] as num?)?.toDouble(),
      format: json['format'] as String?,
    );

Map<String, dynamic> _$ProductBenchToJson(ProductBench instance) =>
    <String, dynamic>{
      'second': instance.second,
      'millisecond': instance.millisecond,
      'format': instance.format,
    };
