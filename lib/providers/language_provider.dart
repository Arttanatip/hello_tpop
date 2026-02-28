import 'package:flutter/material.dart';
import 'package:hello_tpop/models/entity/language_entity.dart';
import 'package:hello_tpop/service/locale_service.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final localeProvider = StateProvider((ref) => const Locale('th', 'TH'));

final languageProvider = Provider<LanguageEntity>((ref) {
  LocaleService.instance.onLanguageChanged = () => ref.invalidateSelf();
  return LocaleService.instance.appLanguage;
});
