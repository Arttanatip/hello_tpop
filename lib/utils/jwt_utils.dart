import 'package:jwt_decoder/jwt_decoder.dart';

class JwtUtils {
  JwtUtils();

  dynamic decodeToken(String token) {
    try {
      final Map<String, dynamic> model = JwtDecoder.decode(token);
      return model;
    } on FormatException {
      print("decodeToken That string didn't look like Json.");
      return null;
    } on NoSuchMethodError {
      print('decodeToken That string was null!');
      return null;
    } catch (e) {
      print('decodeToken $e');
      return null;
    }
  }

  bool isTokenExpired(String accessToken) {
    if (accessToken.isEmpty) return true;
    try {
      return JwtDecoder.isExpired(accessToken);
    } catch (e) {
      print('isTokenExpired $e');
      return true;
    }
  }
}
