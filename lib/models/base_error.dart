class BaseErrorEntity {
  final BaseError? error;

  BaseErrorEntity({this.error});

  factory BaseErrorEntity.fromJson(Map<String, dynamic> json) {
    return BaseErrorEntity(
      error: json['error'] != null
          ? BaseError.fromJson(json['error'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'error': error?.toJson(),
      };
}

class BaseError {
  final String? type;
  final int code;
  final String message;

  BaseError({
    this.type,
    required this.code,
    required this.message,
  });

  factory BaseError.fromJson(Map<String, dynamic> json) {
    return BaseError(
      type: json['type'] as String?,
      code: json['code'] as int? ?? 0,
      message: json['message'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        if (type != null) 'type': type,
        'code': code,
        'message': message,
      };
}
