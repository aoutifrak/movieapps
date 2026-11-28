import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:mangabuddy/core/models/app_config.dart';

part 'remote_config_provider.g.dart';

@riverpod
class RemoteConfig extends _$RemoteConfig {
  @override
  Future<AppConfig> build() async => const AppConfig(
    appName: 'Movie Catalog',
    appVersionLatest: '1.0.0',
    appVersionMin: '1.0.0',
    forceUpdate: false,
    maintenanceMode: false,
    maintenanceMessage: '',
    privacyPolicyUrl: '',
    termsUrl: '',
    supportEmail: '',
    defaultLanguage: 'en',
    defaultRegion: 'US',
    watchButtonEnabledMovies: false,
    watchButtonEnabledTv: false,
    watchBaseUrl: '',
  );

  Future<void> refresh() async => ref.invalidateSelf();
}
