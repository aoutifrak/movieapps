import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mangabuddy/core/config/remote_config_provider.dart';
import 'package:mangabuddy/core/theme/app_colors.dart';
import 'package:mangabuddy/features/ads/providers/ads_providers.dart';
import 'package:mangabuddy/features/startup/screens/force_update_screen.dart';
import 'package:mangabuddy/features/startup/screens/maintenance_screen.dart';
import 'package:mangabuddy/shared/widgets/error_view.dart';
import 'package:mangabuddy/shared/widgets/loading_indicator.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final configAsync = ref.watch(remoteConfigProvider);

    ref.listen(remoteConfigProvider, (prev, next) {
      next.whenOrNull(
        data: (_) {
          ref.read(adServiceProvider);
        },
      );
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: configAsync.when(
        loading: () => const LoadingIndicator(message: 'Loading...'),
        error:
            (error, stackTrace) => ErrorView(
              message:
                  'Failed to connect to server. Please check your connection.',
              onRetry: () => ref.invalidate(remoteConfigProvider),
            ),
        data: (config) {
          if (config.maintenanceMode) {
            return MaintenanceScreen(config: config);
          }

          if (config.forceUpdate) {
            return ForceUpdateScreen(config: config);
          }

          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.go('/home');
          });
          return const LoadingIndicator(message: 'Starting...');
        },
      ),
    );
  }
}
