import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../theme/app_theme.dart';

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

  ThemeData get _theme => Theme.of(context);
  ColorScheme get _colors => _theme.colorScheme;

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
      helpText: AppStrings.read(context).chooseVerseDeliveryTime,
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
            AppStrings.read(
              context,
            ).reminderUpdated(selectedTime.format(context)),
          ),
        ),
      );
    } catch (error) {
      debugPrint('Could not update notification time: $error');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.read(context).reminderUpdateError)),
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
            AppStrings.read(context).notificationsCouldNotBeConfigured,
          ),
        ),
      );
    }
  }

  Future<void> changeLanguage(String? language) async {
    if (language == null) return;

    final provider = context.read<LanguageProvider>();
    if (provider.language == language) return;
    await provider.setLanguage(language);

    if (!mounted || !notifications) return;
    final platform = Theme.of(context).platform;
    if (kIsWeb ||
        (platform != TargetPlatform.android &&
            platform != TargetPlatform.iOS)) {
      return;
    }

    final parts = notificationTime.split(':');
    final hour = parts.isNotEmpty ? int.tryParse(parts[0]) : null;
    final minute = parts.length == 2 ? int.tryParse(parts[1]) : null;
    if (hour == null || minute == null) return;

    try {
      await NotificationService.scheduleDailyNotification(
        hour: hour,
        minute: minute,
      );
    } catch (error) {
      debugPrint('Could not refresh reminder language: $error');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppStrings.read(context).notificationsCouldNotBeConfigured,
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
        SnackBar(content: Text(AppStrings.read(context).appStoreError)),
      );
    }
  }

  Future<void> shareApp() async {
    await SharePlus.instance.share(
      ShareParams(text: AppStrings.read(context).shareAppMessage),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      backgroundColor: _theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: _colors.surface,
        foregroundColor: _colors.primary,
        elevation: 0,
        centerTitle: true,
        title: Text(
          strings.settings,
          style: TextStyle(
            color: _colors.primary,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/home_hero.png', fit: BoxFit.cover),
          Container(
            color: _theme.scaffoldBackgroundColor.withValues(alpha: 0.89),
          ),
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
    final strings = AppStrings.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _colors.surface.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _colors.primary.withValues(alpha: 0.60)),
      ),
      child: Row(
        children: [
          Icon(Icons.settings_outlined, color: _colors.primary, size: 34),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.personalise,
                  style: TextStyle(
                    color: _theme.gitaHeading,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  strings.personaliseDescription,
                  style: TextStyle(
                    color: _theme.gitaBody,
                    fontSize: 13,
                    height: 1.4,
                  ),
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
        style: TextStyle(
          color: _theme.gitaHeading,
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
        color: _colors.surface.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _colors.primary.withValues(alpha: 0.42)),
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
                secondary: Icon(
                  Icons.dark_mode_outlined,
                  color: _colors.primary,
                ),
                title: Text(
                  strings.darkMode,
                  style: TextStyle(
                    color: _theme.gitaHeading,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  theme.darkMode
                      ? strings.darkThemeEnabled
                      : strings.useLightTheme,
                  style: TextStyle(
                    color: _theme.gitaBody.withValues(alpha: 0.75),
                    fontSize: 12,
                  ),
                ),
                value: theme.darkMode,
                activeThumbColor: _colors.primary,
                activeTrackColor: _colors.primary.withValues(alpha: 0.40),
                inactiveThumbColor: _theme.gitaBody,
                inactiveTrackColor: _theme.gitaBody.withValues(alpha: 0.20),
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
              Icon(Icons.text_fields, color: _colors.primary),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  strings.fontSize,
                  style: TextStyle(
                    color: _theme.gitaHeading,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '${fontSize.round()} ${strings.px}',
                style: TextStyle(
                  color: _colors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            strings.adjustReadingTextSize,
            style: TextStyle(
              color: _theme.gitaBody.withValues(alpha: 0.75),
              fontSize: 12,
            ),
          ),
          Slider(
            value: fontSize,
            min: 14,
            max: 30,
            divisions: 8,
            label: fontSize.round().toString(),
            activeColor: _colors.primary,
            inactiveColor: _theme.gitaBody.withValues(alpha: 0.20),
            thumbColor: _theme.gitaHeading,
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
              Text('A', style: TextStyle(color: _theme.gitaBody, fontSize: 12)),
              Text(
                'A',
                style: TextStyle(
                  color: _theme.gitaHeading,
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
            leading: Icon(Icons.language_outlined, color: _colors.primary),
            title: Text(
              strings.languageLabel,
              style: TextStyle(
                color: _theme.gitaHeading,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              strings.choosePreferredLanguage,
              style: TextStyle(
                color: _theme.gitaBody.withValues(alpha: 0.70),
                fontSize: 12,
              ),
            ),
            trailing: Consumer<LanguageProvider>(
              builder: (context, languageProvider, child) {
                return DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: languageProvider.language,
                    dropdownColor: _colors.surface,
                    iconEnabledColor: _colors.primary,
                    style: TextStyle(color: _theme.gitaHeading, fontSize: 13),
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
                    onChanged: changeLanguage,
                  ),
                );
              },
            ),
          ),

          _buildDivider(),

          SwitchListTile(
            secondary: Icon(
              Icons.notifications_outlined,
              color: _colors.primary,
            ),
            title: Text(
              strings.dailyVerseNotification,
              style: TextStyle(
                color: _theme.gitaHeading,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              notifications
                  ? strings.dailyVerseRemindersEnabled
                  : strings.dailyVerseRemindersDisabled,
              style: TextStyle(
                color: _theme.gitaBody.withValues(alpha: 0.70),
                fontSize: 12,
              ),
            ),
            value: notifications,
            activeThumbColor: _colors.primary,
            activeTrackColor: _colors.primary.withValues(alpha: 0.40),
            inactiveThumbColor: _theme.gitaBody,
            inactiveTrackColor: _theme.gitaBody.withValues(alpha: 0.20),
            onChanged: toggleNotifications,
          ),

          _buildDivider(),

          ListTile(
            leading: Icon(Icons.access_time_outlined, color: _colors.primary),
            title: Text(
              strings.deliveryTime,
              style: TextStyle(
                color: _theme.gitaHeading,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              strings.reminderAt(selectedTime.format(context)),
              style: TextStyle(
                color: _theme.gitaBody.withValues(alpha: 0.70),
                fontSize: 12,
              ),
            ),
            trailing: Icon(Icons.chevron_right, color: _colors.primary),
            enabled: notifications,
            onTap: notifications ? chooseNotificationTime : null,
          ),
        ],
      ),
    );
  }

  Widget _buildAppCard(BuildContext context) {
    final strings = AppStrings.of(context);
    return _buildSettingsCard(
      child: Column(
        children: [
          _buildNavigationTile(
            icon: Icons.share_outlined,
            title: strings.shareApp,
            subtitle: strings.shareAppHint,
            onTap: shareApp,
          ),
          _buildDivider(),
          _buildNavigationTile(
            icon: Icons.star_outline,
            title: strings.rateApp,
            subtitle: strings.rateAppHint,
            onTap: rateApp,
          ),
          _buildDivider(),
          _buildNavigationTile(
            icon: Icons.privacy_tip_outlined,
            title: strings.privacyPolicy,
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
            title: strings.about,
            subtitle: strings.version('1.0.0'),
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
      leading: Icon(icon, color: _colors.primary),
      title: Text(
        title,
        style: TextStyle(
          color: _theme.gitaHeading,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle,
              style: TextStyle(
                color: _theme.gitaBody.withValues(alpha: 0.70),
                fontSize: 12,
              ),
            ),
      trailing: Icon(Icons.chevron_right, color: _colors.primary),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      indent: 16,
      endIndent: 16,
      color: _colors.primary.withValues(alpha: 0.20),
    );
  }
}
