// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_exception.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$NetworkException {
  String get name => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  int get statusCode => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, String message, int statusCode)
        formatException,
    required TResult Function(String name, String message, int statusCode)
        fetchDataException,
    required TResult Function(String name, String message, int statusCode)
        apiException,
    required TResult Function(String name, String message, int statusCode)
        tokenExpiredException,
    required TResult Function(String name, String message, int statusCode)
        unrecognizedException,
    required TResult Function(String name, String message, int statusCode)
        cancelException,
    required TResult Function(String name, String message, int statusCode)
        connectTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        receiveTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        sendTimeoutException,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, String message, int statusCode)?
        formatException,
    TResult? Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult? Function(String name, String message, int statusCode)?
        apiException,
    TResult? Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult? Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult? Function(String name, String message, int statusCode)?
        cancelException,
    TResult? Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        sendTimeoutException,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, String message, int statusCode)?
        formatException,
    TResult Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult Function(String name, String message, int statusCode)? apiException,
    TResult Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult Function(String name, String message, int statusCode)?
        cancelException,
    TResult Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        sendTimeoutException,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FormatException value) formatException,
    required TResult Function(_FetchDataException value) fetchDataException,
    required TResult Function(_ApiException value) apiException,
    required TResult Function(_TokenExpiredException value)
        tokenExpiredException,
    required TResult Function(_UnrecognizedException value)
        unrecognizedException,
    required TResult Function(_CancelException value) cancelException,
    required TResult Function(_ConnectTimeoutException value)
        connectTimeoutException,
    required TResult Function(_ReceiveTimeoutException value)
        receiveTimeoutException,
    required TResult Function(_SendTimeoutException value) sendTimeoutException,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FormatException value)? formatException,
    TResult? Function(_FetchDataException value)? fetchDataException,
    TResult? Function(_ApiException value)? apiException,
    TResult? Function(_TokenExpiredException value)? tokenExpiredException,
    TResult? Function(_UnrecognizedException value)? unrecognizedException,
    TResult? Function(_CancelException value)? cancelException,
    TResult? Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult? Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult? Function(_SendTimeoutException value)? sendTimeoutException,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FormatException value)? formatException,
    TResult Function(_FetchDataException value)? fetchDataException,
    TResult Function(_ApiException value)? apiException,
    TResult Function(_TokenExpiredException value)? tokenExpiredException,
    TResult Function(_UnrecognizedException value)? unrecognizedException,
    TResult Function(_CancelException value)? cancelException,
    TResult Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult Function(_SendTimeoutException value)? sendTimeoutException,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $NetworkExceptionCopyWith<NetworkException> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NetworkExceptionCopyWith<$Res> {
  factory $NetworkExceptionCopyWith(
          NetworkException value, $Res Function(NetworkException) then) =
      _$NetworkExceptionCopyWithImpl<$Res, NetworkException>;
  @useResult
  $Res call({String name, String message, int statusCode});
}

/// @nodoc
class _$NetworkExceptionCopyWithImpl<$Res, $Val extends NetworkException>
    implements $NetworkExceptionCopyWith<$Res> {
  _$NetworkExceptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? message = null,
    Object? statusCode = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FormatExceptionImplCopyWith<$Res>
    implements $NetworkExceptionCopyWith<$Res> {
  factory _$$FormatExceptionImplCopyWith(_$FormatExceptionImpl value,
          $Res Function(_$FormatExceptionImpl) then) =
      __$$FormatExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String message, int statusCode});
}

/// @nodoc
class __$$FormatExceptionImplCopyWithImpl<$Res>
    extends _$NetworkExceptionCopyWithImpl<$Res, _$FormatExceptionImpl>
    implements _$$FormatExceptionImplCopyWith<$Res> {
  __$$FormatExceptionImplCopyWithImpl(
      _$FormatExceptionImpl _value, $Res Function(_$FormatExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? message = null,
    Object? statusCode = null,
  }) {
    return _then(_$FormatExceptionImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$FormatExceptionImpl implements _FormatException {
  const _$FormatExceptionImpl(
      {required this.name, required this.message, required this.statusCode});

  @override
  final String name;
  @override
  final String message;
  @override
  final int statusCode;

  @override
  String toString() {
    return 'NetworkException.formatException(name: $name, message: $message, statusCode: $statusCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FormatExceptionImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, message, statusCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FormatExceptionImplCopyWith<_$FormatExceptionImpl> get copyWith =>
      __$$FormatExceptionImplCopyWithImpl<_$FormatExceptionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, String message, int statusCode)
        formatException,
    required TResult Function(String name, String message, int statusCode)
        fetchDataException,
    required TResult Function(String name, String message, int statusCode)
        apiException,
    required TResult Function(String name, String message, int statusCode)
        tokenExpiredException,
    required TResult Function(String name, String message, int statusCode)
        unrecognizedException,
    required TResult Function(String name, String message, int statusCode)
        cancelException,
    required TResult Function(String name, String message, int statusCode)
        connectTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        receiveTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        sendTimeoutException,
  }) {
    return formatException(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, String message, int statusCode)?
        formatException,
    TResult? Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult? Function(String name, String message, int statusCode)?
        apiException,
    TResult? Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult? Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult? Function(String name, String message, int statusCode)?
        cancelException,
    TResult? Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        sendTimeoutException,
  }) {
    return formatException?.call(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, String message, int statusCode)?
        formatException,
    TResult Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult Function(String name, String message, int statusCode)? apiException,
    TResult Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult Function(String name, String message, int statusCode)?
        cancelException,
    TResult Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        sendTimeoutException,
    required TResult orElse(),
  }) {
    if (formatException != null) {
      return formatException(name, message, statusCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FormatException value) formatException,
    required TResult Function(_FetchDataException value) fetchDataException,
    required TResult Function(_ApiException value) apiException,
    required TResult Function(_TokenExpiredException value)
        tokenExpiredException,
    required TResult Function(_UnrecognizedException value)
        unrecognizedException,
    required TResult Function(_CancelException value) cancelException,
    required TResult Function(_ConnectTimeoutException value)
        connectTimeoutException,
    required TResult Function(_ReceiveTimeoutException value)
        receiveTimeoutException,
    required TResult Function(_SendTimeoutException value) sendTimeoutException,
  }) {
    return formatException(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FormatException value)? formatException,
    TResult? Function(_FetchDataException value)? fetchDataException,
    TResult? Function(_ApiException value)? apiException,
    TResult? Function(_TokenExpiredException value)? tokenExpiredException,
    TResult? Function(_UnrecognizedException value)? unrecognizedException,
    TResult? Function(_CancelException value)? cancelException,
    TResult? Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult? Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult? Function(_SendTimeoutException value)? sendTimeoutException,
  }) {
    return formatException?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FormatException value)? formatException,
    TResult Function(_FetchDataException value)? fetchDataException,
    TResult Function(_ApiException value)? apiException,
    TResult Function(_TokenExpiredException value)? tokenExpiredException,
    TResult Function(_UnrecognizedException value)? unrecognizedException,
    TResult Function(_CancelException value)? cancelException,
    TResult Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult Function(_SendTimeoutException value)? sendTimeoutException,
    required TResult orElse(),
  }) {
    if (formatException != null) {
      return formatException(this);
    }
    return orElse();
  }
}

abstract class _FormatException implements NetworkException {
  const factory _FormatException(
      {required final String name,
      required final String message,
      required final int statusCode}) = _$FormatExceptionImpl;

  @override
  String get name;
  @override
  String get message;
  @override
  int get statusCode;
  @override
  @JsonKey(ignore: true)
  _$$FormatExceptionImplCopyWith<_$FormatExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FetchDataExceptionImplCopyWith<$Res>
    implements $NetworkExceptionCopyWith<$Res> {
  factory _$$FetchDataExceptionImplCopyWith(_$FetchDataExceptionImpl value,
          $Res Function(_$FetchDataExceptionImpl) then) =
      __$$FetchDataExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String message, int statusCode});
}

/// @nodoc
class __$$FetchDataExceptionImplCopyWithImpl<$Res>
    extends _$NetworkExceptionCopyWithImpl<$Res, _$FetchDataExceptionImpl>
    implements _$$FetchDataExceptionImplCopyWith<$Res> {
  __$$FetchDataExceptionImplCopyWithImpl(_$FetchDataExceptionImpl _value,
      $Res Function(_$FetchDataExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? message = null,
    Object? statusCode = null,
  }) {
    return _then(_$FetchDataExceptionImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$FetchDataExceptionImpl implements _FetchDataException {
  const _$FetchDataExceptionImpl(
      {required this.name, required this.message, required this.statusCode});

  @override
  final String name;
  @override
  final String message;
  @override
  final int statusCode;

  @override
  String toString() {
    return 'NetworkException.fetchDataException(name: $name, message: $message, statusCode: $statusCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchDataExceptionImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, message, statusCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchDataExceptionImplCopyWith<_$FetchDataExceptionImpl> get copyWith =>
      __$$FetchDataExceptionImplCopyWithImpl<_$FetchDataExceptionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, String message, int statusCode)
        formatException,
    required TResult Function(String name, String message, int statusCode)
        fetchDataException,
    required TResult Function(String name, String message, int statusCode)
        apiException,
    required TResult Function(String name, String message, int statusCode)
        tokenExpiredException,
    required TResult Function(String name, String message, int statusCode)
        unrecognizedException,
    required TResult Function(String name, String message, int statusCode)
        cancelException,
    required TResult Function(String name, String message, int statusCode)
        connectTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        receiveTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        sendTimeoutException,
  }) {
    return fetchDataException(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, String message, int statusCode)?
        formatException,
    TResult? Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult? Function(String name, String message, int statusCode)?
        apiException,
    TResult? Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult? Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult? Function(String name, String message, int statusCode)?
        cancelException,
    TResult? Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        sendTimeoutException,
  }) {
    return fetchDataException?.call(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, String message, int statusCode)?
        formatException,
    TResult Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult Function(String name, String message, int statusCode)? apiException,
    TResult Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult Function(String name, String message, int statusCode)?
        cancelException,
    TResult Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        sendTimeoutException,
    required TResult orElse(),
  }) {
    if (fetchDataException != null) {
      return fetchDataException(name, message, statusCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FormatException value) formatException,
    required TResult Function(_FetchDataException value) fetchDataException,
    required TResult Function(_ApiException value) apiException,
    required TResult Function(_TokenExpiredException value)
        tokenExpiredException,
    required TResult Function(_UnrecognizedException value)
        unrecognizedException,
    required TResult Function(_CancelException value) cancelException,
    required TResult Function(_ConnectTimeoutException value)
        connectTimeoutException,
    required TResult Function(_ReceiveTimeoutException value)
        receiveTimeoutException,
    required TResult Function(_SendTimeoutException value) sendTimeoutException,
  }) {
    return fetchDataException(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FormatException value)? formatException,
    TResult? Function(_FetchDataException value)? fetchDataException,
    TResult? Function(_ApiException value)? apiException,
    TResult? Function(_TokenExpiredException value)? tokenExpiredException,
    TResult? Function(_UnrecognizedException value)? unrecognizedException,
    TResult? Function(_CancelException value)? cancelException,
    TResult? Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult? Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult? Function(_SendTimeoutException value)? sendTimeoutException,
  }) {
    return fetchDataException?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FormatException value)? formatException,
    TResult Function(_FetchDataException value)? fetchDataException,
    TResult Function(_ApiException value)? apiException,
    TResult Function(_TokenExpiredException value)? tokenExpiredException,
    TResult Function(_UnrecognizedException value)? unrecognizedException,
    TResult Function(_CancelException value)? cancelException,
    TResult Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult Function(_SendTimeoutException value)? sendTimeoutException,
    required TResult orElse(),
  }) {
    if (fetchDataException != null) {
      return fetchDataException(this);
    }
    return orElse();
  }
}

abstract class _FetchDataException implements NetworkException {
  const factory _FetchDataException(
      {required final String name,
      required final String message,
      required final int statusCode}) = _$FetchDataExceptionImpl;

  @override
  String get name;
  @override
  String get message;
  @override
  int get statusCode;
  @override
  @JsonKey(ignore: true)
  _$$FetchDataExceptionImplCopyWith<_$FetchDataExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ApiExceptionImplCopyWith<$Res>
    implements $NetworkExceptionCopyWith<$Res> {
  factory _$$ApiExceptionImplCopyWith(
          _$ApiExceptionImpl value, $Res Function(_$ApiExceptionImpl) then) =
      __$$ApiExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String message, int statusCode});
}

/// @nodoc
class __$$ApiExceptionImplCopyWithImpl<$Res>
    extends _$NetworkExceptionCopyWithImpl<$Res, _$ApiExceptionImpl>
    implements _$$ApiExceptionImplCopyWith<$Res> {
  __$$ApiExceptionImplCopyWithImpl(
      _$ApiExceptionImpl _value, $Res Function(_$ApiExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? message = null,
    Object? statusCode = null,
  }) {
    return _then(_$ApiExceptionImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ApiExceptionImpl implements _ApiException {
  const _$ApiExceptionImpl(
      {required this.name, required this.message, required this.statusCode});

  @override
  final String name;
  @override
  final String message;
  @override
  final int statusCode;

  @override
  String toString() {
    return 'NetworkException.apiException(name: $name, message: $message, statusCode: $statusCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiExceptionImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, message, statusCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiExceptionImplCopyWith<_$ApiExceptionImpl> get copyWith =>
      __$$ApiExceptionImplCopyWithImpl<_$ApiExceptionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, String message, int statusCode)
        formatException,
    required TResult Function(String name, String message, int statusCode)
        fetchDataException,
    required TResult Function(String name, String message, int statusCode)
        apiException,
    required TResult Function(String name, String message, int statusCode)
        tokenExpiredException,
    required TResult Function(String name, String message, int statusCode)
        unrecognizedException,
    required TResult Function(String name, String message, int statusCode)
        cancelException,
    required TResult Function(String name, String message, int statusCode)
        connectTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        receiveTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        sendTimeoutException,
  }) {
    return apiException(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, String message, int statusCode)?
        formatException,
    TResult? Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult? Function(String name, String message, int statusCode)?
        apiException,
    TResult? Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult? Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult? Function(String name, String message, int statusCode)?
        cancelException,
    TResult? Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        sendTimeoutException,
  }) {
    return apiException?.call(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, String message, int statusCode)?
        formatException,
    TResult Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult Function(String name, String message, int statusCode)? apiException,
    TResult Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult Function(String name, String message, int statusCode)?
        cancelException,
    TResult Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        sendTimeoutException,
    required TResult orElse(),
  }) {
    if (apiException != null) {
      return apiException(name, message, statusCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FormatException value) formatException,
    required TResult Function(_FetchDataException value) fetchDataException,
    required TResult Function(_ApiException value) apiException,
    required TResult Function(_TokenExpiredException value)
        tokenExpiredException,
    required TResult Function(_UnrecognizedException value)
        unrecognizedException,
    required TResult Function(_CancelException value) cancelException,
    required TResult Function(_ConnectTimeoutException value)
        connectTimeoutException,
    required TResult Function(_ReceiveTimeoutException value)
        receiveTimeoutException,
    required TResult Function(_SendTimeoutException value) sendTimeoutException,
  }) {
    return apiException(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FormatException value)? formatException,
    TResult? Function(_FetchDataException value)? fetchDataException,
    TResult? Function(_ApiException value)? apiException,
    TResult? Function(_TokenExpiredException value)? tokenExpiredException,
    TResult? Function(_UnrecognizedException value)? unrecognizedException,
    TResult? Function(_CancelException value)? cancelException,
    TResult? Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult? Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult? Function(_SendTimeoutException value)? sendTimeoutException,
  }) {
    return apiException?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FormatException value)? formatException,
    TResult Function(_FetchDataException value)? fetchDataException,
    TResult Function(_ApiException value)? apiException,
    TResult Function(_TokenExpiredException value)? tokenExpiredException,
    TResult Function(_UnrecognizedException value)? unrecognizedException,
    TResult Function(_CancelException value)? cancelException,
    TResult Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult Function(_SendTimeoutException value)? sendTimeoutException,
    required TResult orElse(),
  }) {
    if (apiException != null) {
      return apiException(this);
    }
    return orElse();
  }
}

abstract class _ApiException implements NetworkException {
  const factory _ApiException(
      {required final String name,
      required final String message,
      required final int statusCode}) = _$ApiExceptionImpl;

  @override
  String get name;
  @override
  String get message;
  @override
  int get statusCode;
  @override
  @JsonKey(ignore: true)
  _$$ApiExceptionImplCopyWith<_$ApiExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TokenExpiredExceptionImplCopyWith<$Res>
    implements $NetworkExceptionCopyWith<$Res> {
  factory _$$TokenExpiredExceptionImplCopyWith(
          _$TokenExpiredExceptionImpl value,
          $Res Function(_$TokenExpiredExceptionImpl) then) =
      __$$TokenExpiredExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String message, int statusCode});
}

/// @nodoc
class __$$TokenExpiredExceptionImplCopyWithImpl<$Res>
    extends _$NetworkExceptionCopyWithImpl<$Res, _$TokenExpiredExceptionImpl>
    implements _$$TokenExpiredExceptionImplCopyWith<$Res> {
  __$$TokenExpiredExceptionImplCopyWithImpl(_$TokenExpiredExceptionImpl _value,
      $Res Function(_$TokenExpiredExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? message = null,
    Object? statusCode = null,
  }) {
    return _then(_$TokenExpiredExceptionImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$TokenExpiredExceptionImpl implements _TokenExpiredException {
  const _$TokenExpiredExceptionImpl(
      {required this.name, required this.message, required this.statusCode});

  @override
  final String name;
  @override
  final String message;
  @override
  final int statusCode;

  @override
  String toString() {
    return 'NetworkException.tokenExpiredException(name: $name, message: $message, statusCode: $statusCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TokenExpiredExceptionImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, message, statusCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TokenExpiredExceptionImplCopyWith<_$TokenExpiredExceptionImpl>
      get copyWith => __$$TokenExpiredExceptionImplCopyWithImpl<
          _$TokenExpiredExceptionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, String message, int statusCode)
        formatException,
    required TResult Function(String name, String message, int statusCode)
        fetchDataException,
    required TResult Function(String name, String message, int statusCode)
        apiException,
    required TResult Function(String name, String message, int statusCode)
        tokenExpiredException,
    required TResult Function(String name, String message, int statusCode)
        unrecognizedException,
    required TResult Function(String name, String message, int statusCode)
        cancelException,
    required TResult Function(String name, String message, int statusCode)
        connectTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        receiveTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        sendTimeoutException,
  }) {
    return tokenExpiredException(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, String message, int statusCode)?
        formatException,
    TResult? Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult? Function(String name, String message, int statusCode)?
        apiException,
    TResult? Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult? Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult? Function(String name, String message, int statusCode)?
        cancelException,
    TResult? Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        sendTimeoutException,
  }) {
    return tokenExpiredException?.call(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, String message, int statusCode)?
        formatException,
    TResult Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult Function(String name, String message, int statusCode)? apiException,
    TResult Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult Function(String name, String message, int statusCode)?
        cancelException,
    TResult Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        sendTimeoutException,
    required TResult orElse(),
  }) {
    if (tokenExpiredException != null) {
      return tokenExpiredException(name, message, statusCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FormatException value) formatException,
    required TResult Function(_FetchDataException value) fetchDataException,
    required TResult Function(_ApiException value) apiException,
    required TResult Function(_TokenExpiredException value)
        tokenExpiredException,
    required TResult Function(_UnrecognizedException value)
        unrecognizedException,
    required TResult Function(_CancelException value) cancelException,
    required TResult Function(_ConnectTimeoutException value)
        connectTimeoutException,
    required TResult Function(_ReceiveTimeoutException value)
        receiveTimeoutException,
    required TResult Function(_SendTimeoutException value) sendTimeoutException,
  }) {
    return tokenExpiredException(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FormatException value)? formatException,
    TResult? Function(_FetchDataException value)? fetchDataException,
    TResult? Function(_ApiException value)? apiException,
    TResult? Function(_TokenExpiredException value)? tokenExpiredException,
    TResult? Function(_UnrecognizedException value)? unrecognizedException,
    TResult? Function(_CancelException value)? cancelException,
    TResult? Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult? Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult? Function(_SendTimeoutException value)? sendTimeoutException,
  }) {
    return tokenExpiredException?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FormatException value)? formatException,
    TResult Function(_FetchDataException value)? fetchDataException,
    TResult Function(_ApiException value)? apiException,
    TResult Function(_TokenExpiredException value)? tokenExpiredException,
    TResult Function(_UnrecognizedException value)? unrecognizedException,
    TResult Function(_CancelException value)? cancelException,
    TResult Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult Function(_SendTimeoutException value)? sendTimeoutException,
    required TResult orElse(),
  }) {
    if (tokenExpiredException != null) {
      return tokenExpiredException(this);
    }
    return orElse();
  }
}

abstract class _TokenExpiredException implements NetworkException {
  const factory _TokenExpiredException(
      {required final String name,
      required final String message,
      required final int statusCode}) = _$TokenExpiredExceptionImpl;

  @override
  String get name;
  @override
  String get message;
  @override
  int get statusCode;
  @override
  @JsonKey(ignore: true)
  _$$TokenExpiredExceptionImplCopyWith<_$TokenExpiredExceptionImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnrecognizedExceptionImplCopyWith<$Res>
    implements $NetworkExceptionCopyWith<$Res> {
  factory _$$UnrecognizedExceptionImplCopyWith(
          _$UnrecognizedExceptionImpl value,
          $Res Function(_$UnrecognizedExceptionImpl) then) =
      __$$UnrecognizedExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String message, int statusCode});
}

/// @nodoc
class __$$UnrecognizedExceptionImplCopyWithImpl<$Res>
    extends _$NetworkExceptionCopyWithImpl<$Res, _$UnrecognizedExceptionImpl>
    implements _$$UnrecognizedExceptionImplCopyWith<$Res> {
  __$$UnrecognizedExceptionImplCopyWithImpl(_$UnrecognizedExceptionImpl _value,
      $Res Function(_$UnrecognizedExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? message = null,
    Object? statusCode = null,
  }) {
    return _then(_$UnrecognizedExceptionImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$UnrecognizedExceptionImpl implements _UnrecognizedException {
  const _$UnrecognizedExceptionImpl(
      {required this.name, required this.message, required this.statusCode});

  @override
  final String name;
  @override
  final String message;
  @override
  final int statusCode;

  @override
  String toString() {
    return 'NetworkException.unrecognizedException(name: $name, message: $message, statusCode: $statusCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnrecognizedExceptionImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, message, statusCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UnrecognizedExceptionImplCopyWith<_$UnrecognizedExceptionImpl>
      get copyWith => __$$UnrecognizedExceptionImplCopyWithImpl<
          _$UnrecognizedExceptionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, String message, int statusCode)
        formatException,
    required TResult Function(String name, String message, int statusCode)
        fetchDataException,
    required TResult Function(String name, String message, int statusCode)
        apiException,
    required TResult Function(String name, String message, int statusCode)
        tokenExpiredException,
    required TResult Function(String name, String message, int statusCode)
        unrecognizedException,
    required TResult Function(String name, String message, int statusCode)
        cancelException,
    required TResult Function(String name, String message, int statusCode)
        connectTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        receiveTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        sendTimeoutException,
  }) {
    return unrecognizedException(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, String message, int statusCode)?
        formatException,
    TResult? Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult? Function(String name, String message, int statusCode)?
        apiException,
    TResult? Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult? Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult? Function(String name, String message, int statusCode)?
        cancelException,
    TResult? Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        sendTimeoutException,
  }) {
    return unrecognizedException?.call(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, String message, int statusCode)?
        formatException,
    TResult Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult Function(String name, String message, int statusCode)? apiException,
    TResult Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult Function(String name, String message, int statusCode)?
        cancelException,
    TResult Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        sendTimeoutException,
    required TResult orElse(),
  }) {
    if (unrecognizedException != null) {
      return unrecognizedException(name, message, statusCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FormatException value) formatException,
    required TResult Function(_FetchDataException value) fetchDataException,
    required TResult Function(_ApiException value) apiException,
    required TResult Function(_TokenExpiredException value)
        tokenExpiredException,
    required TResult Function(_UnrecognizedException value)
        unrecognizedException,
    required TResult Function(_CancelException value) cancelException,
    required TResult Function(_ConnectTimeoutException value)
        connectTimeoutException,
    required TResult Function(_ReceiveTimeoutException value)
        receiveTimeoutException,
    required TResult Function(_SendTimeoutException value) sendTimeoutException,
  }) {
    return unrecognizedException(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FormatException value)? formatException,
    TResult? Function(_FetchDataException value)? fetchDataException,
    TResult? Function(_ApiException value)? apiException,
    TResult? Function(_TokenExpiredException value)? tokenExpiredException,
    TResult? Function(_UnrecognizedException value)? unrecognizedException,
    TResult? Function(_CancelException value)? cancelException,
    TResult? Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult? Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult? Function(_SendTimeoutException value)? sendTimeoutException,
  }) {
    return unrecognizedException?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FormatException value)? formatException,
    TResult Function(_FetchDataException value)? fetchDataException,
    TResult Function(_ApiException value)? apiException,
    TResult Function(_TokenExpiredException value)? tokenExpiredException,
    TResult Function(_UnrecognizedException value)? unrecognizedException,
    TResult Function(_CancelException value)? cancelException,
    TResult Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult Function(_SendTimeoutException value)? sendTimeoutException,
    required TResult orElse(),
  }) {
    if (unrecognizedException != null) {
      return unrecognizedException(this);
    }
    return orElse();
  }
}

abstract class _UnrecognizedException implements NetworkException {
  const factory _UnrecognizedException(
      {required final String name,
      required final String message,
      required final int statusCode}) = _$UnrecognizedExceptionImpl;

  @override
  String get name;
  @override
  String get message;
  @override
  int get statusCode;
  @override
  @JsonKey(ignore: true)
  _$$UnrecognizedExceptionImplCopyWith<_$UnrecognizedExceptionImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CancelExceptionImplCopyWith<$Res>
    implements $NetworkExceptionCopyWith<$Res> {
  factory _$$CancelExceptionImplCopyWith(_$CancelExceptionImpl value,
          $Res Function(_$CancelExceptionImpl) then) =
      __$$CancelExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String message, int statusCode});
}

/// @nodoc
class __$$CancelExceptionImplCopyWithImpl<$Res>
    extends _$NetworkExceptionCopyWithImpl<$Res, _$CancelExceptionImpl>
    implements _$$CancelExceptionImplCopyWith<$Res> {
  __$$CancelExceptionImplCopyWithImpl(
      _$CancelExceptionImpl _value, $Res Function(_$CancelExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? message = null,
    Object? statusCode = null,
  }) {
    return _then(_$CancelExceptionImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$CancelExceptionImpl implements _CancelException {
  const _$CancelExceptionImpl(
      {required this.name, required this.message, required this.statusCode});

  @override
  final String name;
  @override
  final String message;
  @override
  final int statusCode;

  @override
  String toString() {
    return 'NetworkException.cancelException(name: $name, message: $message, statusCode: $statusCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CancelExceptionImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, message, statusCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CancelExceptionImplCopyWith<_$CancelExceptionImpl> get copyWith =>
      __$$CancelExceptionImplCopyWithImpl<_$CancelExceptionImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, String message, int statusCode)
        formatException,
    required TResult Function(String name, String message, int statusCode)
        fetchDataException,
    required TResult Function(String name, String message, int statusCode)
        apiException,
    required TResult Function(String name, String message, int statusCode)
        tokenExpiredException,
    required TResult Function(String name, String message, int statusCode)
        unrecognizedException,
    required TResult Function(String name, String message, int statusCode)
        cancelException,
    required TResult Function(String name, String message, int statusCode)
        connectTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        receiveTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        sendTimeoutException,
  }) {
    return cancelException(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, String message, int statusCode)?
        formatException,
    TResult? Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult? Function(String name, String message, int statusCode)?
        apiException,
    TResult? Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult? Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult? Function(String name, String message, int statusCode)?
        cancelException,
    TResult? Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        sendTimeoutException,
  }) {
    return cancelException?.call(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, String message, int statusCode)?
        formatException,
    TResult Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult Function(String name, String message, int statusCode)? apiException,
    TResult Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult Function(String name, String message, int statusCode)?
        cancelException,
    TResult Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        sendTimeoutException,
    required TResult orElse(),
  }) {
    if (cancelException != null) {
      return cancelException(name, message, statusCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FormatException value) formatException,
    required TResult Function(_FetchDataException value) fetchDataException,
    required TResult Function(_ApiException value) apiException,
    required TResult Function(_TokenExpiredException value)
        tokenExpiredException,
    required TResult Function(_UnrecognizedException value)
        unrecognizedException,
    required TResult Function(_CancelException value) cancelException,
    required TResult Function(_ConnectTimeoutException value)
        connectTimeoutException,
    required TResult Function(_ReceiveTimeoutException value)
        receiveTimeoutException,
    required TResult Function(_SendTimeoutException value) sendTimeoutException,
  }) {
    return cancelException(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FormatException value)? formatException,
    TResult? Function(_FetchDataException value)? fetchDataException,
    TResult? Function(_ApiException value)? apiException,
    TResult? Function(_TokenExpiredException value)? tokenExpiredException,
    TResult? Function(_UnrecognizedException value)? unrecognizedException,
    TResult? Function(_CancelException value)? cancelException,
    TResult? Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult? Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult? Function(_SendTimeoutException value)? sendTimeoutException,
  }) {
    return cancelException?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FormatException value)? formatException,
    TResult Function(_FetchDataException value)? fetchDataException,
    TResult Function(_ApiException value)? apiException,
    TResult Function(_TokenExpiredException value)? tokenExpiredException,
    TResult Function(_UnrecognizedException value)? unrecognizedException,
    TResult Function(_CancelException value)? cancelException,
    TResult Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult Function(_SendTimeoutException value)? sendTimeoutException,
    required TResult orElse(),
  }) {
    if (cancelException != null) {
      return cancelException(this);
    }
    return orElse();
  }
}

abstract class _CancelException implements NetworkException {
  const factory _CancelException(
      {required final String name,
      required final String message,
      required final int statusCode}) = _$CancelExceptionImpl;

  @override
  String get name;
  @override
  String get message;
  @override
  int get statusCode;
  @override
  @JsonKey(ignore: true)
  _$$CancelExceptionImplCopyWith<_$CancelExceptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ConnectTimeoutExceptionImplCopyWith<$Res>
    implements $NetworkExceptionCopyWith<$Res> {
  factory _$$ConnectTimeoutExceptionImplCopyWith(
          _$ConnectTimeoutExceptionImpl value,
          $Res Function(_$ConnectTimeoutExceptionImpl) then) =
      __$$ConnectTimeoutExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String message, int statusCode});
}

/// @nodoc
class __$$ConnectTimeoutExceptionImplCopyWithImpl<$Res>
    extends _$NetworkExceptionCopyWithImpl<$Res, _$ConnectTimeoutExceptionImpl>
    implements _$$ConnectTimeoutExceptionImplCopyWith<$Res> {
  __$$ConnectTimeoutExceptionImplCopyWithImpl(
      _$ConnectTimeoutExceptionImpl _value,
      $Res Function(_$ConnectTimeoutExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? message = null,
    Object? statusCode = null,
  }) {
    return _then(_$ConnectTimeoutExceptionImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ConnectTimeoutExceptionImpl implements _ConnectTimeoutException {
  const _$ConnectTimeoutExceptionImpl(
      {required this.name, required this.message, required this.statusCode});

  @override
  final String name;
  @override
  final String message;
  @override
  final int statusCode;

  @override
  String toString() {
    return 'NetworkException.connectTimeoutException(name: $name, message: $message, statusCode: $statusCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConnectTimeoutExceptionImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, message, statusCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ConnectTimeoutExceptionImplCopyWith<_$ConnectTimeoutExceptionImpl>
      get copyWith => __$$ConnectTimeoutExceptionImplCopyWithImpl<
          _$ConnectTimeoutExceptionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, String message, int statusCode)
        formatException,
    required TResult Function(String name, String message, int statusCode)
        fetchDataException,
    required TResult Function(String name, String message, int statusCode)
        apiException,
    required TResult Function(String name, String message, int statusCode)
        tokenExpiredException,
    required TResult Function(String name, String message, int statusCode)
        unrecognizedException,
    required TResult Function(String name, String message, int statusCode)
        cancelException,
    required TResult Function(String name, String message, int statusCode)
        connectTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        receiveTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        sendTimeoutException,
  }) {
    return connectTimeoutException(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, String message, int statusCode)?
        formatException,
    TResult? Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult? Function(String name, String message, int statusCode)?
        apiException,
    TResult? Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult? Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult? Function(String name, String message, int statusCode)?
        cancelException,
    TResult? Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        sendTimeoutException,
  }) {
    return connectTimeoutException?.call(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, String message, int statusCode)?
        formatException,
    TResult Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult Function(String name, String message, int statusCode)? apiException,
    TResult Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult Function(String name, String message, int statusCode)?
        cancelException,
    TResult Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        sendTimeoutException,
    required TResult orElse(),
  }) {
    if (connectTimeoutException != null) {
      return connectTimeoutException(name, message, statusCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FormatException value) formatException,
    required TResult Function(_FetchDataException value) fetchDataException,
    required TResult Function(_ApiException value) apiException,
    required TResult Function(_TokenExpiredException value)
        tokenExpiredException,
    required TResult Function(_UnrecognizedException value)
        unrecognizedException,
    required TResult Function(_CancelException value) cancelException,
    required TResult Function(_ConnectTimeoutException value)
        connectTimeoutException,
    required TResult Function(_ReceiveTimeoutException value)
        receiveTimeoutException,
    required TResult Function(_SendTimeoutException value) sendTimeoutException,
  }) {
    return connectTimeoutException(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FormatException value)? formatException,
    TResult? Function(_FetchDataException value)? fetchDataException,
    TResult? Function(_ApiException value)? apiException,
    TResult? Function(_TokenExpiredException value)? tokenExpiredException,
    TResult? Function(_UnrecognizedException value)? unrecognizedException,
    TResult? Function(_CancelException value)? cancelException,
    TResult? Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult? Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult? Function(_SendTimeoutException value)? sendTimeoutException,
  }) {
    return connectTimeoutException?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FormatException value)? formatException,
    TResult Function(_FetchDataException value)? fetchDataException,
    TResult Function(_ApiException value)? apiException,
    TResult Function(_TokenExpiredException value)? tokenExpiredException,
    TResult Function(_UnrecognizedException value)? unrecognizedException,
    TResult Function(_CancelException value)? cancelException,
    TResult Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult Function(_SendTimeoutException value)? sendTimeoutException,
    required TResult orElse(),
  }) {
    if (connectTimeoutException != null) {
      return connectTimeoutException(this);
    }
    return orElse();
  }
}

abstract class _ConnectTimeoutException implements NetworkException {
  const factory _ConnectTimeoutException(
      {required final String name,
      required final String message,
      required final int statusCode}) = _$ConnectTimeoutExceptionImpl;

  @override
  String get name;
  @override
  String get message;
  @override
  int get statusCode;
  @override
  @JsonKey(ignore: true)
  _$$ConnectTimeoutExceptionImplCopyWith<_$ConnectTimeoutExceptionImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReceiveTimeoutExceptionImplCopyWith<$Res>
    implements $NetworkExceptionCopyWith<$Res> {
  factory _$$ReceiveTimeoutExceptionImplCopyWith(
          _$ReceiveTimeoutExceptionImpl value,
          $Res Function(_$ReceiveTimeoutExceptionImpl) then) =
      __$$ReceiveTimeoutExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String message, int statusCode});
}

/// @nodoc
class __$$ReceiveTimeoutExceptionImplCopyWithImpl<$Res>
    extends _$NetworkExceptionCopyWithImpl<$Res, _$ReceiveTimeoutExceptionImpl>
    implements _$$ReceiveTimeoutExceptionImplCopyWith<$Res> {
  __$$ReceiveTimeoutExceptionImplCopyWithImpl(
      _$ReceiveTimeoutExceptionImpl _value,
      $Res Function(_$ReceiveTimeoutExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? message = null,
    Object? statusCode = null,
  }) {
    return _then(_$ReceiveTimeoutExceptionImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ReceiveTimeoutExceptionImpl implements _ReceiveTimeoutException {
  const _$ReceiveTimeoutExceptionImpl(
      {required this.name, required this.message, required this.statusCode});

  @override
  final String name;
  @override
  final String message;
  @override
  final int statusCode;

  @override
  String toString() {
    return 'NetworkException.receiveTimeoutException(name: $name, message: $message, statusCode: $statusCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReceiveTimeoutExceptionImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, message, statusCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReceiveTimeoutExceptionImplCopyWith<_$ReceiveTimeoutExceptionImpl>
      get copyWith => __$$ReceiveTimeoutExceptionImplCopyWithImpl<
          _$ReceiveTimeoutExceptionImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, String message, int statusCode)
        formatException,
    required TResult Function(String name, String message, int statusCode)
        fetchDataException,
    required TResult Function(String name, String message, int statusCode)
        apiException,
    required TResult Function(String name, String message, int statusCode)
        tokenExpiredException,
    required TResult Function(String name, String message, int statusCode)
        unrecognizedException,
    required TResult Function(String name, String message, int statusCode)
        cancelException,
    required TResult Function(String name, String message, int statusCode)
        connectTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        receiveTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        sendTimeoutException,
  }) {
    return receiveTimeoutException(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, String message, int statusCode)?
        formatException,
    TResult? Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult? Function(String name, String message, int statusCode)?
        apiException,
    TResult? Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult? Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult? Function(String name, String message, int statusCode)?
        cancelException,
    TResult? Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        sendTimeoutException,
  }) {
    return receiveTimeoutException?.call(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, String message, int statusCode)?
        formatException,
    TResult Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult Function(String name, String message, int statusCode)? apiException,
    TResult Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult Function(String name, String message, int statusCode)?
        cancelException,
    TResult Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        sendTimeoutException,
    required TResult orElse(),
  }) {
    if (receiveTimeoutException != null) {
      return receiveTimeoutException(name, message, statusCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FormatException value) formatException,
    required TResult Function(_FetchDataException value) fetchDataException,
    required TResult Function(_ApiException value) apiException,
    required TResult Function(_TokenExpiredException value)
        tokenExpiredException,
    required TResult Function(_UnrecognizedException value)
        unrecognizedException,
    required TResult Function(_CancelException value) cancelException,
    required TResult Function(_ConnectTimeoutException value)
        connectTimeoutException,
    required TResult Function(_ReceiveTimeoutException value)
        receiveTimeoutException,
    required TResult Function(_SendTimeoutException value) sendTimeoutException,
  }) {
    return receiveTimeoutException(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FormatException value)? formatException,
    TResult? Function(_FetchDataException value)? fetchDataException,
    TResult? Function(_ApiException value)? apiException,
    TResult? Function(_TokenExpiredException value)? tokenExpiredException,
    TResult? Function(_UnrecognizedException value)? unrecognizedException,
    TResult? Function(_CancelException value)? cancelException,
    TResult? Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult? Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult? Function(_SendTimeoutException value)? sendTimeoutException,
  }) {
    return receiveTimeoutException?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FormatException value)? formatException,
    TResult Function(_FetchDataException value)? fetchDataException,
    TResult Function(_ApiException value)? apiException,
    TResult Function(_TokenExpiredException value)? tokenExpiredException,
    TResult Function(_UnrecognizedException value)? unrecognizedException,
    TResult Function(_CancelException value)? cancelException,
    TResult Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult Function(_SendTimeoutException value)? sendTimeoutException,
    required TResult orElse(),
  }) {
    if (receiveTimeoutException != null) {
      return receiveTimeoutException(this);
    }
    return orElse();
  }
}

abstract class _ReceiveTimeoutException implements NetworkException {
  const factory _ReceiveTimeoutException(
      {required final String name,
      required final String message,
      required final int statusCode}) = _$ReceiveTimeoutExceptionImpl;

  @override
  String get name;
  @override
  String get message;
  @override
  int get statusCode;
  @override
  @JsonKey(ignore: true)
  _$$ReceiveTimeoutExceptionImplCopyWith<_$ReceiveTimeoutExceptionImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SendTimeoutExceptionImplCopyWith<$Res>
    implements $NetworkExceptionCopyWith<$Res> {
  factory _$$SendTimeoutExceptionImplCopyWith(_$SendTimeoutExceptionImpl value,
          $Res Function(_$SendTimeoutExceptionImpl) then) =
      __$$SendTimeoutExceptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String message, int statusCode});
}

/// @nodoc
class __$$SendTimeoutExceptionImplCopyWithImpl<$Res>
    extends _$NetworkExceptionCopyWithImpl<$Res, _$SendTimeoutExceptionImpl>
    implements _$$SendTimeoutExceptionImplCopyWith<$Res> {
  __$$SendTimeoutExceptionImplCopyWithImpl(_$SendTimeoutExceptionImpl _value,
      $Res Function(_$SendTimeoutExceptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? message = null,
    Object? statusCode = null,
  }) {
    return _then(_$SendTimeoutExceptionImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$SendTimeoutExceptionImpl implements _SendTimeoutException {
  const _$SendTimeoutExceptionImpl(
      {required this.name, required this.message, required this.statusCode});

  @override
  final String name;
  @override
  final String message;
  @override
  final int statusCode;

  @override
  String toString() {
    return 'NetworkException.sendTimeoutException(name: $name, message: $message, statusCode: $statusCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendTimeoutExceptionImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, message, statusCode);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SendTimeoutExceptionImplCopyWith<_$SendTimeoutExceptionImpl>
      get copyWith =>
          __$$SendTimeoutExceptionImplCopyWithImpl<_$SendTimeoutExceptionImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String name, String message, int statusCode)
        formatException,
    required TResult Function(String name, String message, int statusCode)
        fetchDataException,
    required TResult Function(String name, String message, int statusCode)
        apiException,
    required TResult Function(String name, String message, int statusCode)
        tokenExpiredException,
    required TResult Function(String name, String message, int statusCode)
        unrecognizedException,
    required TResult Function(String name, String message, int statusCode)
        cancelException,
    required TResult Function(String name, String message, int statusCode)
        connectTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        receiveTimeoutException,
    required TResult Function(String name, String message, int statusCode)
        sendTimeoutException,
  }) {
    return sendTimeoutException(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String name, String message, int statusCode)?
        formatException,
    TResult? Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult? Function(String name, String message, int statusCode)?
        apiException,
    TResult? Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult? Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult? Function(String name, String message, int statusCode)?
        cancelException,
    TResult? Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult? Function(String name, String message, int statusCode)?
        sendTimeoutException,
  }) {
    return sendTimeoutException?.call(name, message, statusCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String name, String message, int statusCode)?
        formatException,
    TResult Function(String name, String message, int statusCode)?
        fetchDataException,
    TResult Function(String name, String message, int statusCode)? apiException,
    TResult Function(String name, String message, int statusCode)?
        tokenExpiredException,
    TResult Function(String name, String message, int statusCode)?
        unrecognizedException,
    TResult Function(String name, String message, int statusCode)?
        cancelException,
    TResult Function(String name, String message, int statusCode)?
        connectTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        receiveTimeoutException,
    TResult Function(String name, String message, int statusCode)?
        sendTimeoutException,
    required TResult orElse(),
  }) {
    if (sendTimeoutException != null) {
      return sendTimeoutException(name, message, statusCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FormatException value) formatException,
    required TResult Function(_FetchDataException value) fetchDataException,
    required TResult Function(_ApiException value) apiException,
    required TResult Function(_TokenExpiredException value)
        tokenExpiredException,
    required TResult Function(_UnrecognizedException value)
        unrecognizedException,
    required TResult Function(_CancelException value) cancelException,
    required TResult Function(_ConnectTimeoutException value)
        connectTimeoutException,
    required TResult Function(_ReceiveTimeoutException value)
        receiveTimeoutException,
    required TResult Function(_SendTimeoutException value) sendTimeoutException,
  }) {
    return sendTimeoutException(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FormatException value)? formatException,
    TResult? Function(_FetchDataException value)? fetchDataException,
    TResult? Function(_ApiException value)? apiException,
    TResult? Function(_TokenExpiredException value)? tokenExpiredException,
    TResult? Function(_UnrecognizedException value)? unrecognizedException,
    TResult? Function(_CancelException value)? cancelException,
    TResult? Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult? Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult? Function(_SendTimeoutException value)? sendTimeoutException,
  }) {
    return sendTimeoutException?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FormatException value)? formatException,
    TResult Function(_FetchDataException value)? fetchDataException,
    TResult Function(_ApiException value)? apiException,
    TResult Function(_TokenExpiredException value)? tokenExpiredException,
    TResult Function(_UnrecognizedException value)? unrecognizedException,
    TResult Function(_CancelException value)? cancelException,
    TResult Function(_ConnectTimeoutException value)? connectTimeoutException,
    TResult Function(_ReceiveTimeoutException value)? receiveTimeoutException,
    TResult Function(_SendTimeoutException value)? sendTimeoutException,
    required TResult orElse(),
  }) {
    if (sendTimeoutException != null) {
      return sendTimeoutException(this);
    }
    return orElse();
  }
}

abstract class _SendTimeoutException implements NetworkException {
  const factory _SendTimeoutException(
      {required final String name,
      required final String message,
      required final int statusCode}) = _$SendTimeoutExceptionImpl;

  @override
  String get name;
  @override
  String get message;
  @override
  int get statusCode;
  @override
  @JsonKey(ignore: true)
  _$$SendTimeoutExceptionImplCopyWith<_$SendTimeoutExceptionImpl>
      get copyWith => throw _privateConstructorUsedError;
}
