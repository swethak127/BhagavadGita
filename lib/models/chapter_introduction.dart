class ChapterIntroduction {
  final String speaker;
  final String sanskrit;
  final String transliteration;
  final String translation;

  ChapterIntroduction({
    required this.speaker,
    required this.sanskrit,
    required this.transliteration,
    required this.translation,
  });

  factory ChapterIntroduction.fromJson(Map<String, dynamic> json) {
    return ChapterIntroduction(
      speaker: json['speaker'] ?? '',
      sanskrit: json['sanskrit'] ?? '',
      transliteration: json['transliteration'] ?? '',
      translation: json['translation'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'speaker': speaker,
      'sanskrit': sanskrit,
      'transliteration': transliteration,
      'translation': translation,
    };
  }
}
