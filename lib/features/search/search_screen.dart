import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';

import '../../models/verse.dart';
import '../../repositories/gita_repository.dart';
import '../verses/verse_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final GitaRepository repository = GitaRepository();
  final TextEditingController controller = TextEditingController();

  List<Verse> allVerses = [];
  List<Verse> filteredVerses = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadVerses();
  }

  Future<void> loadVerses() async {
    try {
      final verses = await repository.getAllVerses();

      if (!mounted) return;

      setState(() {
        allVerses = verses;
        filteredVerses = verses;
        loading = false;
      });
    } catch (error) {
      debugPrint('Error loading verses: $error');

      if (!mounted) return;

      setState(() {
        loading = false;
      });
    }
  }

  void search(String query) {
    final searchQuery = query.toLowerCase().trim();

    if (searchQuery.isEmpty) {
      setState(() {
        filteredVerses = allVerses;
      });
      return;
    }

    final chapterVerseMatch = RegExp(r'^(\d+)\s*:\s*(\d+)$')
        .firstMatch(searchQuery);

    if (chapterVerseMatch != null) {
      final chapter = int.parse(chapterVerseMatch.group(1)!);

      final verse = int.parse(chapterVerseMatch.group(2)!);

      setState(() {
        filteredVerses = allVerses.where((item) {
          return item.chapter == chapter && item.verse == verse;
        }).toList();
      });

      return;
    }

    final language = AppStrings.read(context).language;
    setState(() {
      filteredVerses = allVerses.where((verse) {
        final localized = verse.localized(language);
        return _matchesVerse(verse, searchQuery) ||
            (!identical(verse, localized) &&
                _matchesVerse(localized, searchQuery));
      }).toList();
    });
  }

  bool _matchesVerse(Verse verse, String query) {
    final searchable = [
      verse.translation,
      verse.sanskrit,
      verse.transliteration,
      verse.simpleMeaning,
      verse.lifeLesson,
      verse.modernExample,
      verse.reflection,
      ...verse.keywords,
    ];
    return searchable.any((text) => text.toLowerCase().contains(query)) ||
        verse.chapter.toString() == query ||
        verse.verse.toString() == query;
  }

  Widget _highlightText(String text, String query) {
    if (query.trim().isEmpty) {
      return Text(text, maxLines: 3, overflow: TextOverflow.ellipsis);
    }

    final searchQuery = query.trim();
    final lowerText = text.toLowerCase();
    final lowerQuery = searchQuery.toLowerCase();

    final index = lowerText.indexOf(lowerQuery);

    if (index == -1) {
      return Text(text, maxLines: 3, overflow: TextOverflow.ellipsis);
    }

    return RichText(
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        style: DefaultTextStyle.of(context).style,
        children: [
          TextSpan(text: text.substring(0, index)),
          TextSpan(
            text: text.substring(index, index + searchQuery.length),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          TextSpan(text: text.substring(index + searchQuery.length)),
        ],
      ),
    );
  }

  Future<void> openVerse(Verse selectedVerse) async {
    try {
      final chapterVerses = await repository.getVersesByChapter(
        selectedVerse.chapter,
      );

      final initialIndex = chapterVerses.indexWhere(
        (verse) =>
            verse.chapter == selectedVerse.chapter &&
            verse.verse == selectedVerse.verse,
      );

      if (initialIndex == -1) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppStrings.read(context)
                  .verseMissing(selectedVerse.chapter, selectedVerse.verse),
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
    } catch (error) {
      debugPrint('Error opening verse: $error');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.read(context).openVerseError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          strings.searchGita,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildSearchBox(context),

                if (controller.text.isEmpty) _buildSearchHint(context),

                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Row(
                    children: [
                      Icon(
                        Icons.menu_book_outlined,
                        size: 18,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        strings.resultsCount(filteredVerses.length),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: filteredVerses.isEmpty
                      ? _buildEmptyState(context)
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
                          itemCount: filteredVerses.length,
                          itemBuilder: (context, index) {
                            final verse = filteredVerses[index];

                            return _buildResultCard(context, verse);
                          },
                        ),
                ),
              ],
            ),
    );
  }

  Widget _buildSearchBox(BuildContext context) {
    final strings = AppStrings.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: TextField(
        controller: controller,
        onChanged: (value) {
          search(value);
          setState(() {});
        },
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: strings.searchPlaceholder,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
                  tooltip: strings.clearSearch,
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    controller.clear();
                    search('');
                    setState(() {});
                  },
                )
              : null,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildSearchHint(BuildContext context) {
    final strings = AppStrings.of(context);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              Icons.lightbulb_outline,
              size: 18,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                strings.searchHint,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(BuildContext context, Verse verse) {
    final strings = AppStrings.of(context);
    final content = verse.localized(strings.language);
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => openVerse(verse),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.colorScheme.primaryContainer,
                ),
                child: Center(
                  child: Text(
                    verse.verse.toString(),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onPrimaryContainer,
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
                      strings.verseReference(verse.chapter, verse.verse),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    _highlightText(content.translation, controller.text),
                    if (content.keywords.isNotEmpty) ...[
                      const SizedBox(height: 8),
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
                                  color:
                                      theme.colorScheme.surfaceContainerHighest,
                                ),
                                child: Text(
                                  keyword,
                                  style: theme.textTheme.labelSmall,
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
                padding: const EdgeInsets.only(top: 14),
                child: Icon(
                  Icons.chevron_right,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final strings = AppStrings.of(context);
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off,
              size: 56,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              strings.noVerses,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              strings.searchAgain,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
