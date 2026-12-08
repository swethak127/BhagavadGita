import 'package:flutter/material.dart';

class VerseActions extends StatelessWidget {
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onShare;
  final VoidCallback onExplain;

  final bool canGoPrevious;
  final bool canGoNext;

  const VerseActions({
    super.key,
    required this.onPrevious,
    required this.onNext,
    required this.onShare,
    required this.onExplain,
    required this.canGoPrevious,
    required this.canGoNext,
  });

  static const Color peacockBlue = Color(0xFF062D35);
  static const Color antiqueGold = Color(0xFFD9B45B);
  static const Color ivory = Color(0xFFFFF8E7);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Share and Explain buttons
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: onShare,
                icon: const Icon(Icons.share, size: 18),
                label: const Text('Share'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ivory,
                  foregroundColor: peacockBlue,
                  elevation: 0,
                  minimumSize: const Size(0, 48),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: ElevatedButton.icon(
                onPressed: onExplain,
                icon: const Icon(Icons.auto_awesome, size: 18),
                label: const Text('Explain'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: antiqueGold,
                  foregroundColor: peacockBlue,
                  elevation: 0,
                  minimumSize: const Size(0, 48),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Previous and Next navigation buttons
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: canGoPrevious ? onPrevious : null,
                icon: const Icon(Icons.arrow_back, size: 17),
                label: const Text('Previous'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: antiqueGold,
                  disabledForegroundColor: ivory.withValues(alpha: 0.30),
                  backgroundColor: peacockBlue.withValues(alpha: 0.55),
                  side: BorderSide(
                    color: canGoPrevious
                        ? antiqueGold
                        : antiqueGold.withValues(alpha: 0.25),
                  ),
                  minimumSize: const Size(0, 46),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: OutlinedButton.icon(
                onPressed: canGoNext ? onNext : null,
                icon: const Icon(Icons.arrow_forward, size: 17),
                label: const Text('Next'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: antiqueGold,
                  disabledForegroundColor: ivory.withValues(alpha: 0.30),
                  backgroundColor: peacockBlue.withValues(alpha: 0.55),
                  side: BorderSide(
                    color: canGoNext
                        ? antiqueGold
                        : antiqueGold.withValues(alpha: 0.25),
                  ),
                  minimumSize: const Size(0, 46),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
