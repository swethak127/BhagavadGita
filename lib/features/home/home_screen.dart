import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../theme/app_theme.dart';
import '../../theme/language_provider.dart';
import '../../models/verse.dart';
import '../../services/daily_verse_service.dart';
import '../bookmarks/bookmark_screen.dart';
import '../chapters/chapters_screen.dart';
import '../search/search_screen.dart';
import '../verses/verse_detail_screen.dart';
import '../settings/settings_screen.dart';
import '../../l10n/app_strings.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DailyVerseService dailyVerseService = DailyVerseService();

  late Future<Verse> dailyVerse;

  @override
  void initState() {
    super.initState();
    dailyVerse = dailyVerseService.getDailyVerse();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final colors = _HomePalette.from(context);

    debugPrint('UI LANGUAGE: ${context.read<LanguageProvider>().language}');
    debugPrint(
      'UI LANGUAGE CODE: ${context.read<LanguageProvider>().languageCode}',
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.appBarBackground,
        foregroundColor: colors.primary,
        elevation: 0,
        title: Text(
          strings.appTitle,
          style: TextStyle(fontWeight: FontWeight.bold, color: colors.primary),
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

          FutureBuilder<Verse>(
            future: dailyVerse,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(color: colors.primary),
                );
              }

              if (snapshot.hasError) {
                return _buildErrorState(context, snapshot.error);
              }

              if (!snapshot.hasData) {
                return Center(
                  child: CircularProgressIndicator(color: colors.primary),
                );
              }

              final verse = snapshot.data!;

              return RefreshIndicator(
                color: colors.primary,
                backgroundColor: colors.cardBackground,
                onRefresh: () async {
                  setState(() {
                    dailyVerse = dailyVerseService.getDailyVerse();
                  });

                  await dailyVerse;
                },
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  children: [
                    _buildWelcomeSection(context, strings),
                    const SizedBox(height: 20),
                    _buildDailyVerseCard(context, verse, strings),
                    const SizedBox(height: 24),
                    _buildSectionTitle(
                      context,
                      strings.explore,
                      strings.exploreSubtitle,
                    ),
                    const SizedBox(height: 12),
                    _buildMenuGrid(context, strings),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection(BuildContext context, AppStrings strings) {
    final colors = _HomePalette.from(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.welcome,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: colors.primary,
            shadows: colors.textShadows,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          strings.welcomeSubtitle,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: colors.secondaryText,
            shadows: colors.textShadows,
          ),
        ),
      ],
    );
  }

  Widget _buildDailyVerseCard(
    BuildContext context,
    Verse verse,
    AppStrings strings,
  ) {
    final colors = _HomePalette.from(context);

    return Card(
      color: colors.cardBackground.withValues(alpha: 0.96),
      elevation: 6,
      shadowColor: Colors.black54,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: colors.border.withValues(alpha: 0.65),
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  VerseDetailScreen(verses: [verse], initialIndex: 0),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.border.withValues(alpha: 0.16),
                      border: Border.all(
                        color: colors.border.withValues(alpha: 0.55),
                      ),
                    ),
                    child: Icon(Icons.wb_sunny_outlined, color: colors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          strings.verseOfTheDay,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colors.primary,
                              ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          strings.verseReflection,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: colors.secondaryText),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    color: colors.primary.withValues(alpha: 0.85),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: colors.border.withValues(alpha: 0.13),
                  border: Border.all(
                    color: colors.border.withValues(alpha: 0.45),
                  ),
                ),
                child: Text(
                  '${strings.chapter(verse.chapter)} • '
                  '${strings.verse(verse.verse)}',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colors.secondary,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                verse.sanskrit,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  height: 1.7,
                  color: colors.secondary,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 20),

              Divider(color: colors.border.withValues(alpha: 0.45)),

              const SizedBox(height: 12),

              Text(
                verse.translation,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.6,
                  color: colors.bodyText,
                ),
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.touch_app_outlined,
                    size: 18,
                    color: colors.primary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    strings.tapToRead,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(
    BuildContext context,
    String title,
    String subtitle,
  ) {
    final colors = _HomePalette.from(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: colors.primary,
            shadows: colors.textShadows,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: colors.secondaryText,
            shadows: colors.textShadows,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuGrid(BuildContext context, AppStrings strings) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 14,
      mainAxisSpacing: 14,
      childAspectRatio: 1.05,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _buildMenuCard(
          context,
          icon: Icons.menu_book_outlined,
          title: strings.readGita,
          description: strings.exploreChapters,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ChaptersScreen()),
            );
          },
        ),
        _buildMenuCard(
          context,
          icon: Icons.search,
          title: strings.search,
          description: strings.findVersesTopics,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SearchScreen()),
            );
          },
        ),
        _buildMenuCard(
          context,
          icon: Icons.bookmark_outline,
          title: strings.bookmarks,
          description: strings.savedVerses,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const BookmarkScreen()),
            );
          },
        ),
        _buildMenuCard(
          context,
          icon: Icons.settings_outlined,
          title: strings.settings,
          description: strings.customiseApp,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            );
          },
        ),
      ],
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    final colors = _HomePalette.from(context);

    return Card(
      color: colors.cardBackground.withValues(alpha: 0.94),
      elevation: 4,
      shadowColor: Colors.black54,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: colors.border.withValues(alpha: 0.55),
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        splashColor: colors.border.withValues(alpha: 0.15),
        highlightColor: colors.border.withValues(alpha: 0.08),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 32, color: colors.primary),
              const SizedBox(height: 6),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.secondary,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                description,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: colors.secondaryText),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, Object? error) {
    final colors = _HomePalette.from(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          color: colors.cardBackground.withValues(alpha: 0.96),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: colors.border.withValues(alpha: 0.55)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.error_outline, size: 48, color: colors.primary),
                const SizedBox(height: 16),
                Text(
                  'Could not load the daily verse.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: colors.bodyText,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$error',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: colors.secondaryText),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.primary,
                    foregroundColor: colors.buttonText,
                  ),
                  onPressed: () {
                    setState(() {
                      dailyVerse = dailyVerseService.getDailyVerse();
                    });
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HomePalette {
  final Color appBarBackground;
  final Color cardBackground;
  final Color overlay;
  final Color primary;
  final Color secondary;
  final Color bodyText;
  final Color secondaryText;
  final Color border;
  final Color buttonText;
  final List<Shadow> textShadows;

  const _HomePalette({
    required this.appBarBackground,
    required this.cardBackground,
    required this.overlay,
    required this.primary,
    required this.secondary,
    required this.bodyText,
    required this.secondaryText,
    required this.border,
    required this.buttonText,
    required this.textShadows,
  });

  factory _HomePalette.from(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isDark) {
      return _HomePalette(
        appBarBackground: AppTheme.peacockBlue,
        cardBackground: AppTheme.peacockBlue,
        overlay: AppTheme.peacockBlue.withValues(alpha: 0.35),
        primary: AppTheme.antiqueGold,
        secondary: AppTheme.warmGold,
        bodyText: AppTheme.ivory,
        secondaryText: AppTheme.ivory.withValues(alpha: 0.78),
        border: AppTheme.antiqueGold,
        buttonText: AppTheme.peacockBlue,
        textShadows: const [Shadow(color: Colors.black54, blurRadius: 6)],
      );
    }

    return _HomePalette(
      appBarBackground: AppTheme.lightBackground,
      cardBackground: AppTheme.lightCard,
      overlay: AppTheme.lightBackground.withValues(alpha: 0.76),
      primary: AppTheme.deepTeal,
      secondary: AppTheme.deepTeal,
      bodyText: AppTheme.deepTeal,
      secondaryText: AppTheme.deepTeal.withValues(alpha: 0.82),
      border: AppTheme.antiqueGold,
      buttonText: Colors.white,
      textShadows: const [],
    );
  }
}
