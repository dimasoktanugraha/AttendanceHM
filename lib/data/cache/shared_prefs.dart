import 'package:shared_preferences/shared_preferences.dart';

import 'cache_helper_key.dart';

class SharedPrefs {
  static late SharedPreferences _sharedPrefs;

  static final SharedPrefs _instance = SharedPrefs._internal();

  factory SharedPrefs() => _instance;

  SharedPrefs._internal();

  Future<void> init() async {
    _sharedPrefs = await SharedPreferences.getInstance();
  }

  bool get theme => _sharedPrefs.getBool(CacheHelperKey.theme.name) ?? false;

  String get locale => _sharedPrefs.getString(CacheHelperKey.locale.name) ?? 'en';

  void setTheme(bool isDark) {
    _sharedPrefs.setBool(CacheHelperKey.theme.name, isDark);
  }

  void setLocale(String locale) async {
    _sharedPrefs.setString(CacheHelperKey.locale.name, locale);
  }
}
