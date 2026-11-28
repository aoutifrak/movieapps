import 'package:flutter_test/flutter_test.dart';
import 'package:mangabuddy/features/ads/data/ads_config.dart';

void main() {
  group('AdsConfig', () {
    test('FL-08: AdsConfig.fromJson parses all fields', () {
      final json = {
        'ads_enabled': true,
        'primary_network': 'admob',
        'test_mode': false,
        'admob': {
          'android_app_id': 'ca-app-pub-1234567890123456~1234567890',
          'banner_home': 'ca-app-pub-1234567890123456/1111111111',
          'banner_details': 'ca-app-pub-1234567890123456/2222222222',
          'interstitial_main': 'ca-app-pub-1234567890123456/3333333333',
          'native_list': 'ca-app-pub-1234567890123456/4444444444',
        },
        'frequency': {
          'interstitial_click_interval': 5,
          'interstitial_min_seconds_between': 120,
          'show_before_trailer': true,
        },
        'fallback': {'disable_ads_if_config_fails': true},
      };

      final config = AdsConfig.fromJson(json);

      expect(config.adsEnabled, true);
      expect(config.testMode, false);
      expect(
        config.admobAndroidAppId,
        'ca-app-pub-1234567890123456~1234567890',
      );
      expect(config.admobBannerHome, 'ca-app-pub-1234567890123456/1111111111');
      expect(
        config.admobBannerDetails,
        'ca-app-pub-1234567890123456/2222222222',
      );
      expect(
        config.admobInterstitialMain,
        'ca-app-pub-1234567890123456/3333333333',
      );
      expect(config.admobNativeList, 'ca-app-pub-1234567890123456/4444444444');
      expect(config.interstitialClickInterval, 5);
      expect(config.interstitialMinSecondsBetween, 120);
      expect(config.showBeforeTrailer, true);
      expect(config.disableAdsIfConfigFails, true);
    });

    test('FL-11: AdsConfig.disabled() returns adsEnabled=false', () {
      final config = AdsConfig.disabled();

      expect(config.adsEnabled, false);
      expect(config.testMode, false);
      expect(config.admobBannerHome, isNull);
      expect(config.admobInterstitialMain, isNull);
    });

    test('clamps remote interstitial cadence below two actions to two', () {
      final config = AdsConfig.fromJson({
        'ads_enabled': false,
        'frequency': {'interstitial_click_interval': 1},
      });

      expect(config.interstitialClickInterval, 2);
    });

    test(
      'clamps directly constructed interstitial cadence below two actions',
      () {
        final config = AdsConfig(
          adsEnabled: false,
          interstitialClickInterval: 1,
        );

        expect(config.interstitialClickInterval, 2);
      },
    );
  });
}
