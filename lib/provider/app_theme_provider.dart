import 'package:flutter/material.dart';

class AppThemeProvider extends ChangeNotifier {
  ThemeMode AppTheme = ThemeMode.dark;
  void changeTheme(ThemeMode newTheme) {
    if (AppTheme == newTheme) {
      return;
    }
    AppTheme = newTheme;
    notifyListeners();
  }

  bool isDarkMode() {
    return AppTheme == ThemeMode.dark;
  }
}
