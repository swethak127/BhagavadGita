import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_strings.dart';
import '../theme/language_provider.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static const _dailyReminderId = 1001;
  static bool _initialized = false;

  static Future<bool> wasLaunchedByDailyReminder() async {
    final details = await _notifications.getNotificationAppLaunchDetails();
    return details?.didNotificationLaunchApp == true &&
        details?.notificationResponse?.id == _dailyReminderId;
  }

  static Future<void> initialize({VoidCallback? onDailyReminderTap}) async {
    if (kIsWeb || _initialized) return;

    tz.initializeTimeZones();

    try {
      final timezoneInfo = await FlutterTimezone.getLocalTimezone();

      tz.setLocalLocation(tz.getLocation(timezoneInfo.identifier));

      const androidSettings = AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      );

      const darwinSettings = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );

      const settings = InitializationSettings(
        android: androidSettings,
        iOS: darwinSettings,
        macOS: darwinSettings,
      );

      await _notifications.initialize(
        settings,
        onDidReceiveNotificationResponse: (response) {
          if (response.id == _dailyReminderId) {
            onDailyReminderTap?.call();
          }
        },
      );

      _initialized = true;

      debugPrint(
        'Notifications initialized. Timezone: ${timezoneInfo.identifier}',
      );
    } catch (error) {
      debugPrint('Notification initialization failed: $error');
      rethrow;
    }
  }

  static Future<void> requestPermissions() async {
    if (kIsWeb) return;

    try {
      await _notifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();

      await _notifications
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, badge: true, sound: true);

      await _notifications
          .resolvePlatformSpecificImplementation<
            MacOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, badge: true, sound: true);
    } catch (error) {
      debugPrint('Notification permission request failed: $error');
      rethrow;
    }
  }

  static Future<void> scheduleDailyNotification({
    int hour = 8,
    int minute = 0,
  }) async {
    if (kIsWeb) return;

    try {
      if (!_initialized) {
        await initialize();
      }

      if (hour < 0 || hour > 23 || minute < 0 || minute > 59) {
        throw ArgumentError('Invalid notification time.');
      }

      final prefs = await SharedPreferences.getInstance();
      final strings = AppStrings(
        LanguageProvider.codeFor(prefs.getString(LanguageProvider.languageKey)),
      );

      await _notifications.cancel(_dailyReminderId);

      await _notifications.zonedSchedule(
        _dailyReminderId,
        strings.appTitle,
        strings.reminderBody,
        _nextInstanceOfTime(hour, minute),
        NotificationDetails(
          android: AndroidNotificationDetails(
            'daily_verse_channel',
            strings.dailyVerse,
            channelDescription: strings.reminderChannelDescription,
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: const DarwinNotificationDetails(),
          macOS: const DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );

      debugPrint('Daily notification scheduled at $hour:$minute');
    } catch (error) {
      debugPrint('Could not schedule notification: $error');
      rethrow;
    }
  }

  static Future<void> cancelDailyNotification() async {
    if (kIsWeb) return;

    try {
      await _notifications.cancel(_dailyReminderId);
    } catch (error) {
      debugPrint('Could not cancel notification: $error');
      rethrow;
    }
  }

  static tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);

    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    return scheduled;
  }
}
