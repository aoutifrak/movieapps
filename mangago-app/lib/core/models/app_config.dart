import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_config.freezed.dart';
part 'app_config.g.dart';

@freezed
sealed class AppConfig with _$AppConfig {
  const factory AppConfig({
    @JsonKey(name: 'app_name') required String appName,
    @JsonKey(name: 'app_version_latest') required String appVersionLatest,
    @JsonKey(name: 'app_version_min') required String appVersionMin,
    @JsonKey(name: 'force_update', defaultValue: false)
    required bool forceUpdate,
    @JsonKey(name: 'maintenance_mode', defaultValue: false)
    required bool maintenanceMode,
    @JsonKey(name: 'maintenance_message', defaultValue: '')
    required String maintenanceMessage,
    @JsonKey(name: 'privacy_policy_url', defaultValue: '')
    required String privacyPolicyUrl,
    @JsonKey(name: 'terms_url', defaultValue: '') required String termsUrl,
    @JsonKey(name: 'support_email', defaultValue: '')
    required String supportEmail,
    @JsonKey(name: 'default_language', defaultValue: 'en')
    required String defaultLanguage,
    @JsonKey(name: 'default_region', defaultValue: 'US')
    required String defaultRegion,
    @JsonKey(name: 'watch_button_enabled_movies', defaultValue: false)
    required bool watchButtonEnabledMovies,
    @JsonKey(name: 'watch_button_enabled_tv', defaultValue: false)
    required bool watchButtonEnabledTv,
    @JsonKey(name: 'watch_base_url', defaultValue: '')
    required String watchBaseUrl,
  }) = _AppConfig;

  factory AppConfig.fromJson(Map<String, dynamic> json) =>
      _$AppConfigFromJson(json);
}
