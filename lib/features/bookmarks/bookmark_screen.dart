import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';

import '../../theme/app_theme.dart';

import '../../models/verse.dart';
import '../../repositories/gita_repository.dart';
import '../../services/bookmark_service.dart';
import '../verses/verse_detail_screen.dart';

class BookmarkScreen extends StatefulWidget {
  const BookmarkScreen({super.key});

  @override
  State<BookmarkScreen> createState() => _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
  final BookmarkService bookmarkService = BookmarkService();
  final GitaRepository repository = GitaRepository();

  List<Verse> bookmarkedVerses = [];

  bool loading = true;

  ThemeData get _theme => Theme.of(context);
  ColorScheme get _colors => _theme.colorScheme;

  @override
  void initState() {
    super.initState();
    loadBookmarks();
  }

  Future<void> loadBookmarks() async {
    try {
      final bookmarkKeys = await bookmarkService.getBookmarks();

      final allVerses = await repository.getAllVerses();

      final verses = allVerses.where((verse) {
        return bookmarkKeys.contains('${verse.chapter}:${verse.verse}');
      }).toList();

      if (!mounted) return;

      setState(() {
        bookmarkedVerses = verses;
        loading = false;
      });
    } catch (error) {
      debugPrint('Error loading bookmarks: $error');

      if (!mounted) return;

      setState(() {
        loading = false;
      });
    }
  }

  Future<void> openBookmarkedVerse(Verse bookmarkedVerse) async {
    try {
      final chapterVerses = await repository.getVersesByChapter(
        bookmarkedVerse.chapter,
      );

      final initialIndex = chapterVerses.indexWhere(
        (verse) =>
            verse.chapter == bookmarkedVerse.chapter &&
            verse.verse == bookmarkedVerse.verse,
      );

      if (initialIndex == -1) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppStrings.read(context)
                  .verseMissing(bookmarkedVerse.chapter, bookmarkedVerse.verse),
            ),
          ),
        );

        return;
      }

      if (!mounted) return;

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => VerseDetailScreen(
            verses: chapterVerses,
            initialIndex: initialIndex,
          ),
        ),
      );

      await loadBookmarks();
    } catch (error) {
      debugPrint('Error opening bookmarked verse: $error');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.read(context).openVerseError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    return Scaffold(
      backgroundColor: _colors.surface,

      appBar: AppBar(
        backgroundColor: _colors.surface,
        foregroundColor: _colors.primary,
        elevation: 0,
        centerTitle: true,
        title: Text(
          strings.myBookmarks,
          style: TextStyle(
            color: _colors.primary,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/home_hero.png', fit: BoxFit.cover),

          Container(
            color: _theme.scaffoldBackgroundColor.withValues(alpha: 0.88),
          ),

          if (loading)
            Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(_colors.primary),
              ),
            )
          else if (bookmarkedVerses.isEmpty)
            _buildEmptyState()
          else
            RefreshIndicator(
              color: _colors.primary,
              backgroundColor: _colors.surface,
              onRefresh: loadBookmarks,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                children: [
                  _buildHeader(bookmarkedVerses.length),
                  const SizedBox(height: 18),

                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 10),
                    child: Text(
                      strings.savedWisdom,
                      style: TextStyle(
                        color: _theme.gitaHeading,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ),

                  ...bookmarkedVerses.map((verse) => _buildBookmarkCard(verse)),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeader(int count) {
    final strings = AppStrings.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _colors.surface.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _colors.primary.withValues(alpha: 0.65)),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: _colors.primary.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color: _colors.primary.withValues(alpha: 0.55),
              ),
            ),
            child: Icon(Icons.bookmark, size: 29, color: _colors.primary),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.savedVerses,
                  style: TextStyle(
                    color: _theme.gitaHeading,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  strings.savedCount(count),
                  style: TextStyle(
                    color: _theme.gitaBody.withValues(alpha: 0.85),
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookmarkCard(Verse verse) {
    final strings = AppStrings.of(context);
    final content = verse.localized(strings.language);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _colors.surface.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _colors.primary.withValues(alpha: 0.40)),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: () => openBookmarkedVerse(verse),
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _colors.primary.withValues(alpha: 0.15),
                    border: Border.all(
                      color: _colors.primary.withValues(alpha: 0.65),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      verse.verse.toString(),
                      style: TextStyle(
                        color: _theme.gitaHeading,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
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
                        strings.verseReference(verse.chapter, verse.verse),
                        style: TextStyle(
                          color: _theme.gitaHeading,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 9),

                      Text(
                        content.translation,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: _theme.gitaBody,
                          fontSize: 14,
                          height: 1.55,
                        ),
                      ),

                      if (content.keywords.isNotEmpty) ...[
                        const SizedBox(height: 12),

                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: content.keywords.take(3).map((keyword) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: _colors.primary.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: _colors.primary.withValues(
                                    alpha: 0.30,
                                  ),
                                ),
                              ),
                              child: Text(
                                keyword,
                                style: TextStyle(
                                  color: _theme.gitaHeading,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(Icons.bookmark, color: _colors.primary, size: 21),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final strings = AppStrings.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            color: _colors.surface.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: _colors.primary.withValues(alpha: 0.55)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 82,
                height: 82,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _colors.primary.withValues(alpha: 0.13),
                  border: Border.all(
                    color: _colors.primary.withValues(alpha: 0.45),
                  ),
                ),
                child: Icon(
                  Icons.bookmark_border,
                  size: 42,
                  color: _colors.primary,
                ),
              ),

              const SizedBox(height: 22),

              Text(
                strings.yourSavedVerses,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _theme.gitaHeading,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                strings.emptyBookmarks,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _theme.gitaBody,
                  fontSize: 14,
                  height: 1.65,
                ),
              ),

              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.menu_book_outlined),
                label: Text(strings.readGita),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _colors.primary,
                  foregroundColor: _colors.onPrimary,
                  minimumSize: const Size(180, 48),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  textStyle: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
