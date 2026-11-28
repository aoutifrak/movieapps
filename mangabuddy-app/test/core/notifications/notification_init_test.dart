import 'package:mangabuddy/core/notifications/firebase_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../mocks.dart';

void main() {
  late MockFirebaseMessaging mockMessaging;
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

  test('initialize requests permission without backend registration', () async {
    when(
      () => mockMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
      ),
    ).thenAnswer((_) async => createAuthorizedNotificationSettings());
    when(() => mockMessaging.getInitialMessage()).thenAnswer((_) async => null);

    final service = FirebaseNotificationService(
      mockMessaging,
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
    verify(() => mockMessaging.getInitialMessage()).called(1);
    expect(service.isInitialized, isTrue);
  });

  test('initialize remains safe when Firebase permission fails', () async {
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
      mockLocalNotifications,
    );
    await expectLater(service.initialize(), completes);
    expect(service.isInitialized, isFalse);
  });

  test('topic subscription delegates only to Firebase', () async {
    when(
      () => mockMessaging.subscribeToTopic('category_general'),
    ).thenAnswer((_) async {});

    final service = FirebaseNotificationService(
      mockMessaging,
      mockLocalNotifications,
    );
    await service.subscribeToTopic('category_general');

    verify(() => mockMessaging.subscribeToTopic('category_general')).called(1);
  });

  test('topic unsubscription delegates only to Firebase', () async {
    when(
      () => mockMessaging.unsubscribeFromTopic('category_promotions'),
    ).thenAnswer((_) async {});

    final service = FirebaseNotificationService(
      mockMessaging,
      mockLocalNotifications,
    );
    await service.unsubscribeFromTopic('category_promotions');

    verify(
      () => mockMessaging.unsubscribeFromTopic('category_promotions'),
    ).called(1);
  });

  test('getToken returns the FCM token', () async {
    when(
      () => mockMessaging.getToken(),
    ).thenAnswer((_) async => 'direct-token');

    final service = FirebaseNotificationService(
      mockMessaging,
      mockLocalNotifications,
    );
    expect(await service.getToken(), 'direct-token');
  });
}
