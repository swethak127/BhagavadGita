import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  static const String languageKey = 'language';

  String _language = 'English';

  String get language => _language;

  String get languageCode => codeFor(language);

  static String codeFor(String? language) {
    switch (language) {
      case 'Telugu':
        return 'te';
      case 'Hindi':
        return 'hi';
      case 'Sanskrit':
        return 'sa';
      default:
        return 'en';
    }
  }

  LanguageProvider() {
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();

    final savedLanguage = prefs.getString(languageKey);

    debugPrint('LANGUAGE LOAD: savedLanguage = $savedLanguage');

    if (savedLanguage != null && savedLanguage.isNotEmpty) {
      _language = savedLanguage;
    }

    debugPrint('LANGUAGE LOAD: current language = $_language');

    notifyListeners();
  }

  Future<void> setLanguage(String language) async {
    debugPrint('LANGUAGE SET: $language');

    _language = language;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();

    final success = await prefs.setString(languageKey, language);

    debugPrint('LANGUAGE SAVE: success = $success');

    final savedValue = prefs.getString(languageKey);

    debugPrint('LANGUAGE SAVE: stored value = $savedValue');
  }
}
