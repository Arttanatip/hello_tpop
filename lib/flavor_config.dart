import 'package:firebase_core/firebase_core.dart';

class FlavorConfig {
  FlavorConfig._({
    required this.apiBaseUrl,
    required this.firebaseOptions,
  });
  static FlavorConfig? _instance;
  static FlavorConfig get instance => _instance!;

  factory FlavorConfig.create({
    required String apiBaseUrl,
    required FirebaseOptions firebaseOptions,
  }) {
    return _instance ??= FlavorConfig._(
      apiBaseUrl: apiBaseUrl,
      firebaseOptions: firebaseOptions,
    );
  }

  final String apiBaseUrl;
  final FirebaseOptions firebaseOptions;
}
