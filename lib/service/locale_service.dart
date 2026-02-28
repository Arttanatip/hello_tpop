import 'package:flutter/material.dart';
import 'package:hello_tpop/models/entity/language_entity.dart';

class LocaleService {
  LocaleService._();

  static final LocaleService instance = LocaleService._();

  LanguageEntity _language = LanguageEntity();
  Locale _locale = const Locale('th');

  LanguageEntity get appLanguage => _language;

  Locale get locale => _locale;

  VoidCallback? onLanguageChanged;

  void updateLanguage(LanguageEntity language) {
    _language = language;
    onLanguageChanged?.call();
  }

  void updateLocale(Locale locale) => _locale = locale;
}
