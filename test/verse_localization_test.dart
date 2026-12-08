import 'package:flutter_test/flutter_test.dart';
import 'package:gita_app/repositories/gita_repository.dart';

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
    expect(verses.first.localized('te'), same(verses.first));
  });
}
