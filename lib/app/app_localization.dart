import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hello_tpop/models/entity/language_entity.dart';
import 'package:hello_tpop/service/locale_service.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static const LocalizationsDelegate<AppLocalizations> delegate =
      AppLocalizationsDelegate();

  Future<bool> load() async {
    final jsonString =
        await rootBundle.loadString('i18n/${locale.languageCode}.json');
    final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
    final languageEntity = LanguageEntity.fromJson(jsonMap);
    LocaleService.instance.updateLanguage(languageEntity);
    LocaleService.instance.updateLocale(locale);
    return Future.value(true);
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'th'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    final t = AppLocalizations(locale);
    await t.load();
    return t;
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
