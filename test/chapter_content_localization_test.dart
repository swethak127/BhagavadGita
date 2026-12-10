import 'package:flutter_test/flutter_test.dart';
import 'package:gita_app/repositories/gita_repository.dart';
import 'package:gita_app/services/daily_verse_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const languages = ['te', 'hi', 'sa'];

  for (final (chapter, count) in [(1, 47), (3, 43), (4, 42), (5, 29)]) {
    test('localizes every reading field in Chapter $chapter', () async {
      final verses = await GitaRepository().getVersesByChapter(chapter);
      expect(
        verses.map((verse) => verse.verse),
        List.generate(count, (i) => i + 1),
      );

      for (final verse in verses) {
        for (final language in languages) {
          final localized = verse.localized(language);
          final reference = '$chapter:${verse.verse} ($language)';
          final script = RegExp(
            language == 'te' ? r'[\u0C00-\u0C7F]' : r'[\u0900-\u097F]',
          );
          expect(localized.sanskrit, verse.sanskrit, reason: reference);
          expect(
            localized.transliteration,
            verse.transliteration,
            reason: reference,
          );

          final original = verse.toJson();
          final content = localized.toJson();
          for (final field in [
            'translation',
            'commentary',
            'simpleMeaning',
            'lifeLesson',
            'modernExample',
            'reflection',
            'meditation',
            'storyTitle',
            'story',
            'storyLesson',
            'explanation',
          ]) {
            final baseText = original[field];
            if (baseText is! String || baseText.trim().isEmpty) {
              expect(content[field], baseText, reason: '$reference $field');
              continue;
            }
            expect(
              content[field],
              matches(script),
              reason: '$reference $field',
            );
            expect(
              content[field],
              isNot(original[field]),
              reason: '$reference $field',
            );
          }

          expect(localized.keywords, hasLength(verse.keywords.length));
          for (var i = 0; i < verse.keywords.length; i++) {
            expect(localized.keywords[i], matches(script), reason: reference);
            expect(
              localized.keywords[i],
              isNot(verse.keywords[i]),
              reason: reference,
            );
          }

          expect(
            localized.wordMeaning!.keys,
            unorderedEquals(verse.wordMeaning!.keys),
          );
          for (final entry in verse.wordMeaning!.entries) {
            final meaning = localized.wordMeaning![entry.key];
            expect(meaning, matches(script), reason: '$reference ${entry.key}');
            expect(
              meaning,
              isNot(entry.value),
              reason: '$reference ${entry.key}',
            );
          }
        }
      }
    });
  }

  test(
    'the daily verse has content in all three additional languages',
    () async {
      final verse = await DailyVerseService().getDailyVerse();
      expect(verse.chapter, 1);
      for (final language in languages) {
        expect(verse.localized(language).translation, isNot(verse.translation));
      }
    },
  );
}
