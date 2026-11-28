import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:mangabuddy/core/network/api_client.dart';

final firebaseMessagingProvider = Provider<FirebaseMessaging>((ref) {
  return FirebaseMessaging.instance;
});

final flutterLocalNotificationsPluginProvider =
    Provider<FlutterLocalNotificationsPlugin>((ref) {
      return FlutterLocalNotificationsPlugin();
    });

final firebaseNotificationServiceProvider = Provider<
  FirebaseNotificationService
>((ref) {
  final messaging = ref.watch(firebaseMessagingProvider);
  final apiClient = ref.watch(apiClientProvider);
  final localNotifications = ref.watch(flutterLocalNotificationsPluginProvider);
  return FirebaseNotificationService(messaging, apiClient, localNotifications);
});

class FirebaseNotificationService {
  final FirebaseMessaging _messaging;
  final ApiClient _apiClient;
  final FlutterLocalNotificationsPlugin _localNotifications;
  bool _initialized = false;

  FirebaseNotificationService(
    this._messaging,
    this._apiClient,
    this._localNotifications,
  );

  bool get isInitialized => _initialized;

  Future<String?> getToken() => _messaging.getToken();

  Future<void> initialize() async {
    if (_initialized) return;

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const initSettings = InitializationSettings(android: androidSettings);
    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (response) async {
        if (response.payload == null || response.payload!.isEmpty) return;
        try {
          final payload = jsonDecode(response.payload!);
          if (payload is Map<String, dynamic>) {
            await _openTargetFromData(payload);
          }
        } catch (_) {}
      },
    );

    NotificationSettings permission;
    try {
      permission = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint(
          '[FCM] Permission request failed (Firebase not configured): $e',
        );
      }
      return;
    }

    if (kDebugMode) {
      debugPrint('[FCM] Permission granted: ${permission.authorizationStatus}');
    }

    await _createNotificationChannels();

    final token = await _messaging.getToken();
    if (token != null) {
      await _registerToken(token);
    }

    _messaging.onTokenRefresh.listen(_registerToken);

    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);

    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationTap(initialMessage);
    }

    _initialized = true;
  }

  Future<void> _createNotificationChannels() async {
    const androidPlatformChannelSpecifics = AndroidNotificationChannel(
      'general',
      'General Notifications',
      description: 'General announcements and updates',
      importance: Importance.high,
      playSound: true,
      enableVibration: true,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(androidPlatformChannelSpecifics);

    const promotionsChannel = AndroidNotificationChannel(
      'promotions',
      'Promotions & Offers',
      description: 'Special offers and promotional content',
      importance: Importance.defaultImportance,
      playSound: true,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(promotionsChannel);

    const updatesChannel = AndroidNotificationChannel(
      'updates',
      'App Updates',
      description: 'New features and app improvements',
      importance: Importance.defaultImportance,
      playSound: true,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(updatesChannel);

    const recommendationsChannel = AndroidNotificationChannel(
      'recommendations',
      'Content Recommendations',
      description: 'Personalized movie and TV show recommendations',
      importance: Importance.defaultImportance,
      playSound: true,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(recommendationsChannel);
  }

  Future<void> _registerToken(String token) async {
    try {
      await _apiClient.post(
        '/api/devices/register',
        data: {'token': token, 'platform': 'android', 'appVersion': '1.0.0'},
      );
      if (kDebugMode) {
        final preview =
            token.length <= 8 ? token : '${token.substring(0, 8)}...';
        debugPrint('[FCM] Token registered: $preview');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[FCM] Token registration failed: $e');
      }
    }
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    if (kDebugMode) {
      debugPrint('[FCM] Foreground message: ${message.notification?.title}');
    }

    final notification = message.notification;
    if (notification == null) return;

    final category = message.data['category']?.toString() ?? 'general';

    final androidDetails = AndroidNotificationDetails(
      category,
      _channelName(category),
      channelDescription: 'Notifications in category: $category',
      icon: 'ic_notification',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
      playSound: true,
      enableVibration: true,
    );

    final details = NotificationDetails(android: androidDetails);

    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      details,
      payload: jsonEncode(message.data),
    );
  }

  String _channelName(String category) {
    switch (category) {
      case 'general':
        return 'General Notifications';
      case 'promotions':
        return 'Promotions & Offers';
      case 'updates':
        return 'App Updates';
      case 'recommendations':
        return 'Content Recommendations';
      default:
        return 'General Notifications';
    }
  }

  Future<void> _handleNotificationTap(RemoteMessage message) async {
    await _openTargetFromData(message.data);
  }

  Future<void> _openTargetFromData(Map<String, dynamic> data) async {
    final appPackage = data['app_package'];
    if (appPackage is String && appPackage.isNotEmpty) {
      final marketUri = Uri.parse('market://details?id=$appPackage');
      final marketLaunched = await launchUrl(
        marketUri,
        mode: LaunchMode.externalApplication,
      );
      if (!marketLaunched) {
        await launchUrl(
          Uri.parse(
            'https://play.google.com/store/apps/details?id=$appPackage',
          ),
          mode: LaunchMode.externalApplication,
        );
      }
      return;
    }

    final target =
        (data['external_url'] ?? data['deep_link'] ?? data['click_action'])
            ?.toString();
    if (target == null || target.isEmpty) return;

    if (target.startsWith('http://') ||
        target.startsWith('https://') ||
        target.startsWith('market://') ||
        target.startsWith('intent://')) {
      await launchUrl(Uri.parse(target), mode: LaunchMode.externalApplication);
    }
  }

  Future<void> subscribeToTopic(String topic) async {
    await _messaging.subscribeToTopic(topic);
    try {
      await _apiClient.post(
        '/api/subscriptions/subscribe',
        data: {'token': await _messaging.getToken(), 'topic': topic},
      );
    } catch (_) {}
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    await _messaging.unsubscribeFromTopic(topic);
    try {
      await _apiClient.post(
        '/api/subscriptions/unsubscribe',
        data: {'token': await _messaging.getToken(), 'topic': topic},
      );
    } catch (_) {}
  }
}
