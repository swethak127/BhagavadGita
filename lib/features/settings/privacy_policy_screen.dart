import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(strings.privacyPolicy)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              strings.privacyPolicy,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "${strings.appTitle} • ${strings.version('1.0.0')}",
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 24),

            _section(strings.introduction, strings.privacyIntro),

            _section(strings.privacyCollectHeading, strings.privacyCollect),

            _section(strings.privacyBookmarksHeading, strings.privacyBookmarks),

            _section(strings.privacySharingHeading, strings.privacySharing),

            _section(
              strings.privacyThirdPartyHeading,
              strings.privacyThirdParty,
            ),

            _section(strings.privacySecurityHeading, strings.privacySecurity),

            _section(strings.privacyChildrenHeading, strings.privacyChildren),

            _section(strings.privacyChangesHeading, strings.privacyChanges),

            _section(strings.privacyContactHeading, strings.privacyContact),

            const SizedBox(height: 24),

            Center(
              child: Text(
                strings.privacyUpdated,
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
