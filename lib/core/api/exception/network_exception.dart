import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hello_tpop/core/api/exception/exception_constants.dart';
import 'package:hello_tpop/models/base_error.dart';

part 'network_exception.freezed.dart';

@freezed
class NetworkException with _$NetworkException {
  const factory NetworkException.formatException({
    required String name,
    required String message,
    required int statusCode,
  }) = _FormatException;

  const factory NetworkException.fetchDataException({
    required String name,
    required String message,
    required int statusCode,
  }) = _FetchDataException;

  const factory NetworkException.apiException({
    required String name,
    required String message,
    required int statusCode,
  }) = _ApiException;

  const factory NetworkException.tokenExpiredException({
    required String name,
    required String message,
    required int statusCode,
  }) = _TokenExpiredException;

  const factory NetworkException.unrecognizedException({
    required String name,
    required String message,
    required int statusCode,
  }) = _UnrecognizedException;

  const factory NetworkException.cancelException({
    required String name,
    required String message,
    required int statusCode,
  }) = _CancelException;

  const factory NetworkException.connectTimeoutException({
    required String name,
    required String message,
    required int statusCode,
  }) = _ConnectTimeoutException;

  const factory NetworkException.receiveTimeoutException({
    required String name,
    required String message,
    required int statusCode,
  }) = _ReceiveTimeoutException;

  const factory NetworkException.sendTimeoutException({
    required String name,
    required String message,
    required int statusCode,
  }) = _SendTimeoutException;

  static NetworkException getDioException(Exception error) {
    if (error is DioException) {
      final statusCode = error.response?.statusCode ?? 0;

      switch (error.type) {
        case DioExceptionType.cancel:
          return NetworkException.cancelException(
            name: ExceptionConstants.cancelException,
            message: 'Request cancelled prematurely',
            statusCode: statusCode,
          );
        case DioExceptionType.connectionTimeout:
          return NetworkException.connectTimeoutException(
            name: ExceptionConstants.connectTimeoutException,
            message: 'Connection not established',
            statusCode: statusCode,
          );
        case DioExceptionType.sendTimeout:
          return NetworkException.sendTimeoutException(
            name: ExceptionConstants.sendTimeoutException,
            message: 'Failed to send',
            statusCode: statusCode,
          );
        case DioExceptionType.receiveTimeout:
          return NetworkException.receiveTimeoutException(
            name: ExceptionConstants.receiveTimeoutException,
            message: 'Failed to receive',
            statusCode: statusCode,
          );
        case DioExceptionType.badResponse:
          final data = error.response?.data;
          BaseError? baseError;
          if (data is Map<String, dynamic>) {
            baseError = BaseErrorEntity.fromJson(data).error;
          }
          final name = baseError?.type ?? 'API_ERROR';
          final message = baseError?.message ?? 'Something went wrong';
          if (statusCode == 401 ||
              name == ExceptionConstants.tokenExpiredException) {
            return NetworkException.tokenExpiredException(
              name: name,
              message: message,
              statusCode: statusCode,
            );
          }
          return NetworkException.apiException(
            name: name,
            message: message,
            statusCode: statusCode,
          );
        case DioExceptionType.connectionError:
          return NetworkException.fetchDataException(
            name: ExceptionConstants.fetchDataException,
            message: 'No internet connection',
            statusCode: statusCode,
          );
        case DioExceptionType.badCertificate:
          return NetworkException.fetchDataException(
            name: ExceptionConstants.fetchDataException,
            message: 'Bad certificate',
            statusCode: statusCode,
          );
        case DioExceptionType.unknown:
          final msg = error.message ?? '';
          if (msg.contains(ExceptionConstants.socketException)) {
            return NetworkException.fetchDataException(
              name: ExceptionConstants.fetchDataException,
              message: 'No internet connection',
              statusCode: statusCode,
            );
          }
          return NetworkException.unrecognizedException(
            name: ExceptionConstants.unrecognizedException,
            message: msg.isNotEmpty ? msg : 'Unknown error',
            statusCode: statusCode,
          );
      }
    }

    if (error is FormatException) {
      return NetworkException.formatException(
        name: ExceptionConstants.formatException,
        message: error.message,
        statusCode: 0,
      );
    }

    return const NetworkException.unrecognizedException(
      name: ExceptionConstants.unrecognizedException,
      message: 'Error unrecognized',
      statusCode: 0,
    );
  }
}
