import 'dart:convert';

import 'package:flutter/services.dart';

class JsonLoader {
  Future<List<dynamic>> loadChapters() async {
    final jsonString = await rootBundle.loadString('assets/chapters.json');

    final decoded = jsonDecode(jsonString);

    if (decoded is! List) {
      throw const FormatException('chapters.json must contain a JSON list.');
    }

    return decoded;
  }

  Future<List<dynamic>> loadVersesByChapter(int chapterNumber) async {
    if (chapterNumber < 1 || chapterNumber > 18) {
      throw ArgumentError.value(
        chapterNumber,
        'chapterNumber',
        'Chapter number must be between 1 and 18.',
      );
    }

    final path = 'assets/verses/chapter_$chapterNumber.json';
    final jsonString = await rootBundle.loadString(path);
    final decoded = jsonDecode(jsonString);

    if (decoded is! List) {
      throw FormatException('$path must contain a JSON list.');
    }

    return decoded;
  }
}
