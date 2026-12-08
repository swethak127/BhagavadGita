import 'package:flutter/material.dart';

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

  static const Color peacockBlue = Color(0xFF062D35);
  static const Color gold = Color(0xFFD9B45B);
  static const Color warmGold = Color(0xFFFFE6A3);
  static const Color ivory = Color(0xFFFFF8E7);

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
              'Verse ${bookmarkedVerse.chapter}.'
              '${bookmarkedVerse.verse} could not be found.',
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
        const SnackBar(content: Text('Could not open the selected verse.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: peacockBlue,

      appBar: AppBar(
        backgroundColor: peacockBlue,
        foregroundColor: gold,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'My Bookmarks',
          style: TextStyle(
            color: gold,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/home_hero.png', fit: BoxFit.cover),

          Container(color: peacockBlue.withValues(alpha: 0.88)),

          if (loading)
            const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(gold),
              ),
            )
          else if (bookmarkedVerses.isEmpty)
            _buildEmptyState()
          else
            RefreshIndicator(
              color: gold,
              backgroundColor: peacockBlue,
              onRefresh: loadBookmarks,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                children: [
                  _buildHeader(bookmarkedVerses.length),
                  const SizedBox(height: 18),

                  const Padding(
                    padding: EdgeInsets.only(left: 4, bottom: 10),
                    child: Text(
                      'YOUR SAVED WISDOM',
                      style: TextStyle(
                        color: warmGold,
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
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: peacockBlue.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: gold.withValues(alpha: 0.65)),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: gold.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(color: gold.withValues(alpha: 0.55)),
            ),
            child: const Icon(Icons.bookmark, size: 29, color: gold),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Saved Verses',
                  style: TextStyle(
                    color: warmGold,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  '$count ${count == 1 ? 'verse' : 'verses'} saved for reflection',
                  style: TextStyle(
                    color: ivory.withValues(alpha: 0.85),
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
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: peacockBlue.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: gold.withValues(alpha: 0.40)),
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
                    color: gold.withValues(alpha: 0.15),
                    border: Border.all(color: gold.withValues(alpha: 0.65)),
                  ),
                  child: Center(
                    child: Text(
                      verse.verse.toString(),
                      style: const TextStyle(
                        color: warmGold,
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
                        'Chapter ${verse.chapter}  •  Verse ${verse.verse}',
                        style: const TextStyle(
                          color: warmGold,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 9),

                      Text(
                        verse.translation,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: ivory,
                          fontSize: 14,
                          height: 1.55,
                        ),
                      ),

                      if (verse.keywords.isNotEmpty) ...[
                        const SizedBox(height: 12),

                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: verse.keywords.take(3).map((keyword) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: gold.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: gold.withValues(alpha: 0.30),
                                ),
                              ),
                              child: Text(
                                keyword,
                                style: const TextStyle(
                                  color: warmGold,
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

                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(Icons.bookmark, color: gold, size: 21),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            color: peacockBlue.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: gold.withValues(alpha: 0.55)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 82,
                height: 82,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: gold.withValues(alpha: 0.13),
                  border: Border.all(color: gold.withValues(alpha: 0.45)),
                ),
                child: const Icon(Icons.bookmark_border, size: 42, color: gold),
              ),

              const SizedBox(height: 22),

              const Text(
                'Your Saved Verses',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: warmGold,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'You have not bookmarked any verses yet.\n\n'
                'While reading the Bhagavad Gita, '
                'tap the bookmark icon to save verses '
                'that inspire you.',
                textAlign: TextAlign.center,
                style: TextStyle(color: ivory, fontSize: 14, height: 1.65),
              ),

              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.menu_book_outlined),
                label: const Text('Read the Gita'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: gold,
                  foregroundColor: peacockBlue,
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
