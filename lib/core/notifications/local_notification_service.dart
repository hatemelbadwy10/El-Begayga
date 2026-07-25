import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../modules/gym/features/workout/data/repository/workout_repository.dart';

class LocalNotificationService {
  static const int _morningNotificationId = 8001;
  static const int _eveningNotificationId = 8002;
  static const int _morningHour = 8;
  static const int _eveningHour = 20;

  static const AndroidScheduleMode _scheduleMode =
      AndroidScheduleMode.inexactAllowWhileIdle;

  final WorkoutRepository _workoutRepository;
  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  LocalNotificationService(this._workoutRepository);

  Future<void> initialize() async {
    if (_isInitialized) return;

    await _configureTimezone();

    const androidSettings = AndroidInitializationSettings('app_icon');
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      defaultPresentAlert: true,
      defaultPresentBanner: true,
      defaultPresentList: true,
      defaultPresentSound: true,
    );

    await _notifications.initialize(
      settings: const InitializationSettings(
        android: androidSettings,
        iOS: darwinSettings,
        macOS: darwinSettings,
      ),
    );
    await requestPermissions();

    _isInitialized = true;
  }

  Future<bool> requestPermissions() async {
    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final androidPermission = await androidPlugin
        ?.requestNotificationsPermission();
    final androidEnabled = await androidPlugin?.areNotificationsEnabled();

    final iosPermission = await _notifications
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);

    final macOSPermission = await _notifications
        .resolvePlatformSpecificImplementation<
          MacOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);

    return androidEnabled ??
        androidPermission ??
        iosPermission ??
        macOSPermission ??
        true;
  }

  Future<void> refreshSchedules() async {
    await initialize();
    await _notifications.cancel(id: _morningNotificationId);
    await _notifications.cancel(id: _eveningNotificationId);
    await _scheduleMorningWorkoutReminder();
    await _scheduleEveningMissedWorkoutReminder();
  }

  Future<bool> showTestNotification() async {
    await initialize();
    final hasPermission = await requestPermissions();
    if (!hasPermission) return false;

    final routineName = await _workoutRepository.getNextRoutineName();
    final message = _morningMessageFor(routineName);
    await _notifications.show(
      id: 8999,
      title: message.title,
      body: message.body,
      notificationDetails: _notificationDetails(),
      payload: 'test_notification',
    );
    await _notifications.zonedSchedule(
      id: 9000,
      title: 'عاااش يدباببه',
      body: 'Test scheduled notification after 10 seconds.',
      scheduledDate: tz.TZDateTime.now(
        tz.local,
      ).add(const Duration(seconds: 10)),
      notificationDetails: _notificationDetails(),
      androidScheduleMode: _scheduleMode,
      payload: 'test_scheduled_notification',
    );
    return true;
  }

  Future<void> _configureTimezone() async {
    tz_data.initializeTimeZones();
    try {
      final timezone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(timezone.identifier));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
    }
  }

  Future<void> _scheduleMorningWorkoutReminder() async {
    final routineName = await _workoutRepository.getNextRoutineName();
    final message = _morningMessageFor(routineName);

    await _notifications.zonedSchedule(
      id: _morningNotificationId,
      title: message.title,
      body: message.body,
      scheduledDate: _nextTime(hour: _morningHour),
      notificationDetails: _notificationDetails(),
      androidScheduleMode: _scheduleMode,
      matchDateTimeComponents: DateTimeComponents.time,
      payload: 'daily_workout_morning',
    );
  }

  Future<void> _scheduleEveningMissedWorkoutReminder() async {
    final scheduledDate = await _hasLoggedWorkoutToday()
        ? _tomorrowTime(hour: _eveningHour)
        : _nextTime(hour: _eveningHour);

    await _notifications.zonedSchedule(
      id: _eveningNotificationId,
      title: 'عاااش يدباببه',
      body: 'Your muscles need gym.',
      scheduledDate: scheduledDate,
      notificationDetails: _notificationDetails(),
      androidScheduleMode: _scheduleMode,
      matchDateTimeComponents: DateTimeComponents.time,
      payload: 'daily_workout_evening',
    );
  }

  Future<bool> _hasLoggedWorkoutToday() async {
    final lastSession = await _workoutRepository.getLastSession();
    if (lastSession == null) return false;

    final now = DateTime.now();
    final sessionDate = lastSession.timestamp;
    return sessionDate.year == now.year &&
        sessionDate.month == now.month &&
        sessionDate.day == now.day;
  }

  NotificationDetails _notificationDetails() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'daily_workout_reminders_v3',
        'Daily workout reminders',
        channelDescription: 'Morning routine and missed workout reminders',
        icon: 'app_icon',
        importance: Importance.high,
        priority: Priority.high,
        category: AndroidNotificationCategory.reminder,
        playSound: true,
        enableVibration: true,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBanner: true,
        presentList: true,
        presentSound: true,
      ),
      macOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBanner: true,
        presentList: true,
        presentSound: true,
      ),
    );
  }

  tz.TZDateTime _nextTime({required int hour}) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour);
    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  tz.TZDateTime _tomorrowTime({required int hour}) {
    final now = tz.TZDateTime.now(tz.local);
    return tz.TZDateTime(tz.local, now.year, now.month, now.day + 1, hour);
  }

  _WorkoutReminderMessage _morningMessageFor(String routineName) {
    switch (routineName.toLowerCase()) {
      case 'push day':
        return const _WorkoutReminderMessage(
          title: 'We have Push Day',
          body: "Let's make our chest bigger.",
        );
      case 'pull day':
        return const _WorkoutReminderMessage(
          title: 'We have Pull Day',
          body: "Let's close the street with our back.",
        );
      case 'legs day':
      case 'leg day':
        return const _WorkoutReminderMessage(
          title: 'We have Leg Day',
          body: "Let's destroy the gym.",
        );
      case 'upper day':
        return const _WorkoutReminderMessage(
          title: 'We have Upper Day',
          body: "Let's make the whole upper body bigger.",
        );
      case 'cardio day':
        return const _WorkoutReminderMessage(
          title: 'We have Cardio',
          body: "Let's run until our veins are full with blood.",
        );
      case 'rest day':
        return const _WorkoutReminderMessage(
          title: 'Rest today',
          body: 'Let your muscles grow and take rest.',
        );
      default:
        return _WorkoutReminderMessage(
          title: 'We have $routineName',
          body: 'Your muscles need gym.',
        );
    }
  }
}

class _WorkoutReminderMessage {
  final String title;
  final String body;

  const _WorkoutReminderMessage({required this.title, required this.body});
}
