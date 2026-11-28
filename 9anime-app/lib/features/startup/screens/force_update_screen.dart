import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:nineanime/core/models/app_config.dart';
import 'package:nineanime/core/theme/app_colors.dart';

class ForceUpdateScreen extends StatelessWidget {
  final AppConfig config;

  const ForceUpdateScreen({super.key, required this.config});

  Future<void> _openStore() async {
    const playStoreUrl =
        'https://play.google.com/store/apps/details?id=com.nineanime.watchanimeonline';
    await launchUrl(
      Uri.parse(playStoreUrl),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.system_update,
                color: Colors.orangeAccent,
                size: 72,
              ),
              const SizedBox(height: 20),
              const Text(
                'Update Required',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'A new version of ${config.appName} is required to continue.',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                'Latest version: ${config.appVersionLatest}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white54),
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: _openStore,
                child: const Text('Update Now'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
