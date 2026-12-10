import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gita_app/features/verses/verse_detail_screen.dart';
import 'package:gita_app/models/chapter.dart';
import 'package:gita_app/repositories/gita_repository.dart';
import 'package:gita_app/theme/language_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('a directly opened verse shows its chapter name in the top bar', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      LanguageProvider.languageKey: 'Telugu',
    });
    final language = LanguageProvider();
    addTearDown(language.dispose);

    await tester.runAsync(() async {
      await language.setLanguage('Telugu');
      final verses = await GitaRepository().getVersesByChapter(3);
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: language,
          child: MaterialApp(
            home: VerseDetailScreen(verses: [verses.first], initialIndex: 0),
          ),
        ),
      );
      final chapters = tester.widget<FutureBuilder<Map<int, Chapter>>>(
        find.byType(FutureBuilder<Map<int, Chapter>>),
      );
      await chapters.future;
    });
    await tester.pumpAndSettle();

    final title = find.text('కర్మ యోగం');
    expect(title, findsOneWidget);
    expect(
      find.descendant(of: find.byType(AppBar), matching: title),
      findsOneWidget,
    );
  });
}
