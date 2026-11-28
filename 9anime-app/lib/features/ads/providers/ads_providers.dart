import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nineanime/core/config/remote_app_config_provider.dart';
import 'package:nineanime/features/ads/data/ads_config.dart';
import 'package:nineanime/features/ads/services/ad_service.dart';

/// Ads and runtime switches are intentionally sourced from one public document.
final adsConfigProvider = FutureProvider<AdsConfig>((ref) async {
  final runtime = await ref.watch(remoteAppConfigProvider.future);
  return runtime.ads;
});

final adServiceProvider = FutureProvider<AdService>((ref) async {
  final config = await ref.watch(adsConfigProvider.future);
  final service = AdService(config: config);
  ref.onDispose(service.dispose);
  await service.initialize();
  return service;
});
