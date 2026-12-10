class Chapter {
  final int number;
  final String name;
  final String sanskritName;
  final int versesCount;
  final Map<String, dynamic> _localizedNames;

  Chapter({
    required this.number,
    required this.name,
    required this.sanskritName,
    required this.versesCount,
    this._localizedNames = const {},
  });

  factory Chapter.fromJson(Map<String, dynamic> json) {
    return Chapter(
      number: json['number'],
      name: json['name'],
      sanskritName: json['sanskrit_name'],
      versesCount: json['verses_count'],
      localizedNames: switch (json['localized_names']) {
        final Map<String, dynamic> values => values,
        _ => const {},
      },
    );
  }

  String nameFor(String languageCode) {
    if (languageCode == 'sa') return sanskritName;
    final localized = _localizedNames[languageCode];
    return localized is String && localized.trim().isNotEmpty
        ? localized
        : name;
  }
}
