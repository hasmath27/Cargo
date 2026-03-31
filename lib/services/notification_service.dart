import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import 'dart:ui' show Color;

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios     = DarwinInitializationSettings();
    const settings = InitializationSettings(android: android, iOS: ios);
    await _plugin.initialize(settings);
  }

  static Future<void> showAlert({
    required String title,
    required String body,
    required String severity,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'cargo_guardian_alerts',
      'Cargo Guardian Alerts',
      channelDescription: 'Pharmaceutical cargo breach alerts',
      importance:  severity == 'CRITICAL'
                     ? Importance.max
                     : Importance.high,
      priority:    Priority.high,
      color:       severity == 'CRITICAL'
                     ? const Color(0xFFFF4444)
                     : const Color(0xFFFFD600),
      playSound:   true,
      enableVibration: true,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final details = NotificationDetails(
        android: androidDetails, iOS: iosDetails);

    await _plugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      details,
    );
  }
}