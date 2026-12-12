import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  static const int dailyReminderNotificationId = 1001;
  static const String channelId = 'lto_daily_study_channel';
  static const String channelName = 'Daily Study Reminder';
  static const String channelDescription =
      'Daily notifications to remind you to review LTO exam questions.';

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  /// Initializes timezone data, notification channels, and platform settings.
  Future<void> init() async {
    if (_isInitialized) return;

    try {
      tz.initializeTimeZones();
    } catch (e) {
      debugPrint('NotificationService: Failed to initialize timezones: $e');
    }

    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    try {
      await _notificationsPlugin.initialize(settings: initSettings);

      // Create high-visibility Android notification channel
      final androidImplementation = _notificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();

      if (androidImplementation != null) {
        const channel = AndroidNotificationChannel(
          channelId,
          channelName,
          description: channelDescription,
          importance: Importance.defaultImportance,
        );
        await androidImplementation.createNotificationChannel(channel);
      }
      _isInitialized = true;
    } catch (e) {
      debugPrint('NotificationService: Initialization error: $e');
    }
  }

  /// Requests notification permissions on Android 13+ (API level 33+).
  Future<bool> requestPermission() async {
    try {
      final androidImplementation = _notificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();

      if (androidImplementation != null) {
        final granted =
            await androidImplementation.requestNotificationsPermission();
        return granted ?? false;
      }
      return true;
    } catch (e) {
      debugPrint('NotificationService: requestPermission error: $e');
      return false;
    }
  }

  /// Extra one-shot reminder ids used after [dailyReminderNotificationId].
  static const int reminderDays = 3;
  static const String _usualMinuteKey = 'reminder_usual_minute_of_day';
  static const String _langKey = 'app_language_code';

  /// Earliest and latest time of day a reminder may fire (8:00 AM - 9:00 PM).
  static const int _earliestMinute = 8 * 60;
  static const int _latestMinute = 21 * 60;
  static const int _defaultMinute = 19 * 60;

  /// Learns the user's usual study time from when they open the app.
  ///
  /// Keeps a smoothed minute-of-day, clamped to 8 AM - 9 PM so a late-night
  /// session never produces a late-night reminder. Returns the new value.
  static int learnUsualMinute(int? previous, DateTime openedAt) {
    var now = openedAt.hour * 60 + openedAt.minute;
    if (now < _earliestMinute) now = _earliestMinute;
    if (now > _latestMinute) now = _latestMinute;
    if (previous == null) return now;
    return ((previous * 2 + now) / 3).round();
  }

  /// Schedules study reminders that follow the user's own habits instead of
  /// a fixed 7 PM.
  ///
  /// * The time is the user's usual study time (learned from app opens).
  /// * Nothing fires today, because the user just opened the app.
  /// * It schedules one reminder for each of the next [reminderDays] days,
  ///   then stops, so an inactive user is not nagged forever. Every app open
  ///   cancels and reschedules them.
  /// * The text is in the user's language and changes from day to day.
  ///
  /// Each reminder is a one-shot at an absolute instant (computed from the
  /// device's local clock), so it fires at the right local time even though
  /// the timezone package's `tz.local` is UTC by default.
  Future<void> scheduleDailyReminder({bool recordOpen = true}) async {
    if (!_isInitialized) {
      await init();
    }

    try {
      await cancelDailyReminder();

      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();
      var usual = prefs.getInt(_usualMinuteKey);
      if (recordOpen) {
        usual = learnUsualMinute(usual, now);
        await prefs.setInt(_usualMinuteKey, usual);
      }
      usual ??= _defaultMinute;
      final fil = prefs.getString(_langKey) == 'fil';

      const androidDetails = AndroidNotificationDetails(
        channelId,
        channelName,
        channelDescription: channelDescription,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
      );
      const notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: DarwinNotificationDetails(),
      );

      for (var day = 1; day <= reminderDays; day++) {
        final local = DateTime(
            now.year, now.month, now.day + day, usual ~/ 60, usual % 60);
        final message = reminderMessage(day, fil);
        await _notificationsPlugin.zonedSchedule(
          id: dailyReminderNotificationId + day - 1,
          title: message.$1,
          body: message.$2,
          scheduledDate: tz.TZDateTime.from(local.toUtc(), tz.UTC),
          notificationDetails: notificationDetails,
          androidScheduleMode: AndroidScheduleMode.inexact,
        );
      }
      debugPrint('NotificationService: Scheduled $reminderDays reminders at '
          '${usual ~/ 60}:${(usual % 60).toString().padLeft(2, '0')}');
    } catch (e) {
      debugPrint('NotificationService: Failed to schedule daily reminder: $e');
    }
  }

  /// Title and body for the reminder [day] days after the last app open.
  static (String, String) reminderMessage(int day, bool fil) {
    switch (day) {
      case 1:
        return fil
            ? ('Oras na para mag-review! 🚗', 'Ituloy ang streak mo: 5 minutong practice para sa LTO exam.')
            : ('Time to practice! 🚗', 'Keep your streak going with a quick 5-minute LTO review.');
      case 2:
        return fil
            ? ('Handa ka na ba sa LTO exam? 📝', 'Subukan ang isang mabilisang mock exam ngayon.')
            : ('Ready for your LTO exam? 📝', 'Try a quick mock exam today and see your score.');
      default:
        return fil
            ? ('Na-miss ka namin! 🚦', 'Balikan ang mga mali mo para hindi makalimutan.')
            : ('We miss you! 🚦', 'Review your mistakes so you don\'t forget them.');
    }
  }

  /// Cancels the scheduled daily reminder.
  Future<void> cancelDailyReminder() async {
    try {
      for (var i = 0; i < reminderDays; i++) {
        await _notificationsPlugin.cancel(id: dailyReminderNotificationId + i);
      }
      debugPrint('NotificationService: Cancelled daily reminder');
    } catch (e) {
      debugPrint('NotificationService: Failed to cancel daily reminder: $e');
    }
  }

  /// Synchronizes scheduled state with user preference.
  Future<void> syncReminderPreference(bool isEnabled) async {
    if (isEnabled) {
      await scheduleDailyReminder();
    } else {
      await cancelDailyReminder();
    }
  }
}
