import 'package:flutter/foundation.dart';

import '../models/chapter.dart';
import '../models/chapter_introduction.dart';
import '../models/verse.dart';
import '../services/json_loader.dart';
import '../utils/verse_validator.dart';

class GitaRepository {
  static const Map<int, int> expectedVerseCounts = {
    1: 47,
    2: 72,
    3: 43,
    4: 42,
    5: 29,
    6: 47,
    7: 30,
    8: 28,
    9: 34,
    10: 42,
    11: 55,
    12: 20,
    13: 34,
    14: 27,
    15: 20,
    16: 24,
    17: 28,
    18: 78,
  };
  final JsonLoader loader;

  GitaRepository({JsonLoader? loader}) : loader = loader ?? JsonLoader();

  Future<List<Chapter>> getChapters() async {
    final data = await loader.loadChapters();

    return data
        .map((item) => Chapter.fromJson(Map<String, dynamic>.from(item as Map)))
        .toList();
  }

  Future<List<Verse>> getVersesByChapter(int chapterNumber) async {
    final data = await loader.loadVersesByChapter(chapterNumber);

    final verses = data
        .where((item) {
          final map = Map<String, dynamic>.from(item as Map);

          // Chapter introduction is not a numbered verse.
          return map['type'] != 'introduction';
        })
        .map((item) => Verse.fromJson(Map<String, dynamic>.from(item as Map)))
        .where((verse) => verse.chapter == chapterNumber)
        .toList();

    verses.sort((first, second) => first.verse.compareTo(second.verse));

    final expectedCount = expectedVerseCounts[chapterNumber];

    if (expectedCount != null && verses.length == expectedCount) {
      final errors = VerseValidator.validateChapter(
        chapterNumber: chapterNumber,
        expectedVerseCount: expectedCount,
        verses: verses,
      );

      if (errors.isNotEmpty) {
        debugPrint(
          'Chapter $chapterNumber validation errors:\n'
          '${errors.join('\n')}',
        );
      }
    }

    return verses;
  }

  Future<ChapterIntroduction?> getChapterIntroduction(int chapterNumber) async {
    final data = await loader.loadVersesByChapter(chapterNumber);

    for (final item in data) {
      final map = Map<String, dynamic>.from(item as Map);

      if (map['type'] == 'introduction') {
        return ChapterIntroduction.fromJson(map);
      }
    }

    return null;
  }

  Future<List<Verse>> getAllVerses() async {
    final allVerses = <Verse>[];

    for (var chapter = 1; chapter <= 18; chapter++) {
      try {
        allVerses.addAll(await getVersesByChapter(chapter));
      } on FlutterError catch (error) {
        debugPrint('Could not load Chapter $chapter: $error');
      } on FormatException catch (error) {
        debugPrint('Invalid JSON in Chapter $chapter: $error');
      }
    }

    return allVerses;
  }
}
