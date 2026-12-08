import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';

import '../../models/verse.dart';
import '../../widgets/verse_section_card.dart';
import '../../widgets/verse_header.dart';
import '../../widgets/verse_story_card.dart';
import '../../widgets/verse_expandable_card.dart';
import '../../widgets/word_meaning_card.dart';

class VersePage extends StatelessWidget {
  final Verse verse;

  const VersePage({super.key, required this.verse});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          VerseHeader(chapter: verse.chapter, verse: verse.verse),

          const SizedBox(height: 24),

          VerseSectionCard(
            title: '🕉 ${strings.sanskrit}',
            content: verse.sanskrit,
            centerText: true,
          ),

          VerseSectionCard(
            title: '🔤 ${strings.transliteration}',
            content: verse.transliteration,
          ),

          VerseSectionCard(
            title: '📘 ${strings.translation}',
            content: verse.translation,
          ),

          VerseSectionCard(
            title: '💡 ${strings.commentary}',
            content: verse.commentary.isEmpty
                ? strings.commentaryPending
                : verse.commentary,
          ),

          if (verse.wordMeaning != null && verse.wordMeaning!.isNotEmpty)
            WordMeaningCard(wordMeaning: verse.wordMeaning!),

          VerseExpandableCard(
            title: '📝 ${strings.simpleMeaning}',
            content: verse.simpleMeaning,
            icon: Icons.lightbulb_outline,
          ),

          VerseExpandableCard(
            title: '🌱 ${strings.lifeLesson}',
            content: verse.lifeLesson,
            icon: Icons.spa_outlined,
          ),

          VerseExpandableCard(
            title: '🌍 ${strings.modernExample}',
            content: verse.modernExample,
            icon: Icons.public,
          ),

          VerseExpandableCard(
            title: '💭 ${strings.reflection}',
            content: verse.reflection,
            icon: Icons.psychology_outlined,
          ),

          VerseExpandableCard(
            title: '🧘 ${strings.meditation}',
            content: verse.meditation,
            icon: Icons.self_improvement,
          ),

          if (verse.keywords.isNotEmpty)
            VerseExpandableCard(
              title: '🔑 ${strings.keywords}',
              content: verse.keywords.join(' • '),
              icon: Icons.key,
            ),

          if (verse.explanation != null && verse.explanation!.trim().isNotEmpty)
            VerseExpandableCard(
              title: '📖 ${strings.explanation}',
              content: verse.explanation!,
              icon: Icons.menu_book_outlined,
            ),

          if (verse.story.trim().isNotEmpty) ...[
            const SizedBox(height: 4),
            VerseStoryCard(
              title: verse.storyTitle,
              story: verse.story,
              lesson: verse.storyLesson,
            ),
          ],
        ],
      ),
    );
  }
}
