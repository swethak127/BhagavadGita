import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gita_app/features/chapters/chapters_screen.dart';
import 'package:gita_app/features/verses/verse_list_screen.dart';
import 'package:gita_app/models/chapter.dart';
import 'package:gita_app/repositories/gita_repository.dart';
import 'package:gita_app/theme/language_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('all 18 chapters have names for the supported languages', () async {
    final chapters = await GitaRepository().getChapters();
    expect(
      chapters.map((chapter) => chapter.number),
      List.generate(18, (i) => i + 1),
    );

    for (final chapter in chapters) {
      expect(chapter.nameFor('en'), chapter.name);
      expect(chapter.nameFor('sa'), chapter.sanskritName);
      expect(chapter.nameFor('te'), matches(RegExp(r'[\u0C00-\u0C7F]')));
      expect(chapter.nameFor('hi'), matches(RegExp(r'[\u0900-\u097F]')));
      expect(chapter.nameFor('hi'), isNot(chapter.sanskritName));
    }

    expect(chapters.first.nameFor('te'), 'అర్జున విషాద యోగం');
    expect(chapters.last.nameFor('hi'), 'मोक्ष संन्यास योग');
  });

  test('a chapter without localized names falls back to its base name', () {
    final chapter = Chapter.fromJson({
      'number': 3,
      'name': 'Karma Yoga',
      'sanskrit_name': 'कर्मयोग',
      'verses_count': 43,
    });

    expect(chapter.nameFor('te'), 'Karma Yoga');
    expect(chapter.nameFor('hi'), 'Karma Yoga');
    expect(chapter.nameFor('sa'), 'कर्मयोग');
  });

  testWidgets(
    'chapter cards and verse lists display the selected Telugu name',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        LanguageProvider.languageKey: 'Telugu',
      });

      final language = LanguageProvider();
      addTearDown(language.dispose);
      await tester.runAsync(() async {
        await language.setLanguage('Telugu');
        await tester.pumpWidget(
          ChangeNotifierProvider.value(
            value: language,
            child: MaterialApp(home: ChaptersScreen()),
          ),
        );
        final chapters = tester.widget<FutureBuilder<List<Chapter>>>(
          find.byType(FutureBuilder<List<Chapter>>),
        );
        await chapters.future;
      });
      await tester.pumpAndSettle();

      final chapterTitle = find.text('అర్జున విషాద యోగం');
      expect(chapterTitle, findsOneWidget);

      await tester.runAsync(() async {
        await tester.tap(chapterTitle);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));
        final verses = tester.widget<FutureBuilder<List<dynamic>>>(
          find.descendant(
            of: find.byType(VerseListScreen),
            matching: find.byWidgetPredicate(
              (widget) => widget is FutureBuilder<List<dynamic>>,
            ),
          ),
        );
        await verses.future;
      });
      await tester.pumpAndSettle();

      expect(chapterTitle, findsOneWidget);
      expect(
        find.descendant(of: find.byType(AppBar), matching: chapterTitle),
        findsOneWidget,
      );
    },
  );
}
