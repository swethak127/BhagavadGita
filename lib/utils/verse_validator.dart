import '../models/verse.dart';

class VerseValidator {
  /// Validates only the verses that currently exist.
  static List<String> validateAvailableVerses({
    required int chapterNumber,
    required List<Verse> verses,
  }) {
    final errors = <String>[];
    final seenNumbers = <int>{};

    for (var index = 0; index < verses.length; index++) {
      final verse = verses[index];
      final expectedNumber = index + 1;

      if (verse.chapter != chapterNumber) {
        errors.add('Verse ${verse.verse} belongs to Chapter ${verse.chapter}.');
      }

      if (!seenNumbers.add(verse.verse)) {
        errors.add('Duplicate verse number ${verse.verse}.');
      }

      if (verse.verse != expectedNumber) {
        errors.add('Expected verse $expectedNumber but found ${verse.verse}.');
      }

      if (verse.sanskrit.trim().isEmpty) {
        errors.add('Verse ${verse.verse} has no Sanskrit text.');
      }

      if (verse.transliteration.trim().isEmpty) {
        errors.add('Verse ${verse.verse} has no transliteration.');
      }

      if (verse.translation.trim().isEmpty) {
        errors.add('Verse ${verse.verse} has no translation.');
      }
    }

    return errors;
  }

  /// Validates a completed chapter.
  static List<String> validateChapter({
    required int chapterNumber,
    required int expectedVerseCount,
    required List<Verse> verses,
  }) {
    final errors = validateAvailableVerses(
      chapterNumber: chapterNumber,
      verses: verses,
    );

    if (verses.length != expectedVerseCount) {
      errors.add(
        'Expected $expectedVerseCount verses but found ${verses.length}.',
      );
    }

    return errors;
  }
}
