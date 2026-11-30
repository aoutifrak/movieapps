import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:mangabuddy/core/config/remote_app_config_provider.dart';
import 'package:mangabuddy/core/models/app_config.dart';

part 'remote_config_provider.g.dart';

@riverpod
class RemoteConfig extends _$RemoteConfig {
  @override
  Future<AppConfig> build() async {
    final runtime = await ref.watch(remoteAppConfigProvider.future);
    return AppConfig(
      appName: 'mangabuddy',
      appVersionLatest: '1.0.1',
      appVersionMin: '1.0.0',
      forceUpdate: false,
      maintenanceMode: false,
      maintenanceMessage: '',
      privacyPolicyUrl: '',
      termsUrl: '',
      supportEmail: '',
      defaultLanguage: 'en',
      defaultRegion: 'US',
      watchButtonEnabledMovies: runtime.watchMoviesEnabled,
      watchButtonEnabledTv: runtime.watchSeriesEnabled,
      watchBaseUrl: runtime.watchBaseUrl,
    );
  }

  Future<void> refresh() async => ref.invalidateSelf();
}
