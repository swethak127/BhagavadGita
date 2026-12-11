import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../listen/listen_screen.dart';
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
    final explanation = content.explanation?.trim() ?? '';
    final hasWisdom =
        content.lifeLesson.trim().isNotEmpty ||
        content.modernExample.trim().isNotEmpty ||
        content.story.trim().isNotEmpty;
    final colors = Theme.of(context).colorScheme;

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
          FilledButton.icon(
            onPressed: () => Navigator.push<void>(
              context,
              MaterialPageRoute(builder: (_) => ListenScreen(verse: verse)),
            ),
            icon: const Icon(Icons.headphones),
            label: Text(strings.listenToShloka),
          ),
          const SizedBox(height: 16),
          VerseSectionCard(
            title: '📘 ${strings.translation}',
            content: content.translation,
          ),
          VerseSectionCard(
            title: strings.simpleMeaning,
            content: content.simpleMeaning,
          ),
          if (content.wordMeaning != null && content.wordMeaning!.isNotEmpty)
            WordMeaningCard(wordMeaning: content.wordMeaning!),
          VerseExpandableCard(
            title: explanation.isNotEmpty
                ? strings.detailedMeaning
                : strings.detailedMeaningPending,
            content: explanation.isNotEmpty
                ? explanation
                : content.commentary.trim().isNotEmpty
                ? content.commentary
                : strings.commentaryPending,
            icon: Icons.menu_book_outlined,
          ),
          if (hasWisdom)
            Card(
              color: colors.surface.withValues(alpha: 0.94),
              margin: const EdgeInsets.only(bottom: 16),
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(color: colors.primary.withValues(alpha: 0.42)),
              ),
              child: ExpansionTile(
                initiallyExpanded: false,
                leading: Icon(Icons.lightbulb_outline, color: colors.primary),
                title: Text(strings.practicalWisdom),
                childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                children: [
                  if (content.lifeLesson.trim().isNotEmpty)
                    VerseSectionCard(
                      title: strings.lifeLesson,
                      content: content.lifeLesson,
                    ),
                  if (content.modernExample.trim().isNotEmpty)
                    VerseSectionCard(
                      title: strings.modernExample,
                      content: content.modernExample,
                    ),
                  if (content.story.trim().isNotEmpty)
                    VerseStoryCard(
                      title: content.storyTitle,
                      story: content.story,
                      lesson: content.storyLesson,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
