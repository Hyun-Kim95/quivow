import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// F11 local notifications (opt-in, default off per U8).
class NotificationService {
  NotificationService._();
  static final instance = NotificationService._();

  static const _dailyId = 1001;

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    tz_data.initializeTimeZones();
    try {
      tz.setLocalLocation(tz.getLocation('Asia/Seoul'));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
    }
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );
    _initialized = true;
  }

  Future<bool> requestPermission() async {
    try {
      await initialize();
      final android =
          _plugin.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      if (android != null) {
        await android.requestNotificationsPermission();
      }
      final ios = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      if (ios != null) {
        return await ios.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            false;
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> scheduleDailyReminder() async {
    try {
      await initialize();
      await cancelAll();
      final now = tz.TZDateTime.now(tz.local);
      var scheduled = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        9,
      );
      if (scheduled.isBefore(now)) {
        scheduled = scheduled.add(const Duration(days: 1));
      }
      const android = AndroidNotificationDetails(
        'quivow_daily',
        'Quivow 일일 알림',
        channelDescription: '챌린지 진행 리마인더',
        importance: Importance.defaultImportance,
      );
      const ios = DarwinNotificationDetails();
      await _plugin.zonedSchedule(
        _dailyId,
        'Quivow',
        '오늘도 한 걸음 — 홈에서 진행을 확인해 보세요.',
        scheduled,
        const NotificationDetails(android: android, iOS: ios),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    } catch (_) {
      // Skip when notifications unavailable (e.g. unit tests).
    }
  }

  Future<void> cancelAll() async {
    try {
      if (!_initialized) return;
      await _plugin.cancelAll();
    } catch (_) {
      // Plugin unavailable in unit tests without full platform.
    }
  }
}
