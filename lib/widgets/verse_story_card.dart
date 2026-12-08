import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';

import '../theme/app_theme.dart';

class VerseStoryCard extends StatelessWidget {
  final String title;
  final String story;
  final String lesson;

  const VerseStoryCard({
    super.key,
    required this.title,
    required this.story,
    required this.lesson,
  });

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final cardColor = isDark
        ? AppTheme.peacockBlue.withValues(alpha: 0.96)
        : AppTheme.lightCard;
    final headingColor = isDark ? AppTheme.warmGold : AppTheme.deepTeal;
    final contentColor = isDark ? AppTheme.ivory : AppTheme.deepTeal;
    final accentColor = isDark ? AppTheme.antiqueGold : AppTheme.deepTeal;
    final borderColor = isDark
        ? AppTheme.antiqueGold.withValues(alpha: 0.48)
        : AppTheme.antiqueGold.withValues(alpha: 0.55);

    return Card(
      color: cardColor,
      elevation: 3,
      shadowColor: Colors.black26,
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: borderColor, width: 0.9),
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
          leading: Icon(Icons.auto_stories, color: accentColor, size: 27),
          title: Text(
            title.isEmpty ? strings.shortStory : title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: headingColor,
            ),
          ),
          subtitle: Text(
            strings.tapToRead,
            style: TextStyle(
              color: contentColor.withValues(alpha: 0.72),
              fontSize: 13,
            ),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
          children: [
            Divider(color: accentColor.withValues(alpha: 0.35)),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                story,
                style: TextStyle(
                  fontSize: 17,
                  height: 1.7,
                  color: contentColor,
                ),
              ),
            ),
            if (lesson.trim().isNotEmpty) ...[
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.40),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.spa_outlined, color: headingColor, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          strings.lesson,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: headingColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      lesson,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        fontWeight: FontWeight.w500,
                        color: contentColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
