import 'package:flutter_test/flutter_test.dart';
import 'package:mangabuddy/features/ads/data/ads_config.dart';
import 'package:mangabuddy/features/ads/services/ad_frequency_controller.dart';

void main() {
  group('AdFrequencyController', () {
    test('FL-09: shouldShowInterstitial returns true at click interval', () {
      final config = AdsConfig(
        adsEnabled: true,
        admobInterstitialMain: 'ca-app-pub-xxx/333',
        interstitialClickInterval: 4,
        interstitialMinSecondsBetween: 90,
      );
      final controller = AdFrequencyController(config);

      for (var i = 0; i < 3; i++) {
        controller.recordClick();
        expect(controller.shouldShowInterstitial(), false);
      }

      controller.recordClick();
      expect(controller.shouldShowInterstitial(), true);
    });

    test('FL-10: shouldShowInterstitial respects cooldown', () {
      final config = AdsConfig(
        adsEnabled: true,
        admobInterstitialMain: 'ca-app-pub-xxx/333',
        interstitialClickInterval: 4,
        interstitialMinSecondsBetween: 90,
      );
      final controller = AdFrequencyController(config);

      for (var i = 0; i < 4; i++) {
        controller.recordClick();
      }
      expect(controller.shouldShowInterstitial(), true);
      controller.recordInterstitialShown();

      for (var i = 0; i < 4; i++) {
        controller.recordClick();
      }
      expect(controller.shouldShowInterstitial(), false);
    });
  });
}
