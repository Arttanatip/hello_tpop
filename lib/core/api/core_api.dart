import 'package:dio/dio.dart';

import 'package:hello_tpop/core/api/exception/network_exception.dart';

class CoreApi {
  /// An instance of [Dio] for executing network requests.
  late final Dio _dio;

  /// An instance of [CancelToken] used to pre-maturely cancel
  /// network requests.
  late final CancelToken _cancelToken;

  /// A public constructor that is used to create a Dio service and initialize
  /// the underlying [Dio] client.
  ///
  /// Attaches any external [Interceptor]s to the underlying [_dio] client.
  CoreApi({required Dio dioClient, Iterable<Interceptor>? interceptors})
      : _dio = dioClient,
        _cancelToken = CancelToken() {
    if (interceptors != null) _dio.interceptors.addAll(interceptors);
  }

  /// This method invokes the [cancel()] method on either the input
  /// [cancelToken] or internal [_cancelToken] to pre-maturely end all
  /// requests attached to this token.
  void cancelRequests({CancelToken? cancelToken}) {
    if (cancelToken == null) {
      _cancelToken.cancel('Cancelled');
    } else {
      cancelToken.cancel();
    }
  }

  post(String path, dynamic data, {bool hasPermission = true}) async {
    try {
      final optional = Options();
      optional.extra = {'hasPermission': hasPermission};
      return await _dio.post(
        path,
        data: data,
        options: optional,
        cancelToken: _cancelToken,
      );
    } on DioException catch (error) {
      throw NetworkException.getDioException(error);
    }
  }

  put(String path, dynamic data, {bool hasPermission = true}) async {
    try {
      final optional = Options();
      optional.extra = {'hasPermission': hasPermission};
      return await _dio.put(
        path,
        data: data,
        options: optional,
        cancelToken: _cancelToken,
      );
    } on DioException catch (error) {
      throw NetworkException.getDioException(error);
    }
  }

  delete(String path, dynamic data, {bool hasPermission = true}) async {
    try {
      final optional = Options();
      optional.extra = {'hasPermission': hasPermission};
      return await _dio.delete(
        path,
        data: data,
        options: optional,
        cancelToken: _cancelToken,
      );
    } on DioException catch (error) {
      throw NetworkException.getDioException(error);
    }
  }

  get(
    String path,
    dynamic query, {
    bool hasPermission = true,
    dynamic headers,
  }) async {
    try {
      final optional = Options();
      optional.extra = {'hasPermission': hasPermission};
      if (headers != null) {
        optional.headers = headers;
      }
      return await _dio.get(
        path,
        queryParameters: query,
        options: optional,
        cancelToken: _cancelToken,
      );
    } on DioException catch (error) {
      throw NetworkException.getDioException(error);
    }
  }

  putRefreshToken(String path, String token) async {
    try {
      final option = Options(headers: {'X-Api-Refresh-Token': token});
      option.extra = {'hasPermission': true};
      return await _dio.put(
        path,
        options: option,
        cancelToken: _cancelToken,
      );
    } on DioException catch (error) {
      throw NetworkException.getDioException(error);
    }
  }
}
