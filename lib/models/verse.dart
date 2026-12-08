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
  });

  factory Verse.fromJson(Map<String, dynamic> json) {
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
    );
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
    };
  }
}
