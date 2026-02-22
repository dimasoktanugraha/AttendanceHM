import 'package:flutter_riverpod/legacy.dart';
import '../../../../data/cache/shared_prefs.dart';

final themeProvider = StateNotifierProvider<ThemeNotifier, bool>((ref) {
  return ThemeNotifier();
});

class ThemeNotifier extends StateNotifier<bool> {
  ThemeNotifier() : super(SharedPrefs().theme);

  void toggleTheme() {
    final sharedPrefs = SharedPrefs();
    final newStatus = !state;

    sharedPrefs.setTheme(newStatus);
    state = newStatus;
  }
}
