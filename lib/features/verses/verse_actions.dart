import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';

import '../../theme/app_theme.dart';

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

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      children: [
        // Share and Explain buttons
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: onShare,
                icon: const Icon(Icons.share, size: 18),
                label: Text(strings.share),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? AppTheme.ivory : colors.surface,
                  foregroundColor: isDark
                      ? AppTheme.peacockBlue
                      : colors.primary,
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
                label: Text(strings.explain),
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: isDark
                      ? AppTheme.peacockBlue
                      : colors.onPrimary,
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
                label: Text(strings.previous),
                style: OutlinedButton.styleFrom(
                  foregroundColor: colors.primary,
                  disabledForegroundColor: theme.gitaBody.withValues(
                    alpha: 0.30,
                  ),
                  backgroundColor: colors.surface.withValues(alpha: 0.55),
                  side: BorderSide(
                    color: canGoPrevious
                        ? colors.primary
                        : colors.primary.withValues(alpha: 0.25),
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
                label: Text(strings.next),
                style: OutlinedButton.styleFrom(
                  foregroundColor: colors.primary,
                  disabledForegroundColor: theme.gitaBody.withValues(
                    alpha: 0.30,
                  ),
                  backgroundColor: colors.surface.withValues(alpha: 0.55),
                  side: BorderSide(
                    color: canGoNext
                        ? colors.primary
                        : colors.primary.withValues(alpha: 0.25),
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
