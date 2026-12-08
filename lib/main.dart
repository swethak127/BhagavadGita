import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'firebase_options.dart';
import 'l10n/app_strings.dart';
import 'theme/app_theme.dart';
import 'theme/theme_provider.dart';
import 'theme/language_provider.dart';
import 'features/home/home_screen.dart';
import 'features/verses/verse_detail_screen.dart';
import 'services/daily_verse_service.dart';
import 'services/notification_service.dart';

/// Handles FCM messages received while the app is in the background.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  debugPrint('Background FCM message received: ${message.messageId}');
  debugPrint('Background message data: ${message.data}');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final navigatorKey = GlobalKey<NavigatorState>();
  var openDailyVerseAfterLaunch = false;
  var dailyVerseRouteActive = false;

  Future<void> openDailyVerse() async {
    final navigator = navigatorKey.currentState;
    if (navigator == null) {
      openDailyVerseAfterLaunch = true;
      return;
    }
    if (dailyVerseRouteActive) return;

    dailyVerseRouteActive = true;
    try {
      final verse = await DailyVerseService().getDailyVerse();
      if (!navigator.mounted) return;

      await navigator.push<void>(
        MaterialPageRoute<void>(
          builder: (_) => VerseDetailScreen(verses: [verse], initialIndex: 0),
        ),
      );
    } catch (error) {
      debugPrint('Could not open the daily verse from a reminder: $error');
    } finally {
      dailyVerseRouteActive = false;
    }
  }

  final isMobilePlatform =
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  if (isMobilePlatform) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // Register the background message handler.
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // Initialise Firebase Cloud Messaging.
    try {
      await initializeFirebaseMessaging();
    } catch (error) {
      debugPrint('FCM initialization error: $error');
    }

    // Initialise existing local notifications.
    try {
      await NotificationService.initialize(
        onDailyReminderTap: () => unawaited(openDailyVerse()),
      );

      if (await NotificationService.wasLaunchedByDailyReminder()) {
        openDailyVerseAfterLaunch = true;
      }
    } catch (error) {
      debugPrint('Notification initialization error: $error');
    }

    try {
      final prefs = await SharedPreferences.getInstance();

      final notificationsEnabled = prefs.getBool('daily_notifications') ?? true;

      final savedTime = prefs.getString('daily_notification_time') ?? '08:00';

      if (notificationsEnabled) {
        final timeParts = savedTime.split(':');

        if (timeParts.length == 2) {
          final hour = int.tryParse(timeParts[0]);
          final minute = int.tryParse(timeParts[1]);

          if (hour != null &&
              minute != null &&
              hour >= 0 &&
              hour <= 23 &&
              minute >= 0 &&
              minute <= 59) {
            await NotificationService.scheduleDailyNotification(
              hour: hour,
              minute: minute,
            );
          }
        }
      }
    } catch (error) {
      debugPrint('Notification startup error: $error');
    }
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: GitaApp(navigatorKey: navigatorKey),
    ),
  );

  if (openDailyVerseAfterLaunch) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(openDailyVerse());
    });
  }
}

/// Requests permission, retrieves the FCM token and registers message listeners.
Future<void> initializeFirebaseMessaging() async {
  final messaging = FirebaseMessaging.instance;

  final settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  debugPrint('FCM notification permission: ${settings.authorizationStatus}');

  // Allow notification presentation while the app is in the foreground.
  await messaging.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );

  // Retrieve this device's FCM token.
  final token = await messaging.getToken();

  if (token != null) {
    debugPrint('======================================');
    debugPrint('FCM DEVICE TOKEN:');
    debugPrint(token);
    debugPrint('======================================');
  } else {
    debugPrint('FCM token is not available yet.');
  }

  // Listen for token changes.
  FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
    debugPrint('FCM token refreshed: $newToken');
  });

  // Handle messages received while the app is open.
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    debugPrint('Foreground FCM message received.');

    debugPrint('Title: ${message.notification?.title}');
    debugPrint('Body: ${message.notification?.body}');
    debugPrint('Data: ${message.data}');
  });

  // Handle a notification tapped while the app was in the background.
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    debugPrint('FCM notification opened from background.');
    debugPrint('Message data: ${message.data}');
  });

  // Handle a notification tapped when the app was terminated.
  final initialMessage = await messaging.getInitialMessage();

  if (initialMessage != null) {
    debugPrint('App opened from terminated state by FCM notification.');
    debugPrint('Message data: ${initialMessage.data}');
  }
}

class GitaApp extends StatelessWidget {
  const GitaApp({super.key, this.navigatorKey});

  final GlobalKey<NavigatorState>? navigatorKey;

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    final strings = AppStrings.of(context);

    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      title: strings.appTitle,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: theme.darkMode ? ThemeMode.dark : ThemeMode.light,
      // Flutter's built-in controls do not provide Sanskrit translations.
      locale: Locale(strings.language == 'sa' ? 'hi' : strings.language),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('en'), Locale('te'), Locale('hi')],
      home: const HomeScreen(),
    );
  }
}
