import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

  static const Color peacockBlue = Color(0xFF062D35);
  static const Color gold = Color(0xFFD9B45B);
  static const Color warmGold = Color(0xFFFFE6A3);
  static const Color ivory = Color(0xFFFFF8E7);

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
      color: peacockBlue.withValues(alpha: 0.94),
      elevation: 3,
      shadowColor: Colors.black38,
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: gold.withValues(alpha: 0.42), width: 0.8),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: gold.withValues(alpha: 0.25),
          splashColor: gold.withValues(alpha: 0.08),
          highlightColor: gold.withValues(alpha: 0.05),
        ),
        child: ExpansionTile(
          initiallyExpanded: false,
          iconColor: gold,
          collapsedIconColor: gold,
          leading: Icon(widget.icon, color: gold),
          title: Text(
            widget.title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: warmGold,
            ),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
          children: [
            Divider(color: gold.withValues(alpha: 0.35)),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.content,
                style: TextStyle(fontSize: fontSize, height: 1.6, color: ivory),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
