// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_response_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseResponseEntity _$BaseResponseEntityFromJson(Map<String, dynamic> json) =>
    BaseResponseEntity()
      ..data = json['data'] == null
          ? null
          : BaseResponseData.fromJson(json['data'] as Map<String, dynamic>);

Map<String, dynamic> _$BaseResponseEntityToJson(BaseResponseEntity instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

BaseResponseData _$BaseResponseDataFromJson(Map<String, dynamic> json) =>
    BaseResponseData()
      ..id = (json['id'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..comment = json['comment'] as String?
      ..status = json['status'] as bool?;

Map<String, dynamic> _$BaseResponseDataToJson(BaseResponseData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'message': instance.message,
      'comment': instance.comment,
      'status': instance.status,
    };
