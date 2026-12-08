import 'dart:math';

import '../models/verse.dart';
import '../repositories/gita_repository.dart';

class DailyVerseService {
  final GitaRepository repository;

  DailyVerseService({GitaRepository? repository})
    : repository = repository ?? GitaRepository();

  Future<Verse> getDailyVerse() async {
    final verses = await repository.getVersesByChapter(1);

    if (verses.isEmpty) {
      throw StateError('No verses are available for Chapter 1.');
    }

    final now = DateTime.now();

    final dayKey = DateTime(
      now.year,
      now.month,
      now.day,
    ).millisecondsSinceEpoch;

    final index = Random(dayKey).nextInt(verses.length);

    return verses[index];
  }
}
