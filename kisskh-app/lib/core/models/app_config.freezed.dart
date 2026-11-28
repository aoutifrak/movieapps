// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppConfig {

@JsonKey(name: 'app_name') String get appName;@JsonKey(name: 'app_version_latest') String get appVersionLatest;@JsonKey(name: 'app_version_min') String get appVersionMin;@JsonKey(name: 'force_update', defaultValue: false) bool get forceUpdate;@JsonKey(name: 'maintenance_mode', defaultValue: false) bool get maintenanceMode;@JsonKey(name: 'maintenance_message', defaultValue: '') String get maintenanceMessage;@JsonKey(name: 'privacy_policy_url', defaultValue: '') String get privacyPolicyUrl;@JsonKey(name: 'terms_url', defaultValue: '') String get termsUrl;@JsonKey(name: 'support_email', defaultValue: '') String get supportEmail;@JsonKey(name: 'default_language', defaultValue: 'en') String get defaultLanguage;@JsonKey(name: 'default_region', defaultValue: 'US') String get defaultRegion;@JsonKey(name: 'watch_button_enabled_movies', defaultValue: false) bool get watchButtonEnabledMovies;@JsonKey(name: 'watch_button_enabled_tv', defaultValue: false) bool get watchButtonEnabledTv;@JsonKey(name: 'watch_base_url', defaultValue: '') String get watchBaseUrl;
/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppConfigCopyWith<AppConfig> get copyWith => _$AppConfigCopyWithImpl<AppConfig>(this as AppConfig, _$identity);

  /// Serializes this AppConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppConfig&&(identical(other.appName, appName) || other.appName == appName)&&(identical(other.appVersionLatest, appVersionLatest) || other.appVersionLatest == appVersionLatest)&&(identical(other.appVersionMin, appVersionMin) || other.appVersionMin == appVersionMin)&&(identical(other.forceUpdate, forceUpdate) || other.forceUpdate == forceUpdate)&&(identical(other.maintenanceMode, maintenanceMode) || other.maintenanceMode == maintenanceMode)&&(identical(other.maintenanceMessage, maintenanceMessage) || other.maintenanceMessage == maintenanceMessage)&&(identical(other.privacyPolicyUrl, privacyPolicyUrl) || other.privacyPolicyUrl == privacyPolicyUrl)&&(identical(other.termsUrl, termsUrl) || other.termsUrl == termsUrl)&&(identical(other.supportEmail, supportEmail) || other.supportEmail == supportEmail)&&(identical(other.defaultLanguage, defaultLanguage) || other.defaultLanguage == defaultLanguage)&&(identical(other.defaultRegion, defaultRegion) || other.defaultRegion == defaultRegion)&&(identical(other.watchButtonEnabledMovies, watchButtonEnabledMovies) || other.watchButtonEnabledMovies == watchButtonEnabledMovies)&&(identical(other.watchButtonEnabledTv, watchButtonEnabledTv) || other.watchButtonEnabledTv == watchButtonEnabledTv)&&(identical(other.watchBaseUrl, watchBaseUrl) || other.watchBaseUrl == watchBaseUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,appName,appVersionLatest,appVersionMin,forceUpdate,maintenanceMode,maintenanceMessage,privacyPolicyUrl,termsUrl,supportEmail,defaultLanguage,defaultRegion,watchButtonEnabledMovies,watchButtonEnabledTv,watchBaseUrl);

@override
String toString() {
  return 'AppConfig(appName: $appName, appVersionLatest: $appVersionLatest, appVersionMin: $appVersionMin, forceUpdate: $forceUpdate, maintenanceMode: $maintenanceMode, maintenanceMessage: $maintenanceMessage, privacyPolicyUrl: $privacyPolicyUrl, termsUrl: $termsUrl, supportEmail: $supportEmail, defaultLanguage: $defaultLanguage, defaultRegion: $defaultRegion, watchButtonEnabledMovies: $watchButtonEnabledMovies, watchButtonEnabledTv: $watchButtonEnabledTv, watchBaseUrl: $watchBaseUrl)';
}


}

/// @nodoc
abstract mixin class $AppConfigCopyWith<$Res>  {
  factory $AppConfigCopyWith(AppConfig value, $Res Function(AppConfig) _then) = _$AppConfigCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'app_name') String appName,@JsonKey(name: 'app_version_latest') String appVersionLatest,@JsonKey(name: 'app_version_min') String appVersionMin,@JsonKey(name: 'force_update', defaultValue: false) bool forceUpdate,@JsonKey(name: 'maintenance_mode', defaultValue: false) bool maintenanceMode,@JsonKey(name: 'maintenance_message', defaultValue: '') String maintenanceMessage,@JsonKey(name: 'privacy_policy_url', defaultValue: '') String privacyPolicyUrl,@JsonKey(name: 'terms_url', defaultValue: '') String termsUrl,@JsonKey(name: 'support_email', defaultValue: '') String supportEmail,@JsonKey(name: 'default_language', defaultValue: 'en') String defaultLanguage,@JsonKey(name: 'default_region', defaultValue: 'US') String defaultRegion,@JsonKey(name: 'watch_button_enabled_movies', defaultValue: false) bool watchButtonEnabledMovies,@JsonKey(name: 'watch_button_enabled_tv', defaultValue: false) bool watchButtonEnabledTv,@JsonKey(name: 'watch_base_url', defaultValue: '') String watchBaseUrl
});




}
/// @nodoc
class _$AppConfigCopyWithImpl<$Res>
    implements $AppConfigCopyWith<$Res> {
  _$AppConfigCopyWithImpl(this._self, this._then);

  final AppConfig _self;
  final $Res Function(AppConfig) _then;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appName = null,Object? appVersionLatest = null,Object? appVersionMin = null,Object? forceUpdate = null,Object? maintenanceMode = null,Object? maintenanceMessage = null,Object? privacyPolicyUrl = null,Object? termsUrl = null,Object? supportEmail = null,Object? defaultLanguage = null,Object? defaultRegion = null,Object? watchButtonEnabledMovies = null,Object? watchButtonEnabledTv = null,Object? watchBaseUrl = null,}) {
  return _then(_self.copyWith(
appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,appVersionLatest: null == appVersionLatest ? _self.appVersionLatest : appVersionLatest // ignore: cast_nullable_to_non_nullable
as String,appVersionMin: null == appVersionMin ? _self.appVersionMin : appVersionMin // ignore: cast_nullable_to_non_nullable
as String,forceUpdate: null == forceUpdate ? _self.forceUpdate : forceUpdate // ignore: cast_nullable_to_non_nullable
as bool,maintenanceMode: null == maintenanceMode ? _self.maintenanceMode : maintenanceMode // ignore: cast_nullable_to_non_nullable
as bool,maintenanceMessage: null == maintenanceMessage ? _self.maintenanceMessage : maintenanceMessage // ignore: cast_nullable_to_non_nullable
as String,privacyPolicyUrl: null == privacyPolicyUrl ? _self.privacyPolicyUrl : privacyPolicyUrl // ignore: cast_nullable_to_non_nullable
as String,termsUrl: null == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String,supportEmail: null == supportEmail ? _self.supportEmail : supportEmail // ignore: cast_nullable_to_non_nullable
as String,defaultLanguage: null == defaultLanguage ? _self.defaultLanguage : defaultLanguage // ignore: cast_nullable_to_non_nullable
as String,defaultRegion: null == defaultRegion ? _self.defaultRegion : defaultRegion // ignore: cast_nullable_to_non_nullable
as String,watchButtonEnabledMovies: null == watchButtonEnabledMovies ? _self.watchButtonEnabledMovies : watchButtonEnabledMovies // ignore: cast_nullable_to_non_nullable
as bool,watchButtonEnabledTv: null == watchButtonEnabledTv ? _self.watchButtonEnabledTv : watchButtonEnabledTv // ignore: cast_nullable_to_non_nullable
as bool,watchBaseUrl: null == watchBaseUrl ? _self.watchBaseUrl : watchBaseUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AppConfig].
extension AppConfigPatterns on AppConfig {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppConfig value)  $default,){
final _that = this;
switch (_that) {
case _AppConfig():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'app_name')  String appName, @JsonKey(name: 'app_version_latest')  String appVersionLatest, @JsonKey(name: 'app_version_min')  String appVersionMin, @JsonKey(name: 'force_update', defaultValue: false)  bool forceUpdate, @JsonKey(name: 'maintenance_mode', defaultValue: false)  bool maintenanceMode, @JsonKey(name: 'maintenance_message', defaultValue: '')  String maintenanceMessage, @JsonKey(name: 'privacy_policy_url', defaultValue: '')  String privacyPolicyUrl, @JsonKey(name: 'terms_url', defaultValue: '')  String termsUrl, @JsonKey(name: 'support_email', defaultValue: '')  String supportEmail, @JsonKey(name: 'default_language', defaultValue: 'en')  String defaultLanguage, @JsonKey(name: 'default_region', defaultValue: 'US')  String defaultRegion, @JsonKey(name: 'watch_button_enabled_movies', defaultValue: false)  bool watchButtonEnabledMovies, @JsonKey(name: 'watch_button_enabled_tv', defaultValue: false)  bool watchButtonEnabledTv, @JsonKey(name: 'watch_base_url', defaultValue: '')  String watchBaseUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that.appName,_that.appVersionLatest,_that.appVersionMin,_that.forceUpdate,_that.maintenanceMode,_that.maintenanceMessage,_that.privacyPolicyUrl,_that.termsUrl,_that.supportEmail,_that.defaultLanguage,_that.defaultRegion,_that.watchButtonEnabledMovies,_that.watchButtonEnabledTv,_that.watchBaseUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'app_name')  String appName, @JsonKey(name: 'app_version_latest')  String appVersionLatest, @JsonKey(name: 'app_version_min')  String appVersionMin, @JsonKey(name: 'force_update', defaultValue: false)  bool forceUpdate, @JsonKey(name: 'maintenance_mode', defaultValue: false)  bool maintenanceMode, @JsonKey(name: 'maintenance_message', defaultValue: '')  String maintenanceMessage, @JsonKey(name: 'privacy_policy_url', defaultValue: '')  String privacyPolicyUrl, @JsonKey(name: 'terms_url', defaultValue: '')  String termsUrl, @JsonKey(name: 'support_email', defaultValue: '')  String supportEmail, @JsonKey(name: 'default_language', defaultValue: 'en')  String defaultLanguage, @JsonKey(name: 'default_region', defaultValue: 'US')  String defaultRegion, @JsonKey(name: 'watch_button_enabled_movies', defaultValue: false)  bool watchButtonEnabledMovies, @JsonKey(name: 'watch_button_enabled_tv', defaultValue: false)  bool watchButtonEnabledTv, @JsonKey(name: 'watch_base_url', defaultValue: '')  String watchBaseUrl)  $default,) {final _that = this;
switch (_that) {
case _AppConfig():
return $default(_that.appName,_that.appVersionLatest,_that.appVersionMin,_that.forceUpdate,_that.maintenanceMode,_that.maintenanceMessage,_that.privacyPolicyUrl,_that.termsUrl,_that.supportEmail,_that.defaultLanguage,_that.defaultRegion,_that.watchButtonEnabledMovies,_that.watchButtonEnabledTv,_that.watchBaseUrl);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'app_name')  String appName, @JsonKey(name: 'app_version_latest')  String appVersionLatest, @JsonKey(name: 'app_version_min')  String appVersionMin, @JsonKey(name: 'force_update', defaultValue: false)  bool forceUpdate, @JsonKey(name: 'maintenance_mode', defaultValue: false)  bool maintenanceMode, @JsonKey(name: 'maintenance_message', defaultValue: '')  String maintenanceMessage, @JsonKey(name: 'privacy_policy_url', defaultValue: '')  String privacyPolicyUrl, @JsonKey(name: 'terms_url', defaultValue: '')  String termsUrl, @JsonKey(name: 'support_email', defaultValue: '')  String supportEmail, @JsonKey(name: 'default_language', defaultValue: 'en')  String defaultLanguage, @JsonKey(name: 'default_region', defaultValue: 'US')  String defaultRegion, @JsonKey(name: 'watch_button_enabled_movies', defaultValue: false)  bool watchButtonEnabledMovies, @JsonKey(name: 'watch_button_enabled_tv', defaultValue: false)  bool watchButtonEnabledTv, @JsonKey(name: 'watch_base_url', defaultValue: '')  String watchBaseUrl)?  $default,) {final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that.appName,_that.appVersionLatest,_that.appVersionMin,_that.forceUpdate,_that.maintenanceMode,_that.maintenanceMessage,_that.privacyPolicyUrl,_that.termsUrl,_that.supportEmail,_that.defaultLanguage,_that.defaultRegion,_that.watchButtonEnabledMovies,_that.watchButtonEnabledTv,_that.watchBaseUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppConfig implements AppConfig {
  const _AppConfig({@JsonKey(name: 'app_name') required this.appName, @JsonKey(name: 'app_version_latest') required this.appVersionLatest, @JsonKey(name: 'app_version_min') required this.appVersionMin, @JsonKey(name: 'force_update', defaultValue: false) required this.forceUpdate, @JsonKey(name: 'maintenance_mode', defaultValue: false) required this.maintenanceMode, @JsonKey(name: 'maintenance_message', defaultValue: '') required this.maintenanceMessage, @JsonKey(name: 'privacy_policy_url', defaultValue: '') required this.privacyPolicyUrl, @JsonKey(name: 'terms_url', defaultValue: '') required this.termsUrl, @JsonKey(name: 'support_email', defaultValue: '') required this.supportEmail, @JsonKey(name: 'default_language', defaultValue: 'en') required this.defaultLanguage, @JsonKey(name: 'default_region', defaultValue: 'US') required this.defaultRegion, @JsonKey(name: 'watch_button_enabled_movies', defaultValue: false) required this.watchButtonEnabledMovies, @JsonKey(name: 'watch_button_enabled_tv', defaultValue: false) required this.watchButtonEnabledTv, @JsonKey(name: 'watch_base_url', defaultValue: '') required this.watchBaseUrl});
  factory _AppConfig.fromJson(Map<String, dynamic> json) => _$AppConfigFromJson(json);

@override@JsonKey(name: 'app_name') final  String appName;
@override@JsonKey(name: 'app_version_latest') final  String appVersionLatest;
@override@JsonKey(name: 'app_version_min') final  String appVersionMin;
@override@JsonKey(name: 'force_update', defaultValue: false) final  bool forceUpdate;
@override@JsonKey(name: 'maintenance_mode', defaultValue: false) final  bool maintenanceMode;
@override@JsonKey(name: 'maintenance_message', defaultValue: '') final  String maintenanceMessage;
@override@JsonKey(name: 'privacy_policy_url', defaultValue: '') final  String privacyPolicyUrl;
@override@JsonKey(name: 'terms_url', defaultValue: '') final  String termsUrl;
@override@JsonKey(name: 'support_email', defaultValue: '') final  String supportEmail;
@override@JsonKey(name: 'default_language', defaultValue: 'en') final  String defaultLanguage;
@override@JsonKey(name: 'default_region', defaultValue: 'US') final  String defaultRegion;
@override@JsonKey(name: 'watch_button_enabled_movies', defaultValue: false) final  bool watchButtonEnabledMovies;
@override@JsonKey(name: 'watch_button_enabled_tv', defaultValue: false) final  bool watchButtonEnabledTv;
@override@JsonKey(name: 'watch_base_url', defaultValue: '') final  String watchBaseUrl;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppConfigCopyWith<_AppConfig> get copyWith => __$AppConfigCopyWithImpl<_AppConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppConfig&&(identical(other.appName, appName) || other.appName == appName)&&(identical(other.appVersionLatest, appVersionLatest) || other.appVersionLatest == appVersionLatest)&&(identical(other.appVersionMin, appVersionMin) || other.appVersionMin == appVersionMin)&&(identical(other.forceUpdate, forceUpdate) || other.forceUpdate == forceUpdate)&&(identical(other.maintenanceMode, maintenanceMode) || other.maintenanceMode == maintenanceMode)&&(identical(other.maintenanceMessage, maintenanceMessage) || other.maintenanceMessage == maintenanceMessage)&&(identical(other.privacyPolicyUrl, privacyPolicyUrl) || other.privacyPolicyUrl == privacyPolicyUrl)&&(identical(other.termsUrl, termsUrl) || other.termsUrl == termsUrl)&&(identical(other.supportEmail, supportEmail) || other.supportEmail == supportEmail)&&(identical(other.defaultLanguage, defaultLanguage) || other.defaultLanguage == defaultLanguage)&&(identical(other.defaultRegion, defaultRegion) || other.defaultRegion == defaultRegion)&&(identical(other.watchButtonEnabledMovies, watchButtonEnabledMovies) || other.watchButtonEnabledMovies == watchButtonEnabledMovies)&&(identical(other.watchButtonEnabledTv, watchButtonEnabledTv) || other.watchButtonEnabledTv == watchButtonEnabledTv)&&(identical(other.watchBaseUrl, watchBaseUrl) || other.watchBaseUrl == watchBaseUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,appName,appVersionLatest,appVersionMin,forceUpdate,maintenanceMode,maintenanceMessage,privacyPolicyUrl,termsUrl,supportEmail,defaultLanguage,defaultRegion,watchButtonEnabledMovies,watchButtonEnabledTv,watchBaseUrl);

@override
String toString() {
  return 'AppConfig(appName: $appName, appVersionLatest: $appVersionLatest, appVersionMin: $appVersionMin, forceUpdate: $forceUpdate, maintenanceMode: $maintenanceMode, maintenanceMessage: $maintenanceMessage, privacyPolicyUrl: $privacyPolicyUrl, termsUrl: $termsUrl, supportEmail: $supportEmail, defaultLanguage: $defaultLanguage, defaultRegion: $defaultRegion, watchButtonEnabledMovies: $watchButtonEnabledMovies, watchButtonEnabledTv: $watchButtonEnabledTv, watchBaseUrl: $watchBaseUrl)';
}


}

/// @nodoc
abstract mixin class _$AppConfigCopyWith<$Res> implements $AppConfigCopyWith<$Res> {
  factory _$AppConfigCopyWith(_AppConfig value, $Res Function(_AppConfig) _then) = __$AppConfigCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'app_name') String appName,@JsonKey(name: 'app_version_latest') String appVersionLatest,@JsonKey(name: 'app_version_min') String appVersionMin,@JsonKey(name: 'force_update', defaultValue: false) bool forceUpdate,@JsonKey(name: 'maintenance_mode', defaultValue: false) bool maintenanceMode,@JsonKey(name: 'maintenance_message', defaultValue: '') String maintenanceMessage,@JsonKey(name: 'privacy_policy_url', defaultValue: '') String privacyPolicyUrl,@JsonKey(name: 'terms_url', defaultValue: '') String termsUrl,@JsonKey(name: 'support_email', defaultValue: '') String supportEmail,@JsonKey(name: 'default_language', defaultValue: 'en') String defaultLanguage,@JsonKey(name: 'default_region', defaultValue: 'US') String defaultRegion,@JsonKey(name: 'watch_button_enabled_movies', defaultValue: false) bool watchButtonEnabledMovies,@JsonKey(name: 'watch_button_enabled_tv', defaultValue: false) bool watchButtonEnabledTv,@JsonKey(name: 'watch_base_url', defaultValue: '') String watchBaseUrl
});




}
/// @nodoc
class __$AppConfigCopyWithImpl<$Res>
    implements _$AppConfigCopyWith<$Res> {
  __$AppConfigCopyWithImpl(this._self, this._then);

  final _AppConfig _self;
  final $Res Function(_AppConfig) _then;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appName = null,Object? appVersionLatest = null,Object? appVersionMin = null,Object? forceUpdate = null,Object? maintenanceMode = null,Object? maintenanceMessage = null,Object? privacyPolicyUrl = null,Object? termsUrl = null,Object? supportEmail = null,Object? defaultLanguage = null,Object? defaultRegion = null,Object? watchButtonEnabledMovies = null,Object? watchButtonEnabledTv = null,Object? watchBaseUrl = null,}) {
  return _then(_AppConfig(
appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,appVersionLatest: null == appVersionLatest ? _self.appVersionLatest : appVersionLatest // ignore: cast_nullable_to_non_nullable
as String,appVersionMin: null == appVersionMin ? _self.appVersionMin : appVersionMin // ignore: cast_nullable_to_non_nullable
as String,forceUpdate: null == forceUpdate ? _self.forceUpdate : forceUpdate // ignore: cast_nullable_to_non_nullable
as bool,maintenanceMode: null == maintenanceMode ? _self.maintenanceMode : maintenanceMode // ignore: cast_nullable_to_non_nullable
as bool,maintenanceMessage: null == maintenanceMessage ? _self.maintenanceMessage : maintenanceMessage // ignore: cast_nullable_to_non_nullable
as String,privacyPolicyUrl: null == privacyPolicyUrl ? _self.privacyPolicyUrl : privacyPolicyUrl // ignore: cast_nullable_to_non_nullable
as String,termsUrl: null == termsUrl ? _self.termsUrl : termsUrl // ignore: cast_nullable_to_non_nullable
as String,supportEmail: null == supportEmail ? _self.supportEmail : supportEmail // ignore: cast_nullable_to_non_nullable
as String,defaultLanguage: null == defaultLanguage ? _self.defaultLanguage : defaultLanguage // ignore: cast_nullable_to_non_nullable
as String,defaultRegion: null == defaultRegion ? _self.defaultRegion : defaultRegion // ignore: cast_nullable_to_non_nullable
as String,watchButtonEnabledMovies: null == watchButtonEnabledMovies ? _self.watchButtonEnabledMovies : watchButtonEnabledMovies // ignore: cast_nullable_to_non_nullable
as bool,watchButtonEnabledTv: null == watchButtonEnabledTv ? _self.watchButtonEnabledTv : watchButtonEnabledTv // ignore: cast_nullable_to_non_nullable
as bool,watchBaseUrl: null == watchBaseUrl ? _self.watchBaseUrl : watchBaseUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
