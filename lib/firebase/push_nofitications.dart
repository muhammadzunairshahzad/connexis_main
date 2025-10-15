import 'package:connexistechnologies/utilities/core/global_variable.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../services/auth_service.dart';
import '../services/base_service.dart';

class PushNotificationsManager {
  PushNotificationsManager._();

  factory PushNotificationsManager() => _instance;

  static final PushNotificationsManager _instance =
      PushNotificationsManager._();
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  final AuthService _authService = AuthService();

  /// Create a [AndroidNotificationChannel] for heads up notifications
  static const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    importance: Importance.high,
  );

  Future<void> init() async {
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
    String? token;

    if (defaultTargetPlatform == TargetPlatform.iOS) {
      token = await FirebaseMessaging.instance.getAPNSToken();
      if (token == null) {
        token = await FirebaseMessaging.instance.getToken();
      }
    } else {
      token = await FirebaseMessaging.instance.getToken();
    }

    _authService.storeFirebaseToken(token);
    this.onMessageListen();
    this.onMessageOpenedApp();
  }

  void onMessageListen() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null) {
        flutterLocalNotificationsPlugin.show(
            notification.hashCode,
            notification.title,
            notification.body,
            NotificationDetails(
              android: AndroidNotificationDetails(
                channel.id,
                channel.name,
                icon: 'launch_background',
              ),
            ));
      }
    });
  }

  void onMessageOpenedApp() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      if (message.data['screen'] != null) {
        int notificationId = int.tryParse(message.data['notificationId']) ?? 0;
        if (GlobalVariable.navState.currentContext != null) {
          Navigator.pushNamed(
            GlobalVariable.navState.currentContext!,
            message.data['screen'],
            arguments: notificationId,
          );
        } else {
          // Handle the null context case (e.g., log an error or retry later)
          print("GlobalVariable.navState.currentContext is null");
        }
      }
    });
  }
}
