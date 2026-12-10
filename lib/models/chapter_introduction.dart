class ChapterIntroduction {
  final String speaker;
  final String sanskrit;
  final String transliteration;
  final String translation;
  final Map<String, dynamic> _translations;

  ChapterIntroduction({
    required this.speaker,
    required this.sanskrit,
    required this.transliteration,
    required this.translation,
    this._translations = const {},
  });

  factory ChapterIntroduction.fromJson(Map<String, dynamic> json) {
    return ChapterIntroduction(
      speaker: json['speaker'] ?? '',
      sanskrit: json['sanskrit'] ?? '',
      transliteration: json['transliteration'] ?? '',
      translation: json['translation'] ?? '',
      translations: switch (json['translations']) {
        final Map<String, dynamic> values => values,
        _ => const {},
      },
    );
  }

  String speakerFor(String languageCode) =>
      _localizedValue(languageCode, 'speaker', speaker);

  String translationFor(String languageCode) =>
      _localizedValue(languageCode, 'translation', translation);

  String _localizedValue(String languageCode, String field, String fallback) {
    final overlay = _translations[languageCode];
    if (overlay is Map<String, dynamic>) {
      final text = overlay[field];
      if (text is String && text.trim().isNotEmpty) return text;
    }
    return fallback;
  }

  Map<String, dynamic> toJson() {
    return {
      'speaker': speaker,
      'sanskrit': sanskrit,
      'transliteration': transliteration,
      'translation': translation,
      if (_translations.isNotEmpty) 'translations': _translations,
    };
  }
}
