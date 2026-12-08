import 'package:flutter/material.dart';

class AppTheme {
  static const Color peacockBlue = Color(0xFF062D35);
  static const Color deepTeal = Color(0xFF174B4B);
  static const Color antiqueGold = Color(0xFFD9B45B);
  static const Color warmGold = Color(0xFFFFE6A3);
  static const Color ivory = Color(0xFFFFF8E7);
  static const Color lightBackground = Color(0xFFF8F1E3);
  static const Color lightCard = Color(0xFFFFFCF5);

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: deepTeal,
      brightness: Brightness.light,
      primary: deepTeal,
      secondary: antiqueGold,
      surface: lightCard,
    ),
    scaffoldBackgroundColor: lightBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: lightBackground,
      foregroundColor: deepTeal,
      centerTitle: true,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: lightCard,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: antiqueGold.withValues(alpha: 0.45)),
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: antiqueGold,
      brightness: Brightness.dark,
      primary: antiqueGold,
      secondary: warmGold,
      surface: peacockBlue,
    ),
    scaffoldBackgroundColor: peacockBlue,
    appBarTheme: const AppBarTheme(
      backgroundColor: peacockBlue,
      foregroundColor: antiqueGold,
      centerTitle: true,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: peacockBlue,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: antiqueGold.withValues(alpha: 0.45)),
      ),
    ),
  );
}

extension GitaThemeColors on ThemeData {
  Color get gitaHeading =>
      brightness == Brightness.dark ? AppTheme.warmGold : colorScheme.primary;

  Color get gitaBody =>
      brightness == Brightness.dark ? AppTheme.ivory : colorScheme.onSurface;
}
