import 'package:flutter_test/flutter_test.dart';
import 'package:gita_app/repositories/gita_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final (chapter, count) in [(12, 20), (13, 34), (14, 27)]) {
    test(
      'Chapter $chapter localizes all $count verses and their reading sections',
      () async {
        final verses = await GitaRepository().getVersesByChapter(chapter);
        expect(
          verses.map((verse) => verse.verse),
          List.generate(count, (i) => i + 1),
        );

        for (final verse in verses) {
          final source = verse.toJson();
          for (final language in ['te', 'hi', 'sa']) {
            final localized = verse.localized(language).toJson();
            final script = RegExp(
              language == 'te' ? r'[\u0C00-\u0C7F]' : r'[\u0900-\u097F]',
            );
            final reference = '$chapter:${verse.verse} ($language)';

            for (final field in [
              'chapter',
              'verse',
              'sanskrit',
              'transliteration',
            ]) {
              expect(
                localized[field],
                source[field],
                reason: '$reference $field',
              );
            }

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
            ]) {
              if (source[field] case null || '') {
                expect(
                  localized[field],
                  source[field],
                  reason: '$reference $field',
                );
                continue;
              }
              expect(
                localized[field],
                matches(script),
                reason: '$reference $field',
              );
              expect(
                localized[field],
                isNot(source[field]),
                reason: '$reference $field',
              );
            }

            final originalKeywords = source['keywords'] as List<String>;
            final keywords = localized['keywords'] as List<String>;
            expect(
              keywords,
              hasLength(originalKeywords.length),
              reason: reference,
            );
            for (var i = 0; i < keywords.length; i++) {
              expect(keywords[i], matches(script), reason: reference);
              expect(
                keywords[i],
                isNot(originalKeywords[i]),
                reason: reference,
              );
            }

            final originalGlosses =
                source['wordMeaning'] as Map<String, dynamic>;
            final glosses = localized['wordMeaning'] as Map<String, dynamic>;
            expect(glosses.keys, unorderedEquals(originalGlosses.keys));
            for (final entry in originalGlosses.entries) {
              expect(
                glosses[entry.key],
                matches(script),
                reason: '$reference ${entry.key}',
              );
              expect(
                glosses[entry.key],
                isNot(entry.value),
                reason: '$reference ${entry.key}',
              );
            }
          }
        }
      },
    );
  }

  test('Chapter 13 localizes its separate introduction', () async {
    final introduction = (await GitaRepository().getChapterIntroduction(13))!;
    expect(introduction.speakerFor('en'), introduction.speaker);
    expect(introduction.translationFor('en'), introduction.translation);

    for (final (language, speaker) in [
      ('te', 'అర్జునుడు'),
      ('hi', 'अर्जुन'),
      ('sa', 'अर्जुनः'),
    ]) {
      expect(introduction.speakerFor(language), speaker);
      final script = RegExp(language == 'te' ? r'[ఀ-౿]' : r'[ऀ-ॿ]');
      final translation = introduction.translationFor(language);
      expect(translation, matches(script));
      expect(translation, isNot(introduction.translation));
    }
  });
}
