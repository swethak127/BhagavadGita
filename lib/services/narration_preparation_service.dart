import '../models/verse.dart';

enum ListeningMode {
  sanskritOnly,
  simpleMeaning,
  wordMeaning,
  detailedMeaning,
  practicalWisdom,
  complete,
}

enum NarrationSection {
  shloka,
  translation,
  simpleMeaning,
  wordMeaning,
  detailedMeaning,
  lifeLesson,
  modernExample,
  storyTitle,
  story,
  storyLesson,
}

/// A language-tagged unit of narration, not an audio recording.
class NarrationSegment {
  final NarrationSection section;
  final String text;
  final String languageCode;

  /// Sanskrit recitation should use a licensed recording when available.
  final bool preferRecitation;

  const NarrationSegment({
    required this.section,
    required this.text,
    required this.languageCode,
    this.preferRecitation = false,
  });
}

/// Pure content preparation. No network, platform calls or playback state.
class NarrationPreparationService {
  const NarrationPreparationService();

  static const supportedLanguages = {'en', 'te', 'hi', 'sa'};

  /// Missing localized fields are skipped, rather than spoken in the wrong
  /// language. The original Sanskrit is always taken from the base verse.
  List<NarrationSegment> prepare(
    Verse verse, {
    required String languageCode,
    required ListeningMode mode,
  }) {
    if (!supportedLanguages.contains(languageCode)) {
      throw ArgumentError.value(languageCode, 'languageCode');
    }
    final base = verse.localized('en').toJson();
    final translations = base['translations'];
    final localized = translations is Map ? translations[languageCode] : null;
    final Map<dynamic, dynamic> content = languageCode == 'en'
        ? base
        : localized is Map
        ? localized
        : const {};
    final result = <NarrationSegment>[];

    void add(
      NarrationSection section,
      Object? value,
      String language, {
      bool recitation = false,
    }) {
      if (value is! String || value.trim().isEmpty) return;
      // Preserve punctuation and split prose at paragraph boundaries only.
      // A shloka stays intact for recording lookup and recitation.
      final parts = recitation
          ? [value.trim()]
          : value.trim().split(RegExp(r'\r?\n\s*\r?\n'));
      for (final part in parts) {
        final normalized = recitation
            ? part
            : part.replaceAll(RegExp(r'\s+'), ' ').trim();
        if (normalized.isEmpty) continue;
        result.add(
          NarrationSegment(
            section: section,
            text: normalized,
            languageCode: language,
            preferRecitation: recitation,
          ),
        );
      }
    }

    void field(NarrationSection section, String key) =>
        add(section, content[key], languageCode);

    if (mode == ListeningMode.sanskritOnly || mode == ListeningMode.complete) {
      add(NarrationSection.shloka, base['sanskrit'], 'sa', recitation: true);
    }
    if (mode == ListeningMode.simpleMeaning || mode == ListeningMode.complete) {
      field(NarrationSection.translation, 'translation');
      field(NarrationSection.simpleMeaning, 'simpleMeaning');
    }
    if (mode == ListeningMode.wordMeaning || mode == ListeningMode.complete) {
      final words = content['wordMeaning'];
      if (words is Map) {
        for (final entry in words.entries) {
          final key = entry.key;
          final meaning = entry.value;
          if (key is! String ||
              key.trim().isEmpty ||
              meaning is! String ||
              meaning.trim().isEmpty) {
            continue;
          }
          add(NarrationSection.wordMeaning, key, 'sa');
          add(NarrationSection.wordMeaning, meaning, languageCode);
        }
      }
    }
    if (mode == ListeningMode.detailedMeaning ||
        mode == ListeningMode.complete) {
      field(NarrationSection.detailedMeaning, 'explanation');
    }
    if (mode == ListeningMode.practicalWisdom ||
        mode == ListeningMode.complete) {
      field(NarrationSection.lifeLesson, 'lifeLesson');
      field(NarrationSection.modernExample, 'modernExample');
      final story = content['story'];
      if (story is String && story.trim().isNotEmpty) {
        field(NarrationSection.storyTitle, 'storyTitle');
        field(NarrationSection.story, 'story');
        field(NarrationSection.storyLesson, 'storyLesson');
      }
    }
    return List.unmodifiable(result);
  }
}
