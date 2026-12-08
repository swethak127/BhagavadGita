import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

import '../l10n/app_strings.dart';

class VerseHeader extends StatelessWidget {
  final int chapter;
  final int verse;

  const VerseHeader({super.key, required this.chapter, required this.verse});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final headingColor = isDark ? AppTheme.antiqueGold : AppTheme.deepTeal;
    final subtitleColor = isDark
        ? AppTheme.ivory
        : AppTheme.deepTeal.withValues(alpha: 0.70);

    return Column(
      children: [
        Text(
          strings.chapter(chapter),
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: headingColor,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          strings.verse(verse),
          style: TextStyle(
            fontSize: 18,
            color: subtitleColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          strings.appTitle,
          style: TextStyle(
            fontSize: 14,
            color: subtitleColor.withValues(alpha: 0.75),
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 12),
        Divider(
          color: isDark
              ? AppTheme.antiqueGold.withValues(alpha: 0.35)
              : AppTheme.deepTeal.withValues(alpha: 0.20),
        ),
      ],
    );
  }
}
