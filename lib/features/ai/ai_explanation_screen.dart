import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../models/verse.dart';
import '../../theme/app_theme.dart';
import '../../widgets/verse_expandable_card.dart';

/// Displays bundled verse content without a network request.
class AIExplanationScreen extends StatelessWidget {
  final Verse verse;

  const AIExplanationScreen({super.key, required this.verse});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final content = verse.localized(strings.language);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final sections = <(String, String, IconData)>[
      (
        strings.explanation,
        content.explanation ?? '',
        Icons.menu_book_outlined,
      ),
      (strings.commentary, content.commentary, Icons.auto_awesome),
      (strings.simpleMeaning, content.simpleMeaning, Icons.lightbulb_outline),
      (strings.lifeLesson, content.lifeLesson, Icons.spa_outlined),
      (strings.modernExample, content.modernExample, Icons.public),
      (strings.reflection, content.reflection, Icons.psychology_outlined),
      (strings.meditation, content.meditation, Icons.self_improvement),
    ].where((section) => section.$2.trim().isNotEmpty).toList();

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: Text(strings.explanation),
        centerTitle: true,
        backgroundColor: colors.surface,
        foregroundColor: colors.primary,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/home_hero.png', fit: BoxFit.cover),
          Container(
            color: theme.scaffoldBackgroundColor.withValues(alpha: 0.88),
          ),
          ListView(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      Text(
                        strings.gitaWisdom,
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(strings.verseReference(verse.chapter, verse.verse)),
                      const SizedBox(height: 12),
                      SelectableText(
                        verse.sanskrit,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: theme.gitaBody, fontSize: 20),
                      ),
                      const SizedBox(height: 12),
                      SelectableText(
                        content.translation,
                        style: TextStyle(color: theme.gitaBody, fontSize: 17),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (sections.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(strings.commentaryPending),
                ),
              for (final section in sections)
                VerseExpandableCard(
                  title: section.$1,
                  content: section.$2,
                  icon: section.$3,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
