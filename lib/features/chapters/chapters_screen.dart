import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';

import '../../models/chapter.dart';
import '../../repositories/gita_repository.dart';
import '../../theme/app_theme.dart';
import '../verses/verse_list_screen.dart';

class ChaptersScreen extends StatelessWidget {
  ChaptersScreen({super.key});

  final GitaRepository repository = GitaRepository();

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final colors = _ChapterPalette.from(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.appBar,
        foregroundColor: colors.accent,
        elevation: 0,
        title: Text(
          strings.appTitle,
          style: TextStyle(fontWeight: FontWeight.bold, color: colors.accent),
        ),
        centerTitle: true,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/home_hero.png',
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
          Container(color: colors.overlay),
          FutureBuilder<List<Chapter>>(
            future: repository.getChapters(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(color: colors.accent),
                );
              }

              if (snapshot.hasError) {
                debugPrint('Chapter list: ${snapshot.error}');
                return _buildErrorState(context, colors);
              }

              final chapters = snapshot.data ?? [];

              if (chapters.isEmpty) {
                return Center(
                  child: Text(
                    strings.noChapters,
                    style: TextStyle(fontSize: 18, color: colors.text),
                  ),
                );
              }

              return ListView(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
                children: [
                  _buildHeader(context, chapters.length, colors),
                  const SizedBox(height: 16),
                  ...chapters.map(
                    (chapter) => _buildChapterCard(context, chapter, colors),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    int chapterCount,
    _ChapterPalette colors,
  ) {
    final strings = AppStrings.of(context);
    return Card(
      color: colors.card,
      elevation: 5,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.border, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.accent.withValues(alpha: 0.14),
                border: Border.all(
                  color: colors.accent.withValues(alpha: 0.55),
                ),
              ),
              child: Icon(
                Icons.menu_book_outlined,
                color: colors.accent,
                size: 30,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    strings.exploreGita,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.heading,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${strings.chaptersCount(chapterCount)} • ${strings.versesCount(700)}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colors.secondaryText,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChapterCard(
    BuildContext context,
    Chapter chapter,
    _ChapterPalette colors,
  ) {
    final strings = AppStrings.of(context);
    final title = chapter.nameFor(strings.language);
    return Card(
      margin: const EdgeInsets.only(bottom: 13),
      color: colors.card,
      elevation: 4,
      shadowColor: Colors.black26,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: colors.border, width: 1),
      ),
      child: InkWell(
        splashColor: colors.accent.withValues(alpha: 0.12),
        highlightColor: colors.accent.withValues(alpha: 0.06),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VerseListScreen(chapter: chapter),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.accent.withValues(alpha: 0.14),
                  border: Border.all(
                    color: colors.accent.withValues(alpha: 0.65),
                    width: 1.2,
                  ),
                ),
                child: Center(
                  child: Text(
                    chapter.number.toString(),
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: colors.heading,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.chapter(chapter.number),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colors.heading,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.text,
                      ),
                    ),
                    if (title != chapter.sanskritName) ...[
                      const SizedBox(height: 3),
                      Text(
                        chapter.sanskritName,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.secondaryText,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.menu_book_outlined,
                          size: 15,
                          color: colors.accent,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          strings.versesCount(chapter.versesCount),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: colors.secondaryText),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, color: colors.accent),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, _ChapterPalette colors) {
    final strings = AppStrings.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          color: colors.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: colors.border),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.error_outline, size: 48, color: colors.accent),
                const SizedBox(height: 16),
                Text(
                  strings.loadChaptersError,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: colors.heading,
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.accent,
                    foregroundColor: colors.buttonText,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(strings.goBack),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ChapterPalette {
  final Color appBar;
  final Color overlay;
  final Color card;
  final Color accent;
  final Color heading;
  final Color text;
  final Color secondaryText;
  final Color border;
  final Color buttonText;

  const _ChapterPalette({
    required this.appBar,
    required this.overlay,
    required this.card,
    required this.accent,
    required this.heading,
    required this.text,
    required this.secondaryText,
    required this.border,
    required this.buttonText,
  });

  factory _ChapterPalette.from(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isDark) {
      return _ChapterPalette(
        appBar: AppTheme.peacockBlue,
        overlay: AppTheme.peacockBlue.withValues(alpha: 0.80),
        card: AppTheme.peacockBlue.withValues(alpha: 0.94),
        accent: AppTheme.antiqueGold,
        heading: AppTheme.antiqueGold,
        text: AppTheme.ivory,
        secondaryText: AppTheme.warmGold,
        border: AppTheme.antiqueGold.withValues(alpha: 0.40),
        buttonText: AppTheme.peacockBlue,
      );
    }

    return _ChapterPalette(
      appBar: AppTheme.lightBackground,
      overlay: AppTheme.lightBackground.withValues(alpha: 0.84),
      card: AppTheme.lightCard.withValues(alpha: 0.96),
      accent: AppTheme.antiqueGold,
      heading: AppTheme.deepTeal,
      text: AppTheme.deepTeal,
      secondaryText: AppTheme.deepTeal.withValues(alpha: 0.72),
      border: AppTheme.antiqueGold.withValues(alpha: 0.55),
      buttonText: Colors.white,
    );
  }
}
