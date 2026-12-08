class Chapter {
  final int number;
  final String name;
  final String sanskritName;
  final int versesCount;

  Chapter({
    required this.number,
    required this.name,
    required this.sanskritName,
    required this.versesCount,
  });

  factory Chapter.fromJson(Map<String, dynamic> json) {
    return Chapter(
      number: json['number'],
      name: json['name'],
      sanskritName: json['sanskrit_name'],
      versesCount: json['verses_count'],
    );
  }
}
