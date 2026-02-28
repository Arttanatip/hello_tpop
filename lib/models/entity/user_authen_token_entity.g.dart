// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_authen_token_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserAuthenTokenEntity _$UserAuthenTokenEntityFromJson(
        Map<String, dynamic> json) =>
    UserAuthenTokenEntity(
      data: json['data'] == null
          ? null
          : UserAuthenTokenData.fromJson(json['data'] as Map<String, dynamic>),
      bench: json['bench'] == null
          ? null
          : UserAuthenTokenBench.fromJson(
              json['bench'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserAuthenTokenEntityToJson(
        UserAuthenTokenEntity instance) =>
    <String, dynamic>{
      'data': instance.data,
      'bench': instance.bench,
    };

UserAuthenTokenData _$UserAuthenTokenDataFromJson(Map<String, dynamic> json) =>
    UserAuthenTokenData(
      tokenType: json['token_type'] as String?,
      accessToken: json['access_token'] as String?,
      refreshToken: json['refresh_token'] as String?,
    );

Map<String, dynamic> _$UserAuthenTokenDataToJson(
        UserAuthenTokenData instance) =>
    <String, dynamic>{
      'token_type': instance.tokenType,
      'access_token': instance.accessToken,
      'refresh_token': instance.refreshToken,
    };

UserAuthenTokenBench _$UserAuthenTokenBenchFromJson(
        Map<String, dynamic> json) =>
    UserAuthenTokenBench(
      second: (json['second'] as num?)?.toInt(),
      millisecond: (json['millisecond'] as num?)?.toDouble(),
      format: json['format'] as String?,
    );

Map<String, dynamic> _$UserAuthenTokenBenchToJson(
        UserAuthenTokenBench instance) =>
    <String, dynamic>{
      'second': instance.second,
      'millisecond': instance.millisecond,
      'format': instance.format,
    };
