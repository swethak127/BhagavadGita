import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Privacy Policy")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Privacy Policy",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Bhagavad Gita App • Version 1.0.0",
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 24),

            _section(
              "Introduction",
              "This Privacy Policy explains how the Bhagavad Gita "
                  "app handles information when you use the application.",
            ),

            _section(
              "Information We Collect",
              "The app is designed to provide access to Bhagavad Gita "
                  "content, search functionality, bookmarks and reading "
                  "preferences. The app does not require you to create an "
                  "account or provide personal information to use its core "
                  "features.",
            ),

            _section(
              "Bookmarks and Settings",
              "Bookmarks and certain app preferences, such as font size "
                  "and theme settings, may be stored locally on your device. "
                  "This information is used only to provide the corresponding "
                  "app functionality.",
            ),

            _section(
              "Sharing",
              "When you choose to share a verse or share the app, the "
                  "content is passed to the sharing functionality provided "
                  "by your device and operating system.",
            ),

            _section(
              "Third-Party Services",
              "The app may use third-party Flutter packages and platform "
                  "services to provide features such as sharing and local "
                  "storage. These services may have their own privacy "
                  "policies.",
            ),

            _section(
              "Data Security",
              "We aim to keep app data limited to what is necessary for "
                  "the application's functionality. Local preferences and "
                  "bookmarks remain on your device unless you choose to "
                  "share information using another application.",
            ),

            _section(
              "Children's Privacy",
              "The app does not intentionally collect personal information "
                  "from children or other users.",
            ),

            _section(
              "Changes to This Policy",
              "This Privacy Policy may be updated when the app's features "
                  "or data practices change. Any updated version will be "
                  "made available within the application.",
            ),

            _section(
              "Contact",
              "If you have questions about this Privacy Policy or the app, "
                  "please use the contact information provided with the app "
                  "or its distribution listing.",
            ),

            const SizedBox(height: 24),

            Center(
              child: Text(
                "Last updated: September 2026",
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _section(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(fontSize: 15, height: 1.6)),
        ],
      ),
    );
  }
}
