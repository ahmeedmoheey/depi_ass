import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../firebase_options.dart';
import 'flutter_local_notification_service.dart';

class FirebaseNotificationService {

  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final flutterLocalNotificationService = FlutterLocalNotificationService();

  static void onTokenChanged() {
    _messaging.onTokenRefresh.listen((fcmToken) async {
      log(fcmToken, name: "FCM token");
      debugPrint("token has been refreshed: $fcmToken");
      var prefs = await SharedPreferences.getInstance();
      await prefs.setString("FCM", fcmToken);
    }).onError((err) {
      debugPrint("Error refreshing token: $err");
    });
  }

  static Future<void> requestPermission() async {
    final NotificationSettings settings = await _messaging.requestPermission(
      announcement: true,
    );

    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    debugPrint('User granted permission: ${settings.authorizationStatus}');
  }

  void handleForegroundNotifications() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log('Got a message whilst in the foreground! Message data: ${message.toMap()}',
          name: "onMessage");

      if (message.notification != null) {
        flutterLocalNotificationService.showFirebaseNotification(message);
        debugPrint('Message also contained a notification: ${message.notification?.title}');
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      log("onMessageOpenedApp ${message.notification}\n${message.toMap()}",
          name: "onMessageOpenedApp");
    });

    final message = await FirebaseMessaging.instance.getInitialMessage();
    log("getInitialMessage ${message?.notification}\n${message?.toMap()}",
        name: "getInitialMessage");
  }

  void handleBackgroundNotifications() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  static void checkTokenChanging() async {
    var prefs = await SharedPreferences.getInstance();
    final String? currentFCMToken = prefs.getString("FCM");
    final fcmToken = await FirebaseMessaging.instance.getToken();

    if (fcmToken != null) {
      log(fcmToken, name: "FCM token");

      if (currentFCMToken == null) {
        await prefs.setString("FCM", fcmToken);
      } else if (currentFCMToken != fcmToken) {
        debugPrint("token has been changed $fcmToken");
        await prefs.setString("FCM", fcmToken);
      }
    } else {
      debugPrint(" FCM token is null — check your Firebase setup.");
    }
  }

  Future<void> setUp() async {
    handleBackgroundNotifications();
    await requestPermission();
    await flutterLocalNotificationService.setupFlutterNotifications();
    handleForegroundNotifications();
    checkTokenChanging();
    onTokenChanged();

    final fcmToken = await FirebaseMessaging.instance.getToken();
    log(" TEST FCM Token: $fcmToken");
    debugPrint(" TEST FCM Token: $fcmToken");
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  final flutterLocalNotificationService = FlutterLocalNotificationService();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await flutterLocalNotificationService.setupFlutterNotifications();
  debugPrint("Handling a background message: ${message.messageId}");
}
