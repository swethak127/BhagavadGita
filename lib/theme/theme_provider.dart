import 'package:flutter/material.dart';

import 'theme_service.dart';

class ThemeProvider extends ChangeNotifier {
  final ThemeService _service = ThemeService();

  bool _darkMode = false;

  bool get darkMode => _darkMode;

  ThemeProvider() {
    loadTheme();
  }

  Future<void> loadTheme() async {
    _darkMode = await _service.isDarkMode();
    notifyListeners();
  }

  Future<void> toggleTheme(bool value) async {
    _darkMode = value;

    await _service.saveTheme(value);

    notifyListeners();
  }
}
