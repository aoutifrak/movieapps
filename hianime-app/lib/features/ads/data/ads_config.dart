class AdsConfig {
  static final _appIdPattern = RegExp(r'^ca-app-pub-\d{16}~\d{10}$');
  static final _unitIdPattern = RegExp(r'^ca-app-pub-\d{16}/\d{10}$');
  static const _testPublisher = '3940256099942544';

  final bool adsEnabled;
  final String primaryNetwork;
  final bool metaMediationEnabled;
  final bool testMode;

  final String? admobAndroidAppId;
  final String? admobBannerHome;
  final String? admobBannerDetails;
  final String? admobInterstitialMain;
  final String? admobNativeList;
  final String? admobRewardedOptional;

  final bool metaEnabled;
  final String? metaPlacementId;
  final bool metaUseAdmobMediation;

  final int interstitialClickInterval;
  final int interstitialMinSecondsBetween;
  final bool showBeforeTrailer;

  final bool disableAdsIfConfigFails;

  AdsConfig({
    required this.adsEnabled,
    this.primaryNetwork = 'admob',
    this.metaMediationEnabled = true,
    this.testMode = true,
    this.admobAndroidAppId,
    this.admobBannerHome,
    this.admobBannerDetails,
    this.admobInterstitialMain,
    this.admobNativeList,
    this.admobRewardedOptional,
    this.metaEnabled = false,
    this.metaPlacementId,
    this.metaUseAdmobMediation = true,
    int interstitialClickInterval = 1,
    this.interstitialMinSecondsBetween = 0,
    this.showBeforeTrailer = false,
    this.disableAdsIfConfigFails = true,
  }) : interstitialClickInterval =
           interstitialClickInterval < 2 ? 2 : interstitialClickInterval;

  factory AdsConfig.fromJson(Map<String, dynamic> json) {
    final admob = json['admob'] as Map<String, dynamic>? ?? {};
    final meta = json['meta'] as Map<String, dynamic>? ?? {};
    final frequency = json['frequency'] as Map<String, dynamic>? ?? {};
    final fallback = json['fallback'] as Map<String, dynamic>? ?? {};

    final appId = _string(admob['android_app_id']);
    final bannerHome = _string(admob['banner_home']);
    final bannerDetails = _string(admob['banner_details']);
    final interstitial = _string(admob['interstitial_main']);
    final native = _string(admob['native_list']);
    final rewarded = _string(admob['rewarded_optional']);
    final testMode = json['test_mode'] == true;
    final idsAreValid =
        testMode
            ? _isCanonicalTestConfig(
              appId,
              bannerHome,
              bannerDetails,
              interstitial,
              native,
            )
            : _isProductionConfig(
              appId,
              bannerHome,
              bannerDetails,
              interstitial,
              native,
            );

    return AdsConfig(
      adsEnabled: json['ads_enabled'] == true && idsAreValid,
      primaryNetwork:
          _string(json['primary_network']).isEmpty
              ? 'admob'
              : _string(json['primary_network']),
      metaMediationEnabled: json['meta_mediation_enabled'] == true,
      testMode: testMode && idsAreValid,
      admobAndroidAppId: appId.isEmpty ? null : appId,
      admobBannerHome: bannerHome.isEmpty ? null : bannerHome,
      admobBannerDetails: bannerDetails.isEmpty ? null : bannerDetails,
      admobInterstitialMain: interstitial.isEmpty ? null : interstitial,
      admobNativeList: native.isEmpty ? null : native,
      admobRewardedOptional: rewarded.isEmpty ? null : rewarded,
      metaEnabled: meta['enabled'] == true,
      metaPlacementId:
          _string(meta['placement_id']).isEmpty
              ? null
              : _string(meta['placement_id']),
      metaUseAdmobMediation: meta['use_admob_mediation'] == true,
      interstitialClickInterval: _intAtLeast(
        frequency['interstitial_click_interval'],
        2,
        2,
      ),
      interstitialMinSecondsBetween: _intAtLeast(
        frequency['interstitial_min_seconds_between'],
        0,
        0,
      ),
      showBeforeTrailer: frequency['show_before_trailer'] == true,
      disableAdsIfConfigFails: fallback['disable_ads_if_config_fails'] == true,
    );
  }

  factory AdsConfig.disabled() => AdsConfig(adsEnabled: false, testMode: false);

  bool get isMetaPrimary => primaryNetwork.toLowerCase() == 'meta';

  bool get isMetaMediationActive =>
      metaEnabled && metaMediationEnabled && metaUseAdmobMediation;

  bool get canServeAds {
    if (!adsEnabled) return false;
    if (admobAndroidAppId == null || admobAndroidAppId!.isEmpty) return false;
    if (admobBannerHome == null || admobBannerDetails == null) return false;
    if (admobInterstitialMain == null || admobNativeList == null) return false;
    if (isMetaPrimary) {
      return isMetaMediationActive;
    }
    return true;
  }

  String? resolveAdUnitId(
    String? remoteId,
    String testId, {
    required bool allowDebugTestIds,
  }) {
    if (!canServeAds) return null;
    if (testMode) return allowDebugTestIds ? testId : null;
    if (remoteId == null || remoteId.isEmpty) return null;
    if (!_unitIdPattern.hasMatch(remoteId) ||
        remoteId.contains(_testPublisher)) {
      return null;
    }
    return remoteId;
  }

  static String _string(dynamic value) => value is String ? value.trim() : '';

  static int _intAtLeast(dynamic value, int minimum, int fallback) {
    if (value is! int) return fallback;
    return value < minimum ? minimum : value;
  }

  static bool _isProductionConfig(
    String appId,
    String bannerHome,
    String bannerDetails,
    String interstitial,
    String native,
  ) {
    return _appIdPattern.hasMatch(appId) &&
        !appId.contains(_testPublisher) &&
        [bannerHome, bannerDetails, interstitial, native].every(
          (id) => _unitIdPattern.hasMatch(id) && !id.contains(_testPublisher),
        );
  }

  static bool _isCanonicalTestConfig(
    String appId,
    String bannerHome,
    String bannerDetails,
    String interstitial,
    String native,
  ) {
    return appId == 'ca-app-pub-3940256099942544~3347511713' &&
        bannerHome == 'ca-app-pub-3940256099942544/6300978111' &&
        bannerDetails == 'ca-app-pub-3940256099942544/6300978111' &&
        interstitial == 'ca-app-pub-3940256099942544/1033173712' &&
        native == 'ca-app-pub-3940256099942544/2247696110';
  }
}
