import 'package:flutter/material.dart';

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

  static const Color peacockBlue = Color(0xFF062D35);
  static const Color gold = Color(0xFFD9B45B);
  static const Color warmGold = Color(0xFFFFE6A3);
  static const Color ivory = Color(0xFFFFF8E7);

  @override
  void initState() {
    super.initState();

    explanation = _service.explainVerse(
      sanskrit: widget.verse.sanskrit,
      translation: widget.verse.translation,
      chapter: widget.verse.chapter,
      verse: widget.verse.verse,
    );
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
          'AI Explanation',
          style: TextStyle(
            color: gold,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/home_hero.png', fit: BoxFit.cover),

          Container(color: peacockBlue.withValues(alpha: 0.88)),

          FutureBuilder<String>(
            future: explanation,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(gold),
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Preparing your explanation...',
                        style: TextStyle(color: ivory, fontSize: 16),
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
                        color: peacockBlue.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: gold.withValues(alpha: 0.65)),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.info_outline, color: gold, size: 38),
                          const SizedBox(height: 14),
                          const Text(
                            'Unable to load explanation',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: warmGold,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            snapshot.error.toString(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: ivory,
                              fontSize: 14,
                              height: 1.5,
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
                        color: peacockBlue.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: gold.withValues(alpha: 0.65)),
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.auto_awesome, color: gold, size: 30),
                          const SizedBox(height: 10),
                          const Text(
                            'Wisdom of the Bhagavad Gita',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: warmGold,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            'Chapter ${widget.verse.chapter}  •  Verse ${widget.verse.verse}',
                            style: const TextStyle(color: ivory, fontSize: 14),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Explanation content
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: peacockBlue.withValues(alpha: 0.96),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: gold.withValues(alpha: 0.55)),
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
                          const Row(
                            children: [
                              Icon(
                                Icons.menu_book_outlined,
                                color: gold,
                                size: 21,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Explanation',
                                style: TextStyle(
                                  color: warmGold,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 14),

                          Divider(color: gold.withValues(alpha: 0.35)),

                          const SizedBox(height: 12),

                          SelectableText(
                            snapshot.data ?? '',
                            style: const TextStyle(
                              color: ivory,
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
