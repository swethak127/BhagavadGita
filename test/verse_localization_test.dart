import 'package:flutter_test/flutter_test.dart';
import 'package:gita_app/repositories/gita_repository.dart';
import 'package:gita_app/models/verse.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads localized content from the bundled verse', () async {
    final verses = await GitaRepository().getVersesByChapter(2);
    final source = verses.singleWhere((verse) => verse.verse == 47);

    for (final language in ['te', 'hi', 'sa']) {
      final localized = source.localized(language);

      expect(localized.chapter, 2);
      expect(localized.verse, 47);
      expect(localized.sanskrit, source.sanskrit);
      expect(localized.transliteration, source.transliteration);
      expect(localized.translation, isNot(source.translation));
      expect(localized.commentary, isNot(source.commentary));
      expect(localized.story, isNot(source.story));
      expect(localized.wordMeaning, isNot(source.wordMeaning));
    }

    expect(source.localized('en'), same(source));
    expect(source.localized('hi').localized('en'), same(source));
    final untranslated = Verse.fromJson(
      source.toJson()..remove('translations'),
    );
    expect(untranslated.localized('te'), same(untranslated));
  });

  test('all 72 verses in Chapter 2 have localized translations', () async {
    final verses = await GitaRepository().getVersesByChapter(2);
    expect(verses.map((verse) => verse.verse), List.generate(72, (i) => i + 1));

    for (final verse in verses) {
      final translations = <String>{verse.translation};
      for (final language in ['te', 'hi', 'sa']) {
        final localized = verse.localized(language);
        final reference = '2:${verse.verse} ($language)';

        expect(localized.translation.trim(), isNotEmpty, reason: reference);
        expect(
          translations.add(localized.translation),
          isTrue,
          reason: reference,
        );
        expect(localized.sanskrit, verse.sanskrit, reason: reference);
        expect(
          localized.transliteration,
          verse.transliteration,
          reason: reference,
        );
      }
    }
  });

  test('localizes every existing Chapter 2 reading section', () async {
    final verses = await GitaRepository().getVersesByChapter(2);
    const textFields = [
      'commentary',
      'explanation',
      'simpleMeaning',
      'lifeLesson',
      'modernExample',
      'reflection',
      'meditation',
      'storyTitle',
      'story',
      'storyLesson',
    ];

    for (final verse in verses) {
      final source = verse.toJson();
      for (final language in ['te', 'hi', 'sa']) {
        final localized = verse.localized(language);
        final content = localized.toJson();
        final script = RegExp(language == 'te' ? r'[ఀ-౿]' : r'[ऀ-ॿ]');
        final reference = '2:${verse.verse} ($language)';

        for (final field in textFields) {
          final original = source[field];
          if (original is! String || original.trim().isEmpty) {
            expect(content[field], original, reason: '$reference $field');
            continue;
          }
          expect(content[field], matches(script), reason: '$reference $field');
          expect(content[field], isNot(original), reason: '$reference $field');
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

        final originalGlosses = verse.wordMeaning!;
        expect(
          localized.wordMeaning!.keys,
          unorderedEquals(originalGlosses.keys),
        );
        for (final entry in originalGlosses.entries) {
          final value = localized.wordMeaning![entry.key];
          expect(value, matches(script), reason: '$reference ${entry.key}');
          expect(value, isNot(entry.value), reason: '$reference ${entry.key}');
        }
      }
    }
  });
}
