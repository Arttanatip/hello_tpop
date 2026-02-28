import 'package:json_annotation/json_annotation.dart';

part 'base_response_entity.g.dart';

@JsonSerializable()
class BaseResponseEntity {
  BaseResponseEntity();

  factory BaseResponseEntity.fromJson(Map<String, dynamic> json) =>
      _$BaseResponseEntityFromJson(json);

  Map<String, dynamic> toJson() => _$BaseResponseEntityToJson(this);

  BaseResponseData? data;
}

@JsonSerializable()
class BaseResponseData {
  BaseResponseData();

  factory BaseResponseData.fromJson(Map<String, dynamic> json) =>
      _$BaseResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$BaseResponseDataToJson(this);

  int? id;
  String? message;
  String? comment;
  bool? status;
}
