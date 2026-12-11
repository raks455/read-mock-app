import 'dart:convert';
import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:readmock/config/routes_manager.dart';
import 'package:readmock/navigator_key.dart';

import 'package:shared_preferences/shared_preferences.dart';

class LocalNotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  setUpFirebaseNotification() async {
    //SharePreference
    SharedPreferences pref = await SharedPreferences.getInstance();
    //initialize the plugin

    await initialize();
    // await requestNotificationPermissions();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;

      if (notification != null) {
        //print message payload

        createanddisplaynotification(message);
      }
    });

    //Print fcm token
    await FirebaseMessaging.instance.getToken().then((token) {
      log("token: $token");
      pref.setString('fcm-token', token!);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      createanddisplaynotification(message);
      Navigator.pushNamed(navigatorKey.currentContext!, AppRouter.profile,
          arguments: message.data);
    });

    FirebaseMessaging.onBackgroundMessage((message) async {
      createanddisplaynotification(message);
    });

    // FirebaseMessaging.instance.getInitialMessage().then((message) {
    //   if (message != null) {
    //     createanddisplaynotification(message);
    //     Navigator.pushNamed(
    //       navigatorKey.currentContext!,
    //       AppRouter.demoTest,
    //     );
    //   }
    // });

    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  initialize() async {
    // initializationSettings  for Android
    requestNotificationPermissions();

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // IoS settings

    final DarwinInitializationSettings initializationSettingsDarwom =
        DarwinInitializationSettings(
            requestAlertPermission: true,
            requestBadgePermission: true,
            requestSoundPermission: true,
            requestCriticalPermission: true,
            onDidReceiveLocalNotification: onDidReceiveLocalNotification);

    InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwom,
    );

    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: onSelectNotification,
    );
  }

  Future onSelectNotification(
    NotificationResponse notification,
  ) async {
    if (notification.payload != null) {
      Navigator.pushNamed(
        navigatorKey.currentContext!,
        AppRouter.demoTest,
      );
    }
  }

  void onDidReceiveLocalNotification(
    int id,
    String? title,
    String? body,
    String? payload,
  ) async {}

  static void createanddisplaynotification(RemoteMessage message) async {
    try {
      final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      const NotificationDetails notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          "lms",
          "pushnotificationappchannel",
          // sound

          importance: Importance.max,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      );

      await _notificationsPlugin.show(
        id,
        message.notification!.title,
        message.notification!.body,
        notificationDetails,
        payload: jsonEncode(message.data),
      );
    } on Exception catch (e) {}
  }

  static void requestNotificationPermissions() async {
    NotificationSettings setting =
        await FirebaseMessaging.instance.requestPermission(
      sound: true,
      announcement: true,
      badge: true,
      alert: true,
      carPlay: true,
      provisional: true,
      criticalAlert: true,
    );
    if (setting.authorizationStatus == AuthorizationStatus.authorized) {
    } else if (setting.authorizationStatus == AuthorizationStatus.provisional) {
    } else {}
  }

  static void requestIOSPermissions() {
    _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
  }

  // It is assumed that all messages contain a data field with the key 'type'
  static setupInteractedMessage() async {
    // Get any messages which caused the application to open from
    // a terminated state.
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    // If the message also contains a data property with a "type" of "chat",
    // navigate to a chat screen
    if (initialMessage != null) {
      _handleMessage(initialMessage);
    }

    // Also handle any interaction when the app is in the background via a
    // Stream listener
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
  }

  static _handleMessage(RemoteMessage message) {
    Navigator.pushNamed(navigatorKey.currentContext!, AppRouter.demoTest);
  }
}
