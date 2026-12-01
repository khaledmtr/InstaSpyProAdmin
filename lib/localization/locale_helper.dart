import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class LocaleHelper {
  static const String ar = 'ar';
  static const String en = 'en';

  static List<LocalizationsDelegate<dynamic>> get localizationsDelegates => [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ];

  static Locale? getLocale(BuildContext context) {
    final locale = Localizations.localeOf(context);
    if (locale.languageCode == ar) {
      return const Locale(ar);
    }
    return const Locale(en);
  }
}
