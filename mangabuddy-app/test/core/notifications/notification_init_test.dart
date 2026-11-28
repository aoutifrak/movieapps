import 'dart:async';

import 'package:mangabuddy/core/notifications/firebase_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../mocks.dart';

void main() {
  late MockFirebaseMessaging mockMessaging;
  late MockApiClient mockApiClient;
  late MockFlutterLocalNotificationsPlugin mockLocalNotifications;

  setUpAll(() {
    registerFallbackValue(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );
  });

  setUp(() {
    mockMessaging = MockFirebaseMessaging();
    mockApiClient = MockApiClient();
    mockLocalNotifications = MockFlutterLocalNotificationsPlugin();

    when(
      () => mockLocalNotifications.initialize(
        any(),
        onDidReceiveNotificationResponse: any(
          named: 'onDidReceiveNotificationResponse',
        ),
        onDidReceiveBackgroundNotificationResponse: any(
          named: 'onDidReceiveBackgroundNotificationResponse',
        ),
      ),
    ).thenAnswer((_) async => true);
  });

  group('FL-FCM-01: FCM Notification Init on App Start', () {
    test(
      'initialize() requests permission, fetches token, registers with backend',
      () async {
        when(
          () => mockMessaging.requestPermission(
            alert: true,
            badge: true,
            sound: true,
            provisional: false,
          ),
        ).thenAnswer((_) async => createAuthorizedNotificationSettings());

        when(
          () => mockMessaging.getToken(),
        ).thenAnswer((_) async => 'fcm-token-abc');
        when(
          () => mockMessaging.onTokenRefresh,
        ).thenAnswer((_) => const Stream.empty());
        when(
          () => mockMessaging.getInitialMessage(),
        ).thenAnswer((_) async => null);

        when(
          () => mockApiClient.post(
            '/api/devices/register',
            data: any<dynamic>(named: 'data'),
          ),
        ).thenAnswer((_) async => {'success': true});

        final service = FirebaseNotificationService(
          mockMessaging,
          mockApiClient,
          mockLocalNotifications,
        );
        await service.initialize();

        verify(
          () => mockMessaging.requestPermission(
            alert: true,
            badge: true,
            sound: true,
            provisional: false,
          ),
        ).called(1);
        verify(() => mockMessaging.getToken()).called(1);
        verify(
          () => mockApiClient.post(
            '/api/devices/register',
            data: {
              'token': 'fcm-token-abc',
              'platform': 'android',
              'appVersion': '1.0.0',
            },
          ),
        ).called(1);
        verify(() => mockMessaging.onTokenRefresh).called(1);
        verify(() => mockMessaging.getInitialMessage()).called(1);
      },
    );

    test('onTokenRefresh listener re-registers new token', () async {
      final tokenController = StreamController<String>();
      when(
        () => mockMessaging.requestPermission(
          alert: true,
          badge: true,
          sound: true,
          provisional: false,
        ),
      ).thenAnswer((_) async => createAuthorizedNotificationSettings());
      when(
        () => mockMessaging.getToken(),
      ).thenAnswer((_) async => 'initial-token');
      when(
        () => mockMessaging.onTokenRefresh,
      ).thenAnswer((_) => tokenController.stream);
      when(
        () => mockMessaging.getInitialMessage(),
      ).thenAnswer((_) async => null);

      when(
        () => mockApiClient.post(
          '/api/devices/register',
          data: any<dynamic>(named: 'data'),
        ),
      ).thenAnswer((_) async => {'success': true});

      final service = FirebaseNotificationService(
        mockMessaging,
        mockApiClient,
        mockLocalNotifications,
      );
      await service.initialize();

      tokenController.add('refreshed-token');
      await Future<void>.delayed(Duration.zero);

      // Verify at least two device register calls occurred (initial + refresh)
      verify(
        () => mockApiClient.post(
          '/api/devices/register',
          data: any<dynamic>(named: 'data'),
        ),
      ).called(2);

      await tokenController.close();
    });

    test(
      'getInitialMessage handles terminated-state notification tap',
      () async {
        final mockMessage = MockRemoteMessage();
        when(() => mockMessage.data).thenReturn({'deep_link': '/movies/123'});

        when(
          () => mockMessaging.requestPermission(
            alert: true,
            badge: true,
            sound: true,
            provisional: false,
          ),
        ).thenAnswer((_) async => createAuthorizedNotificationSettings());
        when(() => mockMessaging.getToken()).thenAnswer((_) async => 'token');
        when(
          () => mockMessaging.onTokenRefresh,
        ).thenAnswer((_) => const Stream.empty());
        when(
          () => mockMessaging.getInitialMessage(),
        ).thenAnswer((_) async => mockMessage);

        when(
          () => mockApiClient.post(
            '/api/devices/register',
            data: any<dynamic>(named: 'data'),
          ),
        ).thenAnswer((_) async => {'success': true});

        final service = FirebaseNotificationService(
          mockMessaging,
          mockApiClient,
          mockLocalNotifications,
        );
        await service.initialize();

        verify(() => mockMessaging.getInitialMessage()).called(1);
      },
    );

    test('_registerToken does not crash when API call fails', () async {
      when(
        () => mockMessaging.requestPermission(
          alert: true,
          badge: true,
          sound: true,
          provisional: false,
        ),
      ).thenAnswer((_) async => createAuthorizedNotificationSettings());
      when(
        () => mockMessaging.getToken(),
      ).thenAnswer((_) async => 'token-will-fail');
      when(
        () => mockMessaging.onTokenRefresh,
      ).thenAnswer((_) => const Stream.empty());
      when(
        () => mockMessaging.getInitialMessage(),
      ).thenAnswer((_) async => null);

      when(
        () => mockApiClient.post(
          '/api/devices/register',
          data: any<dynamic>(named: 'data'),
        ),
      ).thenThrow(Exception('Network error'));

      final service = FirebaseNotificationService(
        mockMessaging,
        mockApiClient,
        mockLocalNotifications,
      );

      await expectLater(service.initialize(), completes);
    });

    test('subscribeToTopic registers with backend', () async {
      when(() => mockMessaging.getToken()).thenAnswer((_) async => 'token');
      when(
        () => mockMessaging.subscribeToTopic('category_general'),
      ).thenAnswer((_) async {});
      when(
        () => mockApiClient.post(
          '/api/subscriptions/subscribe',
          data: any<dynamic>(named: 'data'),
        ),
      ).thenAnswer((_) async => {'success': true});

      final service = FirebaseNotificationService(
        mockMessaging,
        mockApiClient,
        mockLocalNotifications,
      );
      await service.subscribeToTopic('category_general');

      verify(
        () => mockMessaging.subscribeToTopic('category_general'),
      ).called(1);
      verify(
        () => mockApiClient.post(
          '/api/subscriptions/subscribe',
          data: any<dynamic>(named: 'data'),
        ),
      ).called(1);
    });

    test('unsubscribeFromTopic notifies backend', () async {
      when(() => mockMessaging.getToken()).thenAnswer((_) async => 'token');
      when(
        () => mockMessaging.unsubscribeFromTopic('category_promotions'),
      ).thenAnswer((_) async {});
      when(
        () => mockApiClient.post(
          '/api/subscriptions/unsubscribe',
          data: any<dynamic>(named: 'data'),
        ),
      ).thenAnswer((_) async => {'success': true});

      final service = FirebaseNotificationService(
        mockMessaging,
        mockApiClient,
        mockLocalNotifications,
      );
      await service.unsubscribeFromTopic('category_promotions');

      verify(
        () => mockMessaging.unsubscribeFromTopic('category_promotions'),
      ).called(1);
      verify(
        () => mockApiClient.post(
          '/api/subscriptions/unsubscribe',
          data: any<dynamic>(named: 'data'),
        ),
      ).called(1);
    });

    test('getToken returns the FCM token', () async {
      when(
        () => mockMessaging.getToken(),
      ).thenAnswer((_) async => 'direct-token');

      final service = FirebaseNotificationService(
        mockMessaging,
        mockApiClient,
        mockLocalNotifications,
      );
      final token = await service.getToken();

      expect(token, 'direct-token');
    });
  });

  group('FL-FCM-02: main.dart notification init safety', () {
    test(
      'try-catch in main.dart prevents crash when Firebase unavailable',
      () async {
        when(
          () => mockMessaging.requestPermission(
            alert: true,
            badge: true,
            sound: true,
            provisional: false,
          ),
        ).thenThrow(Exception('Firebase not configured'));

        final service = FirebaseNotificationService(
          mockMessaging,
          mockApiClient,
          mockLocalNotifications,
        );

        // The try-catch is now inside initialize() itself, matching main.dart's safety pattern
        await expectLater(service.initialize(), completes);
      },
    );

    test('_registerToken reports success for short FCM tokens', () async {
      final printed = <String>[];
      final originalPrint = debugPrint;
      debugPrint = (String? message, {int? wrapWidth}) {
        printed.add(message ?? '');
      };
      addTearDown(() => debugPrint = originalPrint);

      when(
        () => mockMessaging.requestPermission(
          alert: true,
          badge: true,
          sound: true,
          provisional: false,
        ),
      ).thenAnswer((_) async => createAuthorizedNotificationSettings());
      when(() => mockMessaging.getToken()).thenAnswer((_) async => 'tkn');
      when(
        () => mockMessaging.onTokenRefresh,
      ).thenAnswer((_) => const Stream.empty());
      when(
        () => mockMessaging.getInitialMessage(),
      ).thenAnswer((_) async => null);

      when(
        () => mockApiClient.post(
          '/api/devices/register',
          data: any<dynamic>(named: 'data'),
        ),
      ).thenAnswer((_) async => {'success': true});

      final service = FirebaseNotificationService(
        mockMessaging,
        mockApiClient,
        mockLocalNotifications,
      );
      await service.initialize();

      verify(
        () => mockApiClient.post(
          '/api/devices/register',
          data: {'token': 'tkn', 'platform': 'android', 'appVersion': '1.0.0'},
        ),
      ).called(1);
      expect(
        printed.where((m) => m.contains('Token registration failed')),
        isEmpty,
      );
      expect(printed, contains('[FCM] Token registered: tkn'));
    });

    test('subscribeToTopic does not crash on backend failure', () async {
      when(() => mockMessaging.getToken()).thenAnswer((_) async => 'token');
      when(
        () => mockMessaging.subscribeToTopic(any<String>()),
      ).thenAnswer((_) async {});
      when(
        () => mockApiClient.post(
          '/api/subscriptions/subscribe',
          data: any<dynamic>(named: 'data'),
        ),
      ).thenThrow(Exception('Backend unavailable'));

      final service = FirebaseNotificationService(
        mockMessaging,
        mockApiClient,
        mockLocalNotifications,
      );

      await expectLater(service.subscribeToTopic('category_test'), completes);
    });

    test('unsubscribeFromTopic does not crash on backend failure', () async {
      when(() => mockMessaging.getToken()).thenAnswer((_) async => 'token');
      when(
        () => mockMessaging.unsubscribeFromTopic(any<String>()),
      ).thenAnswer((_) async {});
      when(
        () => mockApiClient.post(
          '/api/subscriptions/unsubscribe',
          data: any<dynamic>(named: 'data'),
        ),
      ).thenThrow(Exception('Backend unavailable'));

      final service = FirebaseNotificationService(
        mockMessaging,
        mockApiClient,
        mockLocalNotifications,
      );

      await expectLater(
        service.unsubscribeFromTopic('category_test'),
        completes,
      );
    });
  });
}
