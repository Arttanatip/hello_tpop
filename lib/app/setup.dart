import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hello_tpop/flavor_config.dart';

Future<void> setup({required FlavorConfig flavorConfig}) async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  //initialize firebase
  // await Firebase.initializeApp(options: flavorConfig.firebaseOptions);
}
