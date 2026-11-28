// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppConfig _$AppConfigFromJson(Map<String, dynamic> json) => _AppConfig(
  appName: json['app_name'] as String,
  appVersionLatest: json['app_version_latest'] as String,
  appVersionMin: json['app_version_min'] as String,
  forceUpdate: json['force_update'] as bool? ?? false,
  maintenanceMode: json['maintenance_mode'] as bool? ?? false,
  maintenanceMessage: json['maintenance_message'] as String? ?? '',
  privacyPolicyUrl: json['privacy_policy_url'] as String? ?? '',
  termsUrl: json['terms_url'] as String? ?? '',
  supportEmail: json['support_email'] as String? ?? '',
  defaultLanguage: json['default_language'] as String? ?? 'en',
  defaultRegion: json['default_region'] as String? ?? 'US',
  watchButtonEnabledMovies:
      json['watch_button_enabled_movies'] as bool? ?? false,
  watchButtonEnabledTv: json['watch_button_enabled_tv'] as bool? ?? false,
  watchBaseUrl: json['watch_base_url'] as String? ?? '',
);

Map<String, dynamic> _$AppConfigToJson(_AppConfig instance) =>
    <String, dynamic>{
      'app_name': instance.appName,
      'app_version_latest': instance.appVersionLatest,
      'app_version_min': instance.appVersionMin,
      'force_update': instance.forceUpdate,
      'maintenance_mode': instance.maintenanceMode,
      'maintenance_message': instance.maintenanceMessage,
      'privacy_policy_url': instance.privacyPolicyUrl,
      'terms_url': instance.termsUrl,
      'support_email': instance.supportEmail,
      'default_language': instance.defaultLanguage,
      'default_region': instance.defaultRegion,
      'watch_button_enabled_movies': instance.watchButtonEnabledMovies,
      'watch_button_enabled_tv': instance.watchButtonEnabledTv,
      'watch_base_url': instance.watchBaseUrl,
    };
