import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../../domain/models/workout_models.dart';

class WorkoutNotificationService {
  static const _morningId = 700;
  static const _nightId = 2000;

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    tz.initializeTimeZones();
    try {
      final timezone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(timezone.identifier));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
    }

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwin = DarwinInitializationSettings();
    const windows = WindowsInitializationSettings(
      appName: 'Workout Loop',
      appUserModelId: 'com.example.gym_lore',
      guid: '44a1e33f-7c57-4cb8-8de5-343299a69b63',
    );

    await _plugin.initialize(
      settings: InitializationSettings(
        android: android,
        iOS: darwin,
        macOS: darwin,
        windows: windows,
      ),
    );

    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    await _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);
    await _plugin
        .resolvePlatformSpecificImplementation<
          MacOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  Future<void> reconcile({
    required UserSettings settings,
    bool todayCompleted = false,
  }) async {
    await _plugin.cancel(id: _morningId);
    await _plugin.cancel(id: _nightId);

    if (settings.morningReminderEnabled) {
      await _scheduleDaily(
        id: _morningId,
        hour: settings.morningHour,
        minute: settings.morningMinute,
        title: 'Workout Loop',
        body: "Today's workout is waiting",
      );
    }

    if (settings.nightReminderEnabled) {
      await _scheduleDaily(
        id: _nightId,
        hour: settings.nightHour,
        minute: settings.nightMinute,
        title: 'Workout Loop',
        body: "You haven't completed today's workout yet.",
        skipToday: todayCompleted,
      );
    }
  }

  Future<void> markWorkoutCompleted(UserSettings settings) async {
    await _plugin.cancel(id: _nightId);
    if (!settings.nightReminderEnabled) {
      return;
    }

    await _scheduleDaily(
      id: _nightId,
      hour: settings.nightHour,
      minute: settings.nightMinute,
      title: 'Workout Loop',
      body: "You haven't completed today's workout yet.",
      skipToday: true,
    );
  }

  Future<void> _scheduleDaily({
    required int id,
    required int hour,
    required int minute,
    required String title,
    required String body,
    bool skipToday = false,
  }) async {
    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: _nextTime(
        hour: hour,
        minute: minute,
        skipToday: skipToday,
      ),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'workout_loop_reminders',
          'Workout reminders',
          channelDescription: 'Morning and night workout reminders',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
        macOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  tz.TZDateTime _nextTime({
    required int hour,
    required int minute,
    required bool skipToday,
  }) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (scheduled.isBefore(now) || scheduled.isAtSameMomentAs(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    if (skipToday &&
        scheduled.year == now.year &&
        scheduled.month == now.month &&
        scheduled.day == now.day) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }
}
