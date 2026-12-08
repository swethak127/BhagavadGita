import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';

import '../theme/app_theme.dart';

class WordMeaningCard extends StatelessWidget {
  final Map<String, dynamic> wordMeaning;

  const WordMeaningCard({super.key, required this.wordMeaning});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    if (wordMeaning.isEmpty) {
      return const SizedBox.shrink();
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    final cardColor = isDark
        ? AppTheme.peacockBlue.withValues(alpha: 0.94)
        : AppTheme.lightCard;
    final headingColor = isDark ? AppTheme.warmGold : AppTheme.deepTeal;
    final contentColor = isDark ? AppTheme.ivory : AppTheme.deepTeal;
    final accentColor = isDark ? AppTheme.antiqueGold : AppTheme.deepTeal;
    final borderColor = isDark
        ? AppTheme.antiqueGold.withValues(alpha: 0.42)
        : AppTheme.antiqueGold.withValues(alpha: 0.55);

    return Card(
      color: cardColor,
      elevation: 3,
      shadowColor: Colors.black26,
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: borderColor, width: 0.8),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: accentColor.withValues(alpha: 0.25),
          splashColor: accentColor.withValues(alpha: 0.08),
          highlightColor: accentColor.withValues(alpha: 0.05),
        ),
        child: ExpansionTile(
          initiallyExpanded: false,
          iconColor: accentColor,
          collapsedIconColor: accentColor,
          leading: Icon(Icons.menu_book_outlined, color: accentColor),
          title: Text(
            strings.wordMeaning,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: headingColor,
            ),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
          children: [
            Divider(color: accentColor.withValues(alpha: 0.35)),
            const SizedBox(height: 8),
            ...wordMeaning.entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        entry.key,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: headingColor,
                          height: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 3,
                      child: Text(
                        entry.value.toString(),
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: contentColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
