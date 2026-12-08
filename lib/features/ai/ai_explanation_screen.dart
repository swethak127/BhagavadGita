import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';

import '../../theme/app_theme.dart';

import '../../models/verse.dart';
import '../../services/openai_service.dart';

class AIExplanationScreen extends StatefulWidget {
  final Verse verse;

  const AIExplanationScreen({super.key, required this.verse});

  @override
  State<AIExplanationScreen> createState() => _AIExplanationScreenState();
}

class _AIExplanationScreenState extends State<AIExplanationScreen> {
  final OpenAIService _service = OpenAIService();

  late Future<String> explanation;

  ThemeData get _theme => Theme.of(context);
  ColorScheme get _colors => _theme.colorScheme;

  @override
  void initState() {
    super.initState();

    final language = AppStrings.read(context).language;
    final content = widget.verse.localized(language);
    explanation = _service.explainVerse(
      sanskrit: widget.verse.sanskrit,
      translation: content.translation,
      chapter: widget.verse.chapter,
      verse: widget.verse.verse,
      languageCode: language,
    );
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
          strings.aiExplanation,
          style: TextStyle(
            color: _colors.primary,
            fontSize: 18,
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

          FutureBuilder<String>(
            future: explanation,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _colors.primary,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        strings.preparingExplanation,
                        style: TextStyle(color: _theme.gitaBody, fontSize: 16),
                      ),
                    ],
                  ),
                );
              }

              if (snapshot.hasError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: _colors.surface.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _colors.primary.withValues(alpha: 0.65),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: _colors.primary,
                            size: 38,
                          ),
                          const SizedBox(height: 14),
                          Text(
                            strings.loadExplanationError,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: _theme.gitaHeading,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Verse reference header
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: _colors.surface.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: _colors.primary.withValues(alpha: 0.65),
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.auto_awesome,
                            color: _colors.primary,
                            size: 30,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            strings.gitaWisdom,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: _theme.gitaHeading,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            strings.verseReference(
                              widget.verse.chapter,
                              widget.verse.verse,
                            ),
                            style: TextStyle(
                              color: _theme.gitaBody,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Explanation content
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: _colors.surface.withValues(alpha: 0.96),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _colors.primary.withValues(alpha: 0.55),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.menu_book_outlined,
                                color: _colors.primary,
                                size: 21,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                strings.explanation,
                                style: TextStyle(
                                  color: _theme.gitaHeading,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 14),

                          Divider(
                            color: _colors.primary.withValues(alpha: 0.35),
                          ),

                          const SizedBox(height: 12),

                          SelectableText(
                            snapshot.data ?? '',
                            style: TextStyle(
                              color: _theme.gitaBody,
                              fontSize: 17,
                              height: 1.8,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
