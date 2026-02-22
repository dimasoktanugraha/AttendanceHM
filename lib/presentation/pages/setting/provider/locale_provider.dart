import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter/material.dart';
import '../../../../data/cache/shared_prefs.dart';

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(Locale(SharedPrefs().locale));

  void setLocale(String locale) {
    if (state.languageCode != locale) {
      SharedPrefs().setLocale(locale);
      state = Locale(locale);
    }
  }
}
