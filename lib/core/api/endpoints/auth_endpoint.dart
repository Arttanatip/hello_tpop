class AuthEndpoint {
  const AuthEndpoint();

  static const String _base = '/users';

  /// POST /users/login
  String login() => '$_base/login';

  /// POST /users/logout
  String logout() => '$_base/logout';

  /// PUT /users/refresh-token
  String refreshToken() => '$_base/refresh-token';

  /// POST /users/register
  String register() => '$_base/register';
}

