import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gita_app/features/settings/about_screen.dart';
import 'package:gita_app/main.dart';
import 'package:gita_app/models/verse.dart';
import 'package:gita_app/theme/language_provider.dart';
import 'package:gita_app/theme/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Home displays the daily verse from bundled assets', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.binding.setSurfaceSize(const Size(800, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final verse = await tester.runAsync(() async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => ThemeProvider()),
            ChangeNotifierProvider(create: (_) => LanguageProvider()),
          ],
          child: const GitaApp(),
        ),
      );

      final dailyVerse = tester.widget<FutureBuilder<Verse>>(
        find.byType(FutureBuilder<Verse>),
      );
      return await dailyVerse.future!;
    });

    expect(verse, isNotNull);
    await tester.pumpAndSettle();

    expect(find.text('Verse of the Day'), findsOneWidget);
    expect(find.text(verse!.sanskrit), findsOneWidget);
    expect(find.text(verse.translation), findsOneWidget);
  });
  testWidgets('Switching languages updates the app and Flutter controls', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final languageProvider = LanguageProvider();
    addTearDown(languageProvider.dispose);

    final navigatorKey = GlobalKey<NavigatorState>();
    await tester.runAsync(() async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => ThemeProvider()),
            ChangeNotifierProvider.value(value: languageProvider),
          ],
          child: GitaApp(navigatorKey: navigatorKey),
        ),
      );

      final dailyVerse = tester.widget<FutureBuilder<Verse>>(
        find.byType(FutureBuilder<Verse>),
      );
      await dailyVerse.future;
    });

    navigatorKey.currentState!.push<void>(
      MaterialPageRoute<void>(builder: (_) => const AboutScreen()),
    );
    await tester.pumpAndSettle();

    const expectations = [
      ('English', 'About', 'en'),
      ('Telugu', 'యాప్ గురించి', 'te'),
      ('Hindi', 'ऐप के बारे में', 'hi'),
      ('Sanskrit', 'अनुप्रयोगविषये', 'hi'),
    ];

    for (final (language, title, flutterLanguage) in expectations) {
      await languageProvider.setLanguage(language);
      await tester.pumpAndSettle();

      expect(find.text(title), findsOneWidget);
      final screen = tester.element(find.byType(AboutScreen));
      expect(Localizations.localeOf(screen).languageCode, flutterLanguage);
    }
  });
}
