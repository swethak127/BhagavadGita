import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme.dart';

class VerseExpandableCard extends StatefulWidget {
  final String title;
  final String content;
  final IconData icon;

  const VerseExpandableCard({
    super.key,
    required this.title,
    required this.content,
    required this.icon,
  });

  @override
  State<VerseExpandableCard> createState() => _VerseExpandableCardState();
}

class _VerseExpandableCardState extends State<VerseExpandableCard> {
  static const String fontSizeKey = 'font_size';

  ThemeData get _theme => Theme.of(context);
  ColorScheme get _colors => _theme.colorScheme;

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
    if (widget.content.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      color: _colors.surface.withValues(alpha: 0.94),
      elevation: 3,
      shadowColor: Colors.black38,
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: _colors.primary.withValues(alpha: 0.42), width: 0.8),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: _colors.primary.withValues(alpha: 0.25),
          splashColor: _colors.primary.withValues(alpha: 0.08),
          highlightColor: _colors.primary.withValues(alpha: 0.05),
        ),
        child: ExpansionTile(
          initiallyExpanded: false,
          iconColor: _colors.primary,
          collapsedIconColor: _colors.primary,
          leading: Icon(widget.icon, color: _colors.primary),
          title: Text(
            widget.title,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: _theme.gitaHeading,
            ),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
          children: [
            Divider(color: _colors.primary.withValues(alpha: 0.35)),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.content,
                style: TextStyle(fontSize: fontSize, height: 1.6, color: _theme.gitaBody),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
