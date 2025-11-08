import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'studypal',
    'StudyPal',
    description: 'Task & exam reminders',
    importance: Importance.max,
  );

  /// call in main() after tz.initializeTimeZones()
  static Future<void> init() async {
    const initAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: initAndroid);

    await _plugin.initialize(initSettings);

    // إنشاء القناة لأندرويد
    final androidImpl = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await androidImpl?.createNotificationChannel(_channel);

    // لأندرويد 13+: اطلب إذن الإشعارات (اختياري بس مفيد)
    await androidImpl?.requestNotificationsPermission();

    // لو هتستخدم exact alarms (مش لازم لمعظم الحالات):
    // await androidImpl?.requestExactAlarmsPermission();
  }

  /// جدولة إشعار لموعد محدد (one-shot)
  static Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime at,
    String? payload,
  }) async {
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channel.id,
        _channel.name,
        channelDescription: _channel.description,
        priority: Priority.high,
        importance: Importance.max,
      ),
    );

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(at, tz.local),
      details,

      // ✅ API الحديثة:
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,

      // التفسير الزمني مطلوب
      // uiLocalNotificationDateInterpretation:
      //     UILocalNotificationDateInterpretation.absoluteTime,

      // ❌ لا تستخدم matchDateTimeComponents هنا لأنها للتكرار (يومي/أسبوعي)
      payload: payload,
    );
  }

  static Future<void> cancel(int id) => _plugin.cancel(id);
  static Future<void> cancelAll() => _plugin.cancelAll();
}
