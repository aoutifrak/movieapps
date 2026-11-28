import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:mangabuddy/core/config/config_cache_provider.dart';
import 'package:mangabuddy/core/config/remote_config_provider.dart';
import 'package:mangabuddy/features/favorites/providers/favorites_providers.dart';
import 'package:mangabuddy/features/search/data/recent_searches_service.dart';
import 'package:mangabuddy/features/settings/notification_settings.dart';
import 'package:mangabuddy/features/settings/widgets/clear_cache_dialog.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final configAsync = ref.watch(remoteConfigProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: configAsync.when(
        data:
            (config) => ListView(
              children: [
                const _SectionHeader(title: 'Notifications'),
                const NotificationSettings(),
                const _SectionHeader(title: 'Storage'),
                ListTile(
                  leading: const Icon(Icons.delete_outline_rounded),
                  title: const Text('Clear Cache'),
                  subtitle: const Text(
                    'Deletes all favorites, history, and cached data',
                  ),
                  onTap: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (_) => const ClearCacheDialog(),
                    );
                    if (confirmed == true) {
                      await ref.read(favoritesServiceProvider).clearAll();
                      await ref.read(recentlyViewedServiceProvider).clearAll();
                      await ref.read(recentSearchesProvider).clearAll();
                      await ref.read(configCacheServiceProvider).clearCache();
                      await DefaultCacheManager().emptyCache();
                      ref.invalidate(favoriteMoviesProvider);
                      ref.invalidate(favoriteTVShowsProvider);
                      ref.invalidate(recentlyViewedProvider);
                      ref.invalidate(recentSearchesProvider);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Cache cleared successfully'),
                          ),
                        );
                      }
                    }
                  },
                ),
                const _SectionHeader(title: 'Legal'),
                if (config.privacyPolicyUrl.isNotEmpty)
                  ListTile(
                    leading: const Icon(Icons.privacy_tip_outlined),
                    title: const Text('Privacy Policy'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _launchUrl(context, config.privacyPolicyUrl),
                  ),
                if (config.termsUrl.isNotEmpty)
                  ListTile(
                    leading: const Icon(Icons.privacy_tip_outlined),
                    title: const Text('Terms of Service'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _launchUrl(context, config.termsUrl),
                  ),
                const _SectionHeader(title: 'Support'),
                ListTile(
                  leading: const Icon(Icons.email_outlined),
                  title: const Text('Contact Support'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _contactSupport(context),
                ),
                const _SectionHeader(title: 'About'),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('عن قصة عشق الأصلي'),
                  subtitle: FutureBuilder<PackageInfo>(
                    future: PackageInfo.fromPlatform(),
                    builder: (context, snapshot) {
                      final version = snapshot.data?.version ?? '1.0.0';
                      return Text('Version $version');
                    },
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/about'),
                ),
              ],
            ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
      ),
    );
  }

  void _launchUrl(BuildContext context, String url) {
    try {
      launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Could not open link')));
      }
    }
  }

  void _contactSupport(BuildContext context) async {
    final packageInfo = await PackageInfo.fromPlatform();
    final version = packageInfo.version;
    final uri = Uri.parse(
      'mailto:support@youcine.app?subject=%D9%82%D8%B5%D8%A9%20%D8%B9%D8%B4%D9%82%20%D8%A7%D9%84%D8%A3%D8%B5%D9%84%D9%8A%20Support%20-%20v$version',
    );
    try {
      await launchUrl(uri);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('No email app found')));
      }
    }
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
