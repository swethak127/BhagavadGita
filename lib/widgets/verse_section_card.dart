import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

class VerseSectionCard extends StatefulWidget {
  final String title;
  final String content;
  final bool centerText;

  const VerseSectionCard({
    super.key,
    required this.title,
    required this.content,
    this.centerText = false,
  });

  @override
  State<VerseSectionCard> createState() => _VerseSectionCardState();
}

class _VerseSectionCardState extends State<VerseSectionCard> {
  static const String fontSizeKey = 'font_size';

  double fontSize = 18;

  @override
  void initState() {
    super.initState();
    loadFontSize();
  }

  Future<void> loadFontSize() async {
    final prefs = await SharedPreferences.getInstance();
    final savedFontSize = prefs.getDouble(fontSizeKey);

    if (!mounted) return;

    if (savedFontSize != null) {
      setState(() {
        fontSize = savedFontSize;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final cardColor = isDark
        ? AppTheme.peacockBlue.withValues(alpha: 0.94)
        : AppTheme.lightCard;
    final headingColor = isDark ? AppTheme.warmGold : AppTheme.deepTeal;
    final contentColor = isDark ? AppTheme.ivory : AppTheme.deepTeal;
    final borderColor = isDark
        ? AppTheme.antiqueGold.withValues(alpha: 0.42)
        : AppTheme.antiqueGold.withValues(alpha: 0.55);
    final dividerColor = isDark ? AppTheme.antiqueGold : AppTheme.deepTeal;

    final contentFontSize = widget.centerText ? fontSize + 4 : fontSize;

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
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: headingColor,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 12),
            Divider(
              color: dividerColor.withValues(alpha: 0.35),
              thickness: 0.8,
              height: 1,
            ),
            const SizedBox(height: 16),
            Text(
              widget.content,
              textAlign: widget.centerText ? TextAlign.center : TextAlign.start,
              style: TextStyle(
                fontSize: contentFontSize,
                height: widget.centerText ? 1.9 : 1.65,
                color: contentColor,
                fontWeight: widget.centerText
                    ? FontWeight.w500
                    : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
