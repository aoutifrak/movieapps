import 'dart:async';
import 'package:flutter/foundation.dart';

import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:mangabuddy/core/config/env.dart';

import '../data/ads_config.dart';
import 'ad_frequency_controller.dart';

class TestAdUnitIds {
  static const banner = 'ca-app-pub-3940256099942544/6300978111';
  static const interstitial = 'ca-app-pub-3940256099942544/1033173712';
  static const native_ = 'ca-app-pub-3940256099942544/2247696110';
  static const rewarded = 'ca-app-pub-3940256099942544/5224354917';
}

class AdService {
  final AdsConfig config;
  final AdFrequencyController frequencyController;
  InterstitialAd? _interstitialAd;
  bool _isInterstitialLoading = false;

  AdService({required this.config})
    : frequencyController = AdFrequencyController(config);

  Future<void> initialize() async {
    if (kIsWeb) {
      if (kDebugMode) {
        debugPrint(
          '[ADS] initialize skipped: google_mobile_ads is not available on web',
        );
      }
      return;
    }

    if (!config.canServeAds) {
      if (kDebugMode) {
        debugPrint(
          '[ADS] initialize skipped: adsEnabled=${config.adsEnabled}, '
          'primary=${config.primaryNetwork}, '
          'metaEnabled=${config.metaEnabled}, '
          'metaMediationEnabled=${config.metaMediationEnabled}, '
          'metaUseAdmobMediation=${config.metaUseAdmobMediation}',
        );
      }
      return;
    }
    if (kDebugMode) {
      debugPrint(
        '[ADS] initialize: adsEnabled=${config.adsEnabled}, '
        'testMode=${config.testMode}, primary=${config.primaryNetwork}, '
        'metaMediationActive=${config.isMetaMediationActive}',
      );
    }
    await MobileAds.instance.initialize();
    if (kDebugMode) {
      debugPrint('[ADS] MobileAds.initialize() completed');
    }
    _preloadInterstitial();
  }

  String? getBannerAdUnitId(String? remoteId) {
    final resolved = config.resolveAdUnitId(
      remoteId,
      TestAdUnitIds.banner,
      allowDebugTestIds: kDebugMode && Env.adsDebugTestMode,
    );
    return resolved;
  }

  String? getNativeAdUnitId() {
    return config.resolveAdUnitId(
      config.admobNativeList,
      TestAdUnitIds.native_,
      allowDebugTestIds: kDebugMode && Env.adsDebugTestMode,
    );
  }

  void _preloadInterstitial() {
    if (kIsWeb) return;

    final adUnitId = config.resolveAdUnitId(
      config.admobInterstitialMain,
      TestAdUnitIds.interstitial,
      allowDebugTestIds: kDebugMode && Env.adsDebugTestMode,
    );
    if (adUnitId == null) {
      if (kDebugMode) {
        debugPrint('[ADS] interstitial preload skipped: no unit id');
      }
      return;
    }
    if (_isInterstitialLoading) return;

    _isInterstitialLoading = true;
    InterstitialAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isInterstitialLoading = false;
          if (kDebugMode) {
            debugPrint('[ADS] interstitial loaded successfully');
          }
        },
        onAdFailedToLoad: (error) {
          _interstitialAd = null;
          _isInterstitialLoading = false;
          if (kDebugMode) {
            debugPrint(
              '[ADS] interstitial failed to load: ${error.code} ${error.message}',
            );
          }
        },
      ),
    );
  }

  Future<void> _showInterstitial() async {
    if (kIsWeb) return;

    final ad = _interstitialAd;
    if (ad == null) return;

    final completer = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitialAd = null;
        frequencyController.recordInterstitialShown();
        _preloadInterstitial();
        completer.complete();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _interstitialAd = null;
        _preloadInterstitial();
        completer.complete();
      },
    );
    await ad.show();
    return completer.future;
  }

  /// Interstitials may only be requested after a completed meaningful action.
  /// Navigation/content taps currently do not qualify and must not call this.
  Future<void> onMeaningfulAction() async {
    frequencyController.recordClick();
    if (frequencyController.shouldShowInterstitial()) {
      await _showInterstitial();
    }
  }

  Future<bool> showRewardedAd() async {
    if (kIsWeb) return false;

    final adUnitId = config.resolveAdUnitId(
      config.admobRewardedOptional,
      TestAdUnitIds.rewarded,
      allowDebugTestIds: kDebugMode && Env.adsDebugTestMode,
    );
    if (adUnitId == null) {
      if (kDebugMode) {
        debugPrint('[ADS] rewarded skipped: no unit id');
      }
      return false;
    }

    final completer = Completer<bool>();
    RewardedAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          if (kDebugMode) {
            debugPrint('[ADS] rewarded loaded successfully');
          }
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
            },
          );
          ad.show(
            onUserEarnedReward: (ad, reward) {
              completer.complete(true);
            },
          );
        },
        onAdFailedToLoad: (error) {
          if (kDebugMode) {
            debugPrint(
              '[ADS] rewarded failed to load: ${error.code} ${error.message}',
            );
          }
          completer.complete(false);
        },
      ),
    );

    return completer.future;
  }

  void dispose() {
    _interstitialAd?.dispose();
    _interstitialAd = null;
  }
}
