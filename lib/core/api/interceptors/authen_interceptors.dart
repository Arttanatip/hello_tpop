import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hello_tpop/models/base_error.dart';
import 'package:hello_tpop/models/entity/user_authen_token_entity.dart';
import 'package:hello_tpop/providers/language_provider.dart';
import 'package:hello_tpop/utils/jwt_utils.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AuthenticatedInterceptor extends QueuedInterceptor {
  final Ref _ref;
  final Dio _dio;

  AuthenticatedInterceptor(this._ref, this._dio) : super();

  String get _lang => _ref.read(localeProvider).languageCode;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // ตรงนี้ต้องดึงจาก SharedPreferences ครับผม
    final String accessToken = ''; // storage.getAccessToken()
    final String tokenType = ''; // storage.getTokenType()
    final String refreshToken = ''; // storage.getRefreshToken()
    final String currency = ''; // storage.getCurrency()

    final String deviceType = Platform.isAndroid ? 'android' : 'ios';

    /// Authorization header
    options.headers['Authorization'] =
        options.extra['hasPermission'] == true ? '$tokenType $accessToken' : '';
    options.headers['Accept-Language'] = _lang;
    options.headers['X-CURRENCY'] = currency.isEmpty ? 'THB' : currency;
    options.headers['X-DEVICE-TYPE'] = deviceType;

    /// Refresh token เมื่อ accessToken หมดอายุ
    if (accessToken.isNotEmpty && JwtUtils().isTokenExpired(accessToken)) {
      await _refreshToken(
        refreshToken: refreshToken,
        options: options,
        handler: handler,
      );
    } else {
      handler.next(options);
    }
  }

  Future<void> _refreshToken({
    required String refreshToken,
    required RequestOptions options,
    required RequestInterceptorHandler handler,
  }) async {
    try {
      final tokenDio = Dio()
        ..options = _dio.options.copyWith(
          headers: {'X-Api-Refresh-Token': refreshToken},
        );

      final response = await tokenDio.put('/users/refresh-token');
      final model = UserAuthenTokenEntity.fromJson(response.data);

      // บันทึก token ใหม่กลับไปที่ SharedPreferences ครับ
      // storage.setAccessToken(model.data?.accessToken ?? '')
      // storage.setRefreshToken(model.data?.refreshToken ?? '')
      // storage.setTokenType(model.data?.tokenType ?? '')

      // ส่ง token ใหม่ไปกับ request
      options.headers['Authorization'] =
          '${model.data?.tokenType} ${model.data?.accessToken}';

      handler.next(options);
    } on DioException catch (e) {
      final data = e.response?.data;
      // ถ้า refresh token ไม่ผ่านจะ handle force login ครับ

      final _ = data is Map<String, dynamic>
          ? BaseErrorEntity.fromJson(data).error
          : null;
      handler.reject(e, true);
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      //ตรงนี้จะ handle force login ครับ

      return handler.resolve(err.response!);
    }
    handler.next(err);
  }
}
