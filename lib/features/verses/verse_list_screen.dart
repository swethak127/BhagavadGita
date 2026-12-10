import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';

import '../../models/chapter.dart';
import '../../models/chapter_introduction.dart';
import '../../models/verse.dart';
import '../../repositories/gita_repository.dart';
import '../../theme/app_theme.dart';
import 'verse_detail_screen.dart';

class VerseListScreen extends StatelessWidget {
  final Chapter chapter;

  VerseListScreen({super.key, required this.chapter});

  int get chapterNumber => chapter.number;

  final GitaRepository repository = GitaRepository();

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final colors = _VerseListPalette.from(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.appBar,
        foregroundColor: colors.accent,
        elevation: 0,
        toolbarHeight: 72,
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              chapter.nameFor(strings.language),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: colors.accent,
              ),
            ),
            Text(
              strings.chapter(chapterNumber),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, color: colors.secondaryText),
            ),
          ],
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

          FutureBuilder<List<dynamic>>(
            future: Future.wait([
              repository.getVersesByChapter(chapterNumber),
              repository.getChapterIntroduction(chapterNumber),
            ]),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(color: colors.accent),
                );
              }

              if (snapshot.hasError) {
                debugPrint('Verse list: ${snapshot.error}');
                return _buildErrorState(context, colors);
              }

              final verses = snapshot.data?[0] as List<Verse>;
              final introduction = snapshot.data?[1] as ChapterIntroduction?;

              if (verses.isEmpty) {
                return Center(
                  child: Text(
                    strings.noVerses,
                    style: TextStyle(fontSize: 18, color: colors.text),
                  ),
                );
              }

              final expectedCount =
                  GitaRepository.expectedVerseCounts[chapterNumber] ??
                  verses.length;

              return ListView(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
                children: [
                  _buildChapterHeader(
                    context,
                    verses.length,
                    expectedCount,
                    colors,
                  ),

                  if (introduction != null) ...[
                    const SizedBox(height: 14),
                    _buildIntroduction(context, introduction, colors),
                  ],

                  if (verses.length < expectedCount) ...[
                    const SizedBox(height: 14),
                    _buildVerseCountWarning(
                      context,
                      verses.length,
                      expectedCount,
                      colors,
                    ),
                  ],

                  const SizedBox(height: 10),

                  ...verses.map(
                    (verse) => _buildVerseCard(context, verse, verses, colors),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildChapterHeader(
    BuildContext context,
    int availableVerses,
    int expectedVerses,
    _VerseListPalette colors,
  ) {
    final strings = AppStrings.of(context);
    return Card(
      color: colors.card,
      elevation: 5,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.border),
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
                size: 30,
                color: colors.accent,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    strings.chapter(chapterNumber),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.heading,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    strings.availableVerses(availableVerses, expectedVerses),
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

  Widget _buildIntroduction(
    BuildContext context,
    ChapterIntroduction introduction,
    _VerseListPalette colors,
  ) {
    final strings = AppStrings.of(context);
    return Card(
      color: colors.card,
      elevation: 4,
      shadowColor: Colors.black26,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.question_answer_outlined, color: colors.accent),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    strings.speakerQuestion(
                      introduction.speakerFor(strings.language),
                    ),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.heading,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            Text(
              introduction.sanskrit,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                height: 1.9,
                color: colors.sanskrit,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 14),

            Text(
              introduction.transliteration,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontStyle: FontStyle.italic,
                color: colors.secondaryText,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 14),

            Divider(color: colors.accent.withValues(alpha: 0.30)),

            const SizedBox(height: 10),

            Text(
              introduction.translationFor(strings.language),
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(height: 1.6, color: colors.text),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVerseCountWarning(
    BuildContext context,
    int available,
    int expected,
    _VerseListPalette colors,
  ) {
    final strings = AppStrings.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.accent.withValues(alpha: 0.30)),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: colors.accent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              strings.availableVerses(available, expected),
              style: TextStyle(
                color: colors.sanskrit,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerseCard(
    BuildContext context,
    Verse verse,
    List<Verse> verses,
    _VerseListPalette colors,
  ) {
    final strings = AppStrings.of(context);
    final content = verse.localized(strings.language);
    return Card(
      margin: const EdgeInsets.only(bottom: 13),
      color: colors.card,
      elevation: 3,
      shadowColor: Colors.black26,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: colors.border),
      ),
      child: InkWell(
        splashColor: colors.accent.withValues(alpha: 0.12),
        highlightColor: colors.accent.withValues(alpha: 0.06),
        onTap: () {
          final index = verses.indexOf(verse);

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  VerseDetailScreen(verses: verses, initialIndex: index),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.accent.withValues(alpha: 0.14),
                  border: Border.all(
                    color: colors.accent.withValues(alpha: 0.60),
                  ),
                ),
                child: Center(
                  child: Text(
                    verse.verse.toString(),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: colors.heading,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.verse(verse.verse),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colors.heading,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      content.translation,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.5,
                        color: colors.text,
                      ),
                    ),

                    if (content.keywords.isNotEmpty) ...[
                      const SizedBox(height: 9),
                      Wrap(
                        spacing: 6,
                        runSpacing: 5,
                        children: content.keywords
                            .take(3)
                            .map(
                              (keyword) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: colors.accent.withValues(alpha: 0.10),
                                  border: Border.all(
                                    color: colors.accent.withValues(
                                      alpha: 0.20,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  keyword,
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(color: colors.sanskrit),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(width: 6),

              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Icon(Icons.chevron_right, color: colors.accent),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, _VerseListPalette colors) {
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
                  strings.loadChapterError(chapterNumber),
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

class _VerseListPalette {
  final Color appBar;
  final Color overlay;
  final Color card;
  final Color accent;
  final Color heading;
  final Color text;
  final Color secondaryText;
  final Color sanskrit;
  final Color border;
  final Color buttonText;

  const _VerseListPalette({
    required this.appBar,
    required this.overlay,
    required this.card,
    required this.accent,
    required this.heading,
    required this.text,
    required this.secondaryText,
    required this.sanskrit,
    required this.border,
    required this.buttonText,
  });

  factory _VerseListPalette.from(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isDark) {
      return _VerseListPalette(
        appBar: AppTheme.peacockBlue,
        overlay: AppTheme.peacockBlue.withValues(alpha: 0.82),
        card: AppTheme.peacockBlue.withValues(alpha: 0.94),
        accent: AppTheme.antiqueGold,
        heading: AppTheme.antiqueGold,
        text: AppTheme.ivory,
        secondaryText: AppTheme.warmGold,
        sanskrit: AppTheme.warmGold,
        border: AppTheme.antiqueGold.withValues(alpha: 0.35),
        buttonText: AppTheme.peacockBlue,
      );
    }

    return _VerseListPalette(
      appBar: AppTheme.lightBackground,
      overlay: AppTheme.lightBackground.withValues(alpha: 0.86),
      card: AppTheme.lightCard.withValues(alpha: 0.96),
      accent: AppTheme.antiqueGold,
      heading: AppTheme.deepTeal,
      text: AppTheme.deepTeal,
      secondaryText: AppTheme.deepTeal.withValues(alpha: 0.70),
      sanskrit: AppTheme.deepTeal.withValues(alpha: 0.82),
      border: AppTheme.antiqueGold.withValues(alpha: 0.50),
      buttonText: Colors.white,
    );
  }
}
