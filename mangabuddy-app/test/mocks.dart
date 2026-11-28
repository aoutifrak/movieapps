import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive/hive.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mangabuddy/core/network/api_client.dart';
import 'package:mangabuddy/core/services/config_cache_service.dart';
import 'package:mangabuddy/core/services/favorites_service.dart';
import 'package:mangabuddy/core/services/recently_viewed_service.dart';
import 'package:mangabuddy/features/ads/services/ad_service.dart';
import 'package:mangabuddy/features/home/data/home_repository.dart';
import 'package:mangabuddy/features/movies/data/movies_repository.dart';
import 'package:mangabuddy/features/search/data/search_repository.dart';

class MockDio extends Mock implements Dio {}

class MockBox extends Mock implements Box<dynamic> {}

class MockSharedPreferences extends Mock implements SharedPreferences {}

class MockApiClient extends Mock implements ApiClient {}

class MockConfigCacheService extends Mock implements ConfigCacheService {}

class MockFavoritesService extends Mock implements FavoritesService {}

class MockRecentlyViewedService extends Mock implements RecentlyViewedService {}

class MockHomeRepository extends Mock implements HomeRepository {}

class MockMoviesRepository extends Mock implements MoviesRepository {}

class MockSearchRepository extends Mock implements SearchRepository {}

class MockAdService extends Mock implements AdService {}

// Notification / FCM mocks
class MockFirebaseMessaging extends Mock implements FirebaseMessaging {}

class MockRemoteMessage extends Mock implements RemoteMessage {}

class MockFlutterLocalNotificationsPlugin extends Mock
    implements FlutterLocalNotificationsPlugin {}

NotificationSettings createAuthorizedNotificationSettings() {
  return const NotificationSettings(
    alert: AppleNotificationSetting.enabled,
    announcement: AppleNotificationSetting.notSupported,
    authorizationStatus: AuthorizationStatus.authorized,
    badge: AppleNotificationSetting.enabled,
    carPlay: AppleNotificationSetting.notSupported,
    lockScreen: AppleNotificationSetting.enabled,
    notificationCenter: AppleNotificationSetting.enabled,
    showPreviews: AppleShowPreviewSetting.always,
    timeSensitive: AppleNotificationSetting.enabled,
    criticalAlert: AppleNotificationSetting.disabled,
    sound: AppleNotificationSetting.enabled,
    providesAppNotificationSettings: AppleNotificationSetting.notSupported,
  );
}
