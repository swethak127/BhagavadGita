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
    final content = verse.localized(strings.language);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          VerseHeader(chapter: content.chapter, verse: content.verse),

          const SizedBox(height: 24),

          VerseSectionCard(
            title: '🕉 ${strings.sanskrit}',
            content: content.sanskrit,
            centerText: true,
          ),

          VerseSectionCard(
            title: '🔤 ${strings.transliteration}',
            content: content.transliteration,
          ),

          VerseSectionCard(
            title: '📘 ${strings.translation}',
            content: content.translation,
          ),

          VerseSectionCard(
            title: '💡 ${strings.commentary}',
            content: content.commentary.isEmpty
                ? strings.commentaryPending
                : content.commentary,
          ),

          if (content.wordMeaning != null && content.wordMeaning!.isNotEmpty)
            WordMeaningCard(wordMeaning: content.wordMeaning!),

          VerseExpandableCard(
            title: '📝 ${strings.simpleMeaning}',
            content: content.simpleMeaning,
            icon: Icons.lightbulb_outline,
          ),

          VerseExpandableCard(
            title: '🌱 ${strings.lifeLesson}',
            content: content.lifeLesson,
            icon: Icons.spa_outlined,
          ),

          VerseExpandableCard(
            title: '🌍 ${strings.modernExample}',
            content: content.modernExample,
            icon: Icons.public,
          ),

          VerseExpandableCard(
            title: '💭 ${strings.reflection}',
            content: content.reflection,
            icon: Icons.psychology_outlined,
          ),

          VerseExpandableCard(
            title: '🧘 ${strings.meditation}',
            content: content.meditation,
            icon: Icons.self_improvement,
          ),

          if (content.keywords.isNotEmpty)
            VerseExpandableCard(
              title: '🔑 ${strings.keywords}',
              content: content.keywords.join(' • '),
              icon: Icons.key,
            ),

          if (content.explanation != null &&
              content.explanation!.trim().isNotEmpty)
            VerseExpandableCard(
              title: '📖 ${strings.explanation}',
              content: content.explanation!,
              icon: Icons.menu_book_outlined,
            ),

          if (content.story.trim().isNotEmpty) ...[
            const SizedBox(height: 4),
            VerseStoryCard(
              title: content.storyTitle,
              story: content.story,
              lesson: content.storyLesson,
            ),
          ],
        ],
      ),
    );
  }
}
