class Verse {
  final int chapter;
  final int verse;
  final String sanskrit;
  final String transliteration;
  final String translation;
  final String commentary;
  final String? explanation;
  final Map<String, dynamic>? wordMeaning;
  final String simpleMeaning;
  final String lifeLesson;
  final String modernExample;
  final String reflection;
  final String meditation;
  final List<String> keywords;
  final String storyTitle;
  final String story;
  final String storyLesson;
  final Map<String, dynamic> _translations;
  final Verse? _baseVerse;

  static const _translatableFields = {
    'translation',
    'commentary',
    'explanation',
    'wordMeaning',
    'simpleMeaning',
    'lifeLesson',
    'modernExample',
    'reflection',
    'meditation',
    'keywords',
    'storyTitle',
    'story',
    'storyLesson',
  };

  Verse({
    required this.chapter,
    required this.verse,
    required this.sanskrit,
    required this.transliteration,
    required this.translation,
    required this.commentary,
    required this.simpleMeaning,
    required this.lifeLesson,
    required this.wordMeaning,
    required this.modernExample,
    required this.meditation,
    required this.reflection,
    required this.keywords,
    required this.storyTitle,
    required this.story,
    required this.storyLesson,
    this.explanation,
    this._translations = const {},
    this._baseVerse,
  });

  factory Verse.fromJson(Map<String, dynamic> json) => Verse._decode(json);

  static Verse _decode(Map<String, dynamic> json, {Verse? baseVerse}) {
    return Verse(
      chapter: json['chapter'],
      verse: json['verse'],
      sanskrit: json['sanskrit'],
      transliteration: json['transliteration'],
      translation: json['translation'],
      wordMeaning: json['wordMeaning'] != null
          ? Map<String, dynamic>.from(json['wordMeaning'])
          : null,
      simpleMeaning: json['simpleMeaning'],
      reflection: json['reflection'],
      commentary: json['commentary'] ?? '',
      modernExample: json['modernExample'],
      meditation: json['meditation'] ?? '',
      keywords: List<String>.from(json['keywords'] ?? []),
      explanation: json['explanation'],
      lifeLesson: json['lifeLesson'],
      storyTitle: json['storyTitle'] ?? '',
      story: json['story'] ?? '',
      storyLesson: json['storyLesson'] ?? '',
      baseVerse: baseVerse,
      translations: json['translations'] is Map<String, dynamic>
          ? json['translations'] as Map<String, dynamic>
          : const {},
    );
  }

  /// Selects the available translated fields, falling back to the base verse.
  Verse localized(String languageCode) {
    final baseVerse = _baseVerse ?? this;
    final translations = _translations[languageCode];
    if (translations is! Map<String, dynamic>) return baseVerse;

    final data = baseVerse.toJson();
    for (final field in _translatableFields) {
      final value = translations[field];
      if (value is String &&
          value.trim().isNotEmpty &&
          field != 'wordMeaning' &&
          field != 'keywords') {
        data[field] = value;
      } else if (field == 'keywords' &&
          value is List &&
          value.isNotEmpty &&
          value.every((word) => word is String)) {
        data[field] = value;
      } else if (field == 'wordMeaning' &&
          value is Map<String, dynamic> &&
          value.values.every((meaning) => meaning is String)) {
        data[field] = {...?baseVerse.wordMeaning, ...value};
      }
    }

    return Verse._decode(data, baseVerse: baseVerse);
  }

  Map<String, dynamic> toJson() {
    return {
      "chapter": chapter,
      "verse": verse,
      "sanskrit": sanskrit,
      "transliteration": transliteration,
      "translation": translation,
      "commentary": commentary,
      "explanation": explanation,
      "wordMeaning": wordMeaning,
      "simpleMeaning": simpleMeaning,
      "lifeLesson": lifeLesson,
      "modernExample": modernExample,
      "reflection": reflection,
      "meditation": meditation,
      "keywords": keywords,
      'storyTitle': storyTitle,
      'story': story,
      'storyLesson': storyLesson,
      if (_translations.isNotEmpty) 'translations': _translations,
    };
  }
}
