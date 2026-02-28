import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hello_tpop/app/app_localization.dart';
import 'package:hello_tpop/app/router.dart';
import 'package:hello_tpop/providers/language_provider.dart';
import 'package:hello_tpop/utils/app_loading.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AppLaunch extends ConsumerWidget {
  const AppLaunch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      routerConfig: appRouter,
      title: 'T-POP',
      debugShowCheckedModeBanner: false,
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        DefaultCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('th'),
        Locale('en'),
      ],
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0D1A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE91E8C),
          brightness: Brightness.dark,
        ),
        fontFamily: 'Roboto',
      ),
      builder: AppLoading().builder,
    );
  }
}
