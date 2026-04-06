import 'package:ayurscan_app/main.dart';
import 'package:ayurscan_app/services/notification_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:provider/provider.dart';

class FirebaseApi {
  //create an instance of Firebase Messaging
  final _firebaseMessaging = FirebaseMessaging.instance;
  
  // Local notifications plugin
  final _localNotifications = FlutterLocalNotificationsPlugin();

  //function to initialize notification
  Future<void> initNotification() async {
    // Initialize local notifications
    await _initLocalNotifications();

    //request permission from user (will prompt user)
    final settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    print('User granted permission: ${settings.authorizationStatus}');

    //fetch the FCM token for this device
    final fCMToken = await _firebaseMessaging.getToken();
    print('FCM Token: $fCMToken');

    // Save token to server (you can implement this later)
    if (fCMToken != null) {
      // await _saveTokenToServer(fCMToken);
    }

    // Initialize push notification listeners
    await initPushNotifications();
  }

  // Initialize local notifications for foreground notifications
  Future<void> _initLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
  }

  // Handle notification tap
  void _onNotificationTapped(NotificationResponse response) {
    final payload = response.payload;
    if (payload != null) {
      // Navigate to notification screen
      navigatorKey.currentState?.pushNamed(
        '/notification_screen',
        arguments: payload,
      );
    }
  }

  //function to handle received messages
  void handleMessage(RemoteMessage? message) {
    //if the message is null, do nothing
    if (message == null) return;

    print('Handling message: ${message.messageId}');
    print('Title: ${message.notification?.title}');
    print('Body: ${message.notification?.body}');

    // Store notification in local storage
    _storeNotification(message);

    //navigate to Notification Screen when message is received and user taps notification
    navigatorKey.currentState?.pushNamed('/notification_screen');
  }

  // Store notification locally
  void _storeNotification(RemoteMessage message) {
    try {
      // Get the notification storage from the navigator context
      final context = navigatorKey.currentContext;
      if (context != null) {
        final notificationStorage = Provider.of<NotificationStorage>(context, listen: false);
        notificationStorage.addNotification(message);
      }
    } catch (e) {
      print('Error storing notification: $e');
    }
  }

  //function to initialize foreground and background settings
  Future<void> initPushNotifications() async {
    //handle notification if the app was terminated and now opened
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      handleMessage(initialMessage);
    }

    //attach event listeners for when a notification opens the app
    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);

    // Handle foreground messages (when app is open)
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Received foreground message: ${message.messageId}');
      _storeNotification(message);
      _showLocalNotification(message);
    });
  }

  // Show local notification for foreground messages
  Future<void> _showLocalNotification(RemoteMessage message) async {
    const androidDetails = AndroidNotificationDetails(
      'ayurscan_channel',
      'AyurScan Notifications',
      channelDescription: 'Notifications for AyurScan app',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      message.hashCode,
      message.notification?.title ?? 'AyurScan',
      message.notification?.body ?? 'New notification',
      notificationDetails,
      payload: message.data.toString(),
    );
  }

  // Get FCM token (useful for sending to server)
  Future<String?> getToken() async {
    return await _firebaseMessaging.getToken();
  }

  // Subscribe to topic (for targeted notifications)
  Future<void> subscribeToTopic(String topic) async {
    await _firebaseMessaging.subscribeToTopic(topic);
    print('Subscribed to topic: $topic');
  }

  // Unsubscribe from topic
  Future<void> unsubscribeFromTopic(String topic) async {
    await _firebaseMessaging.unsubscribeFromTopic(topic);
    print('Unsubscribed from topic: $topic');
  }
}