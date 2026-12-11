import 'package:flutter_test/flutter_test.dart';
import 'package:gita_app/models/verse.dart';
import 'package:gita_app/services/narration_preparation_service.dart';

void main() {
  const service = NarrationPreparationService();
  final verse = Verse.fromJson({
    'chapter': 1,
    'verse': 1,
    'sanskrit': 'धर्मक्षेत्रे कुरुक्षेत्रे ।\nसमवेता युयुत्सवः ॥',
    'transliteration': 'dharmakshetre',
    'translation': 'Translation.',
    'simpleMeaning': 'Simple.',
    'commentary': 'Legacy commentary.',
    'explanation': 'First.\n\nSecond.',
    'wordMeaning': {'धर्मक्षेत्रे': 'Sacred field', 'empty': ' '},
    'lifeLesson': 'Lesson.',
    'modernExample': 'Example.',
    'reflection': 'Reflection.',
    'meditation': 'Meditation.',
    'storyTitle': 'Title',
    'story': 'Story.',
    'storyLesson': 'Story lesson.',
    'translations': {
      'te': {
        'translation': 'అనువాదం',
        'simpleMeaning': 'అర్థం',
        'explanation': 'వివరణ',
        'wordMeaning': {'धर्मक्षेत्रे': 'పవిత్ర స్థలం'},
      },
      'hi': {'explanation': 'व्याख्या'},
      'sa': {'explanation': 'व्याख्यानम्'},
    },
  });

  List<NarrationSegment> plan(ListeningMode mode, [String lang = 'en']) =>
      service.prepare(verse, languageCode: lang, mode: mode);

  test('Sanskrit recitation is intact and language independent', () {
    final item = plan(ListeningMode.sanskritOnly, 'te').single;
    expect(item.text, verse.sanskrit);
    expect(item.languageCode, 'sa');
    expect(item.preferRecitation, isTrue);
  });
  test('simple mode uses localized content', () {
    expect(plan(ListeningMode.simpleMeaning, 'te').map((s) => s.text), [
      'అనువాదం',
      'అర్థం',
    ]);
  });
  test('detailed mode preserves paragraphs and all four languages', () {
    expect(plan(ListeningMode.detailedMeaning).map((s) => s.text), [
      'First.',
      'Second.',
    ]);
    for (final lang in ['te', 'hi', 'sa']) {
      expect(
        plan(ListeningMode.detailedMeaning, lang).single.languageCode,
        lang,
      );
    }
  });
  test('word meanings have separate language tags and skip empty values', () {
    final items = plan(ListeningMode.wordMeaning, 'te');
    expect(items.map((s) => s.languageCode), ['sa', 'te']);
    expect(items.map((s) => s.text), ['धर्मक्षेत्रे', 'పవిత్ర స్థలం']);
    expect(plan(ListeningMode.wordMeaning).length, 2);
  });
  test('practical wisdom skips missing localized fields', () {
    expect(plan(ListeningMode.practicalWisdom, 'te'), isEmpty);
    expect(plan(ListeningMode.practicalWisdom).map((s) => s.text), [
      'Lesson.',
      'Example.',
      'Title',
      'Story.',
      'Story lesson.',
    ]);
  });
  test('complete mode orders sections and excludes retired content', () {
    final items = plan(ListeningMode.complete);
    expect(items.map((s) => s.section), [
      NarrationSection.shloka,
      NarrationSection.translation,
      NarrationSection.simpleMeaning,
      NarrationSection.wordMeaning,
      NarrationSection.wordMeaning,
      NarrationSection.detailedMeaning,
      NarrationSection.detailedMeaning,
      NarrationSection.lifeLesson,
      NarrationSection.modernExample,
      NarrationSection.storyTitle,
      NarrationSection.story,
      NarrationSection.storyLesson,
    ]);
    expect(items.map((s) => s.text), isNot(contains('Legacy commentary.')));
    expect(items.map((s) => s.text), isNot(contains('Reflection.')));
    expect(items.map((s) => s.text), isNot(contains('Meditation.')));
  });
  test('missing translation does not fall back to English', () {
    expect(plan(ListeningMode.simpleMeaning, 'hi'), isEmpty);
  });
  test('unsupported language is rejected', () {
    expect(() => plan(ListeningMode.complete, 'xx'), throwsArgumentError);
  });
  test('preparation does not mutate source and result is immutable', () {
    final before = verse.toJson().toString();
    final items = plan(ListeningMode.complete, 'te');
    expect(verse.toJson().toString(), before);
    expect(() => items.clear(), throwsUnsupportedError);
  });
}
