import 'package:flutter/material.dart';
import 'package:mangabuddy/core/models/app_config.dart';
import 'package:mangabuddy/core/theme/app_colors.dart';

class MaintenanceScreen extends StatelessWidget {
  final AppConfig config;

  const MaintenanceScreen({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.construction, color: AppColors.accent, size: 80),
              const SizedBox(height: 24),
              Text(
                config.maintenanceMessage.isNotEmpty
                    ? config.maintenanceMessage
                    : 'We are improving the app. Please try again later.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
