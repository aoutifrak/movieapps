import 'package:adblocker_webview/adblocker_webview.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nineanime/core/config/firebase_runtime.dart';
import 'package:nineanime/core/monitoring/monitoring_service.dart';
import 'package:nineanime/core/notifications/background_handler.dart';
import 'package:nineanime/core/notifications/firebase_service.dart';
import 'package:nineanime/core/providers/shared_preferences_provider.dart';
import 'package:nineanime/core/router/app_router.dart';
import 'package:nineanime/core/theme/app_colors.dart';
import 'package:nineanime/core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (firebaseConfiguredForNineAnime) {
    try {
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    } catch (e) {
      if (kDebugMode) debugPrint('[FCM] Background handler skipped: $e');
    }
  }

  try {
    await MonitoringService.initialize();
  } catch (e) {
    if (kDebugMode) {
      debugPrint('[Monitoring] Firebase initialization skipped: $e');
    }
  }
  await dotenv.load(
    fileName: kReleaseMode ? '.env.production' : '.env.development',
  );
  await AdBlockerWebviewController.instance.initialize(
    FilterConfig(filterTypes: [FilterType.easyList, FilterType.adGuard]),
    [],
  );
  await Hive.initFlutter();
  await Hive.openBox<dynamic>('favorites');
  await Hive.openBox<dynamic>('recently_viewed');
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const DramacoolApp(),
    ),
  );
}

class DramacoolApp extends ConsumerStatefulWidget {
  const DramacoolApp({super.key});

  @override
  ConsumerState<DramacoolApp> createState() => _DramacoolAppState();
}

class _DramacoolAppState extends ConsumerState<DramacoolApp> {
  @override
  void initState() {
    super.initState();
    if (firebaseConfiguredForNineAnime) _initFcm();
  }

  Future<void> _initFcm() async {
    try {
      final fcmService = ref.read(firebaseNotificationServiceProvider);
      await fcmService.initialize();
      if (kDebugMode) {
        debugPrint('[FCM] Service initialized successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[FCM] Initialization skipped: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'HiAnime - Watch Anime',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      builder: (context, child) {
        if (!kIsWeb) return child ?? const SizedBox.shrink();
        return _WebPreviewShell(child: child ?? const SizedBox.shrink());
      },
      routerConfig: appRouter,
    );
  }
}

class _WebPreviewShell extends StatelessWidget {
  final Widget child;

  const _WebPreviewShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: Center(
        child: Container(
          width: 430,
          height: MediaQuery.sizeOf(context).height,
          decoration: BoxDecoration(
            color: AppColors.background,
            border: Border.symmetric(
              vertical: BorderSide(
                color: AppColors.border.withValues(alpha: 0.55),
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.45),
                blurRadius: 60,
                offset: const Offset(0, 24),
              ),
            ],
          ),
          clipBehavior: Clip.hardEdge,
          child: child,
        ),
      ),
    );
  }
}
