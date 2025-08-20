import 'dart:ui';

import 'package:get/get.dart';
import 'package:jobtask/languages/en.dart';
import 'package:jobtask/languages/ko.dart';

class TranslationService extends Translations {
  /// Supported languages
  static final locales = [Locale('en', 'US'), Locale('ko', 'KR')];

  /// Supported language codes for display (optional)
  static final languageCodes = ['EN', 'KO'];

  /// Default locale
  // static final fallbackLocale = Locale('en', 'US');
  static final fallbackLocale = Locale('ko', 'KR');

  /// Map of translations
  @override
  Map<String, Map<String, String>> get keys => {'en_US': en, 'ko_KR': ko};

  /// Change locale dynamically
  static void changeLocale(String languageCode, String countryCode) {
    Get.updateLocale(Locale(languageCode, countryCode));
  }
}
