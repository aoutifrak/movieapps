import '../data/ads_config.dart';

class AdFrequencyController {
  int _clickCount = 0;
  DateTime? _lastInterstitialTime;
  final AdsConfig _config;

  AdFrequencyController(this._config);

  void recordClick() {
    _clickCount++;
  }

  bool shouldShowInterstitial() {
    if (!_config.adsEnabled) return false;
    if (_config.admobInterstitialMain == null ||
        _config.admobInterstitialMain!.isEmpty) {
      return false;
    }
    if (_clickCount == 0) return false;

    // When interval is 1, show on every action; otherwise use modulo check
    if (_config.interstitialClickInterval > 1 &&
        _clickCount % _config.interstitialClickInterval != 0) {
      return false;
    }

    // Only apply cooldown if it's greater than 0
    if (_config.interstitialMinSecondsBetween > 0 &&
        _lastInterstitialTime != null) {
      final elapsed =
          DateTime.now().difference(_lastInterstitialTime!).inSeconds;
      if (elapsed < _config.interstitialMinSecondsBetween) return false;
    }

    return true;
  }

  void recordInterstitialShown() {
    _lastInterstitialTime = DateTime.now();
  }
}
