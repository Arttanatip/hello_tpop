import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'user_authen_token_entity.g.dart';

@JsonSerializable()
class UserAuthenTokenEntity {
  UserAuthenTokenData? data;
  UserAuthenTokenBench? bench;

  UserAuthenTokenEntity({this.data, this.bench});

  factory UserAuthenTokenEntity.fromJson(Map<String, dynamic> json) =>
      _$UserAuthenTokenEntityFromJson(json);

  Map<String, dynamic> toJson() => _$UserAuthenTokenEntityToJson(this);

  @override
  String toString() => jsonEncode(toJson());
}

@JsonSerializable()
class UserAuthenTokenData {
  @JsonKey(name: 'token_type')
  String? tokenType;
  @JsonKey(name: 'access_token')
  String? accessToken;
  @JsonKey(name: 'refresh_token')
  String? refreshToken;

  UserAuthenTokenData({this.tokenType, this.accessToken, this.refreshToken});

  factory UserAuthenTokenData.fromJson(Map<String, dynamic> json) =>
      _$UserAuthenTokenDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserAuthenTokenDataToJson(this);

  @override
  String toString() => jsonEncode(toJson());
}

@JsonSerializable()
class UserAuthenTokenBench {
  int? second;
  double? millisecond;
  String? format;

  UserAuthenTokenBench({this.second, this.millisecond, this.format});

  factory UserAuthenTokenBench.fromJson(Map<String, dynamic> json) =>
      _$UserAuthenTokenBenchFromJson(json);

  Map<String, dynamic> toJson() => _$UserAuthenTokenBenchToJson(this);

  @override
  String toString() => jsonEncode(toJson());
}
