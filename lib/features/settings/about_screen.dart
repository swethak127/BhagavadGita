import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.menu_book, size: 80),
            const SizedBox(height: 16),
            const Text(
              "Bhagavad Gita",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              "Version 1.0.0",
              style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 24),
            const Text(
              "A simple and peaceful way to explore the "
              "Bhagavad Gita, read its verses, reflect on "
              "their meanings, and apply their teachings "
              "to everyday life.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 28),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Features",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            _buildFeature(
              Icons.menu_book,
              "Explore all 18 chapters and 700 verses",
            ),
            _buildFeature(
              Icons.search,
              "Search verses, teachings and keywords",
            ),
            _buildFeature(
              Icons.bookmark,
              "Save and revisit your favourite verses",
            ),
            _buildFeature(Icons.share, "Share verses with others"),
            _buildFeature(Icons.dark_mode, "Light and dark reading modes"),
            const SizedBox(height: 28),
            Text(
              "Made for reading, reflection and learning.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildFeature(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 24),
          const SizedBox(width: 16),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}
