import 'package:flutter_test/flutter_test.dart';
import 'package:gita_app/repositories/gita_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'every Chapter 1 verse has a story and lesson in all languages',
    () async {
      final verses = await GitaRepository().getVersesByChapter(1);
      expect(verses, hasLength(47));
      expect(verses.map((verse) => verse.storyTitle).toSet(), hasLength(47));

      for (final verse in verses) {
        expect(verse.story.trim(), isNotEmpty, reason: '1:${verse.verse}');
        expect(
          verse.storyLesson.trim(),
          isNotEmpty,
          reason: '1:${verse.verse}',
        );
        for (final language in ['te', 'hi', 'sa']) {
          final localized = verse.localized(language);
          final script = RegExp(
            language == 'te' ? r'[\u0C00-\u0C7F]' : r'[\u0900-\u097F]',
          );
          final reference = '1:${verse.verse} ($language)';
          expect(localized.storyTitle, matches(script), reason: reference);
          expect(localized.story, matches(script), reason: reference);
          expect(localized.storyLesson, matches(script), reason: reference);
          expect(localized.story, isNot(verse.story), reason: reference);
        }
      }
    },
  );
}
