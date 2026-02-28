import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_tpop/app/app_launch.dart';
import 'package:hello_tpop/app/setup.dart';
import 'package:hello_tpop/configs/firebase_options_staging.dart';
import 'package:hello_tpop/flavor_config.dart';

void main() async {
  final flavorConfig = FlavorConfig.create(
    apiBaseUrl: 'https://jsonplaceholder.typicode.com',
    firebaseOptions: FirebaseOptionsStaging.currentPlatform,
  );

  await setup(flavorConfig: flavorConfig);

  runApp(const ProviderScope(child: AppLaunch()));
}
