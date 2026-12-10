import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../l10n/app_strings.dart';

import '../../models/chapter.dart';
import '../../models/verse.dart';
import '../../repositories/gita_repository.dart';
import '../../services/bookmark_service.dart';
import '../../theme/app_theme.dart';
import '../ai/ai_explanation_screen.dart';
import 'verse_actions.dart';
import 'verse_page.dart';

class VerseDetailScreen extends StatefulWidget {
  final List<Verse> verses;
  final int initialIndex;

  const VerseDetailScreen({
    super.key,
    required this.verses,
    required this.initialIndex,
  });

  @override
  State<VerseDetailScreen> createState() => _VerseDetailScreenState();
}

class _VerseDetailScreenState extends State<VerseDetailScreen> {
  late final PageController _pageController;
  late final Future<Map<int, Chapter>> _chapters = GitaRepository()
      .getChapters()
      .then(
        (chapters) => {for (final chapter in chapters) chapter.number: chapter},
      );

  late int currentIndex;
  late Verse currentVerse;

  bool isBookmarked = false;

  final BookmarkService bookmarkService = BookmarkService();

  @override
  void initState() {
    super.initState();

    currentIndex = widget.initialIndex;
    currentVerse = widget.verses[currentIndex];

    _pageController = PageController(initialPage: currentIndex);

    loadBookmark();
  }

  Future<void> loadBookmark() async {
    final bookmarked = await bookmarkService.isBookmarked(
      currentVerse.chapter,
      currentVerse.verse,
    );

    if (!mounted) return;

    setState(() {
      isBookmarked = bookmarked;
    });
  }

  Future<void> toggleBookmark() async {
    final wasBookmarked = isBookmarked;

    if (wasBookmarked) {
      await bookmarkService.removeBookmark(
        currentVerse.chapter,
        currentVerse.verse,
      );
    } else {
      await bookmarkService.addBookmark(
        currentVerse.chapter,
        currentVerse.verse,
      );
    }

    if (!mounted) return;

    setState(() {
      isBookmarked = !wasBookmarked;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          wasBookmarked
              ? AppStrings.read(context).bookmarkRemoved
              : AppStrings.read(context).bookmarkAdded,
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void previousVerse() {
    if (currentIndex == 0) return;

    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void nextVerse() {
    if (currentIndex == widget.verses.length - 1) return;

    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> shareVerse() async {
    final strings = AppStrings.read(context);
    final content = currentVerse.localized(strings.language);
    await SharePlus.instance.share(
      ShareParams(
        text:
            '''
${strings.appTitle}

${strings.verseReference(currentVerse.chapter, currentVerse.verse)}

${currentVerse.sanskrit}

${content.translation}
''',
      ),
    );
  }

  void explainVerse() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AIExplanationScreen(verse: currentVerse),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final colors = _VerseDetailPalette.from(context);

    return Scaffold(
      backgroundColor: colors.background,

      appBar: AppBar(
        backgroundColor: colors.appBar,
        foregroundColor: colors.accent,
        elevation: 0,

        toolbarHeight: 72,
        title: FutureBuilder<Map<int, Chapter>>(
          future: _chapters,
          builder: (context, snapshot) {
            final chapter = snapshot.data?[currentVerse.chapter];
            final chapterName = chapter?.nameFor(strings.language);
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  chapterName ?? strings.chapter(currentVerse.chapter),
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
                  chapterName == null
                      ? strings.verse(currentVerse.verse)
                      : strings.verseReference(
                          currentVerse.chapter,
                          currentVerse.verse,
                        ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, color: colors.subtitle),
                ),
              ],
            );
          },
        ),

        centerTitle: true,

        actions: [
          IconButton(
            tooltip: isBookmarked
                ? strings.removeBookmark
                : strings.bookmarkVerse,
            onPressed: toggleBookmark,
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: colors.accent,
            ),
          ),
        ],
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

          Column(
            children: [
              _buildVerseProgress(context, colors),

              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: widget.verses.length,
                  onPageChanged: (index) async {
                    currentIndex = index;
                    currentVerse = widget.verses[index];

                    await loadBookmark();

                    if (mounted) {
                      setState(() {});
                    }
                  },
                  itemBuilder: (context, index) {
                    return VersePage(verse: widget.verses[index]);
                  },
                ),
              ),

              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  child: VerseActions(
                    canGoPrevious: currentIndex > 0,
                    canGoNext: currentIndex < widget.verses.length - 1,
                    onPrevious: previousVerse,
                    onNext: nextVerse,
                    onShare: shareVerse,
                    onExplain: explainVerse,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVerseProgress(BuildContext context, _VerseDetailPalette colors) {
    final strings = AppStrings.of(context);
    final progress = widget.verses.isEmpty
        ? 0.0
        : (currentIndex + 1) / widget.verses.length;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 9, 16, 11),
      decoration: BoxDecoration(
        color: colors.progressBackground,
        border: Border(
          bottom: BorderSide(color: colors.accent.withValues(alpha: 0.18)),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                strings.verse(currentIndex + 1),
                style: TextStyle(
                  color: colors.accent,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                strings.versesCount(widget.verses.length),
                style: TextStyle(
                  color: colors.subtitle.withValues(alpha: 0.75),
                  fontSize: 12,
                ),
              ),
            ],
          ),

          const SizedBox(height: 7),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 4,
              backgroundColor: colors.accent.withValues(alpha: 0.14),
              valueColor: AlwaysStoppedAnimation<Color>(colors.accent),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class _VerseDetailPalette {
  final Color background;
  final Color appBar;
  final Color overlay;
  final Color progressBackground;
  final Color accent;
  final Color subtitle;

  const _VerseDetailPalette({
    required this.background,
    required this.appBar,
    required this.overlay,
    required this.progressBackground,
    required this.accent,
    required this.subtitle,
  });

  factory _VerseDetailPalette.from(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isDark) {
      return _VerseDetailPalette(
        background: AppTheme.peacockBlue,
        appBar: AppTheme.peacockBlue,
        overlay: AppTheme.peacockBlue.withValues(alpha: 0.84),
        progressBackground: AppTheme.peacockBlue.withValues(alpha: 0.88),
        accent: AppTheme.antiqueGold,
        subtitle: AppTheme.ivory,
      );
    }

    return _VerseDetailPalette(
      background: AppTheme.lightBackground,
      appBar: AppTheme.lightBackground,
      overlay: AppTheme.lightBackground.withValues(alpha: 0.88),
      progressBackground: AppTheme.lightCard.withValues(alpha: 0.94),
      accent: AppTheme.deepTeal,
      subtitle: AppTheme.deepTeal,
    );
  }
}
