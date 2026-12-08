import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../services/notification_service.dart';
import '../../theme/theme_provider.dart';
import '../../theme/language_provider.dart';
import '../../l10n/app_strings.dart';

import 'about_screen.dart';
import 'privacy_policy_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const String fontSizeKey = 'font_size';
  static const String notificationsKey = 'daily_notifications';
  static const String notificationTimeKey = 'daily_notification_time';

  static const Color peacockBlue = Color(0xFF062D35);
  static const Color gold = Color(0xFFD9B45B);
  static const Color warmGold = Color(0xFFFFE6A3);
  static const Color ivory = Color(0xFFFFF8E7);

  bool notifications = true;
  double fontSize = 18;
  String notificationTime = '08:00';

  @override
  void initState() {
    super.initState();
    loadSettings();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    final savedFontSize = prefs.getDouble(fontSizeKey);
    final savedNotifications = prefs.getBool(notificationsKey);
    final savedNotificationTime = prefs.getString(notificationTimeKey);

    if (!mounted) return;

    setState(() {
      if (savedFontSize != null) fontSize = savedFontSize;
      if (savedNotifications != null) notifications = savedNotifications;
      if (savedNotificationTime != null) {
        notificationTime = savedNotificationTime;
      }
    });
  }

  Future<void> saveFontSize(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(fontSizeKey, value);
  }

  Future<void> chooseNotificationTime() async {
    final parts = notificationTime.split(':');

    final initialTime = TimeOfDay(
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
    );

    final selectedTime = await showTimePicker(
      context: context,
      initialTime: initialTime,
      helpText: 'Select daily verse reminder time',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: peacockBlue,
              onPrimary: ivory,
              surface: ivory,
              onSurface: peacockBlue,
            ),
          ),
          child: child!,
        );
      },
    );

    if (selectedTime == null || !mounted) return;

    final hour = selectedTime.hour.toString().padLeft(2, '0');
    final minute = selectedTime.minute.toString().padLeft(2, '0');
    final newTime = '$hour:$minute';

    setState(() {
      notificationTime = newTime;
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(notificationTimeKey, newTime);

    if (!mounted) return;

    if (!notifications || Theme.of(context).platform == TargetPlatform.macOS) {
      return;
    }

    try {
      await NotificationService.scheduleDailyNotification(
        hour: selectedTime.hour,
        minute: selectedTime.minute,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Daily reminder updated to ${selectedTime.format(context)}',
          ),
        ),
      );
    } catch (error) {
      debugPrint('Could not update notification time: $error');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not update daily reminder time.')),
      );
    }
  }

  Future<void> toggleNotifications(bool value) async {
    setState(() {
      notifications = value;
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(notificationsKey, value);

    if (!mounted) return;

    if (Theme.of(context).platform == TargetPlatform.macOS) {
      return;
    }

    try {
      if (value) {
        await NotificationService.requestPermissions();

        final parts = notificationTime.split(':');

        await NotificationService.scheduleDailyNotification(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        );
      } else {
        await NotificationService.cancelDailyNotification();
      }
    } catch (error) {
      debugPrint('Notification setting failed: $error');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppStrings.of(context).notificationsCouldNotBeConfigured,
          ),
        ),
      );
    }
  }

  Future<void> rateApp() async {
    const androidUrl =
        'https://play.google.com/store/apps/details?id=YOUR_ANDROID_PACKAGE_ID';

    const iosUrl = 'https://apps.apple.com/app/idYOUR_APP_STORE_ID';

    final url = Theme.of(context).platform == TargetPlatform.iOS
        ? iosUrl
        : androidUrl;

    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('App store could not be opened.')),
      );
    }
  }

  Future<void> shareApp() async {
    await SharePlus.instance.share(
      ShareParams(
        text:
            'Bhagavad Gita App\n\n'
            'Explore the Bhagavad Gita, read verses, '
            'search teachings, and save your favourite verses.\n\n'
            'Bhagavad Gita',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      backgroundColor: peacockBlue,
      appBar: AppBar(
        backgroundColor: peacockBlue,
        foregroundColor: gold,
        elevation: 0,
        centerTitle: true,
        title: Text(
          strings.settings,
          style: const TextStyle(
            color: gold,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/home_hero.png', fit: BoxFit.cover),
          Container(color: peacockBlue.withValues(alpha: 0.89)),
          ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
            children: [
              _buildPageHeader(),
              const SizedBox(height: 24),

              _buildSectionTitle(strings.appearance),
              const SizedBox(height: 10),
              _buildAppearanceCard(context),

              const SizedBox(height: 22),

              _buildSectionTitle(strings.reading),
              const SizedBox(height: 10),
              _buildReadingCard(context),

              const SizedBox(height: 22),

              _buildSectionTitle(strings.app),
              const SizedBox(height: 10),
              _buildAppCard(context),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPageHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: peacockBlue.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: gold.withValues(alpha: 0.60)),
      ),
      child: const Row(
        children: [
          Icon(Icons.settings_outlined, color: gold, size: 34),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Personalise Your Experience',
                  style: TextStyle(
                    color: warmGold,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Make your Gita reading experience your own.',
                  style: TextStyle(color: ivory, fontSize: 13, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: warmGold,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.4,
        ),
      ),
    );
  }

  Widget _buildSettingsCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: peacockBlue.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: gold.withValues(alpha: 0.42)),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }

  Widget _buildAppearanceCard(BuildContext context) {
    final strings = AppStrings.of(context);

    return _buildSettingsCard(
      child: Column(
        children: [
          Consumer<ThemeProvider>(
            builder: (context, theme, child) {
              return SwitchListTile(
                secondary: const Icon(Icons.dark_mode_outlined, color: gold),
                title: Text(
                  strings.darkMode,
                  style: const TextStyle(
                    color: warmGold,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  theme.darkMode
                      ? strings.darkThemeEnabled
                      : strings.useLightTheme,
                  style: TextStyle(
                    color: ivory.withValues(alpha: 0.75),
                    fontSize: 12,
                  ),
                ),
                value: theme.darkMode,
                activeThumbColor: gold,
                activeTrackColor: gold.withValues(alpha: 0.40),
                inactiveThumbColor: ivory,
                inactiveTrackColor: ivory.withValues(alpha: 0.20),
                onChanged: theme.toggleTheme,
              );
            },
          ),
          _buildDivider(),
          _buildFontSizeTile(context),
        ],
      ),
    );
  }

  Widget _buildFontSizeTile(BuildContext context) {
    final strings = AppStrings.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.text_fields, color: gold),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  strings.fontSize,
                  style: const TextStyle(
                    color: warmGold,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '${fontSize.round()} ${strings.px}',
                style: const TextStyle(
                  color: gold,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            strings.adjustReadingTextSize,
            style: TextStyle(
              color: ivory.withValues(alpha: 0.75),
              fontSize: 12,
            ),
          ),
          Slider(
            value: fontSize,
            min: 14,
            max: 30,
            divisions: 8,
            label: fontSize.round().toString(),
            activeColor: gold,
            inactiveColor: ivory.withValues(alpha: 0.20),
            thumbColor: warmGold,
            onChanged: (value) {
              setState(() {
                fontSize = value;
              });
              saveFontSize(value);
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('A', style: TextStyle(color: ivory, fontSize: 12)),
              const Text(
                'A',
                style: TextStyle(
                  color: warmGold,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReadingCard(BuildContext context) {
    final strings = AppStrings.of(context);

    final parts = notificationTime.split(':');

    final selectedTime = TimeOfDay(
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
    );

    return _buildSettingsCard(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.language_outlined, color: gold),
            title: Text(
              strings.languageLabel,
              style: const TextStyle(
                color: warmGold,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              strings.choosePreferredLanguage,
              style: TextStyle(
                color: ivory.withValues(alpha: 0.70),
                fontSize: 12,
              ),
            ),
            trailing: Consumer<LanguageProvider>(
              builder: (context, languageProvider, child) {
                return DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: languageProvider.language,
                    dropdownColor: peacockBlue,
                    iconEnabledColor: gold,
                    style: const TextStyle(color: warmGold, fontSize: 13),
                    items: const [
                      DropdownMenuItem(
                        value: 'English',
                        child: Text('English'),
                      ),
                      DropdownMenuItem(value: 'Telugu', child: Text('తెలుగు')),
                      DropdownMenuItem(value: 'Hindi', child: Text('हिन्दी')),
                      DropdownMenuItem(
                        value: 'Sanskrit',
                        child: Text('संस्कृत'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      context.read<LanguageProvider>().setLanguage(value);
                    },
                  ),
                );
              },
            ),
          ),

          _buildDivider(),

          SwitchListTile(
            secondary: const Icon(Icons.notifications_outlined, color: gold),
            title: Text(
              strings.dailyVerseNotification,
              style: const TextStyle(
                color: warmGold,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              notifications
                  ? strings.dailyVerseRemindersEnabled
                  : strings.dailyVerseRemindersDisabled,
              style: TextStyle(
                color: ivory.withValues(alpha: 0.70),
                fontSize: 12,
              ),
            ),
            value: notifications,
            activeThumbColor: gold,
            activeTrackColor: gold.withValues(alpha: 0.40),
            inactiveThumbColor: ivory,
            inactiveTrackColor: ivory.withValues(alpha: 0.20),
            onChanged: toggleNotifications,
          ),

          _buildDivider(),

          ListTile(
            leading: const Icon(Icons.access_time_outlined, color: gold),
            title: const Text(
              'Daily reminder time',
              style: TextStyle(color: warmGold, fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              'Receive your daily verse at ${selectedTime.format(context)}',
              style: TextStyle(
                color: ivory.withValues(alpha: 0.70),
                fontSize: 12,
              ),
            ),
            trailing: const Icon(Icons.chevron_right, color: gold),
            enabled: notifications,
            onTap: notifications ? chooseNotificationTime : null,
          ),
        ],
      ),
    );
  }

  Widget _buildAppCard(BuildContext context) {
    return _buildSettingsCard(
      child: Column(
        children: [
          _buildNavigationTile(
            icon: Icons.share_outlined,
            title: 'Share App',
            subtitle: 'Share Bhagavad Gita with others',
            onTap: shareApp,
          ),
          _buildDivider(),
          _buildNavigationTile(
            icon: Icons.star_outline,
            title: 'Rate App',
            subtitle: 'Rate your experience',
            onTap: rateApp,
          ),
          _buildDivider(),
          _buildNavigationTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen()),
              );
            },
          ),
          _buildDivider(),
          _buildNavigationTile(
            icon: Icons.info_outline,
            title: 'About',
            subtitle: 'Bhagavad Gita v1.0',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationTile({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: gold),
      title: Text(
        title,
        style: const TextStyle(color: warmGold, fontWeight: FontWeight.w600),
      ),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle,
              style: TextStyle(
                color: ivory.withValues(alpha: 0.70),
                fontSize: 12,
              ),
            ),
      trailing: const Icon(Icons.chevron_right, color: gold),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      indent: 16,
      endIndent: 16,
      color: gold.withValues(alpha: 0.20),
    );
  }
}
