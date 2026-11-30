import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

import 'package:nineanime/core/config/firebase_runtime.dart';
import '../../firebase_options.dart';

abstract interface class AnalyticsSink {
  Future<void> logEvent(String name, {Map<String, Object>? parameters});

  Future<void> logScreenView(String screenName);
}

class FirebaseAnalyticsSink implements AnalyticsSink {
  final FirebaseAnalytics _analytics;

  FirebaseAnalyticsSink(this._analytics);

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) {
    return _analytics.logEvent(name: name, parameters: parameters);
  }

  @override
  Future<void> logScreenView(String screenName) {
    return _analytics.logScreenView(screenName: screenName);
  }
}

class MonitoringService {
  static AnalyticsSink? _sink;

  // These are intentionally type-name based so this classifier does not add
  // a dependency on packages that are only used by cached_network_image.
  static const Set<String> _recoverableExceptionTypeNames = <String>{
    'ClientException',
    'HttpException',
    'HttpExceptionWithStatus',
    'ImageCodecException',
    'NetworkImageLoadException',
    'SocketException',
  };

  static Future<void> initialize() async {
    if (!firebaseConfiguredForNineAnime) {
      if (kDebugMode) {
        debugPrint(
          '[Monitoring] Firebase disabled: no package-specific 9Anime config',
        );
      }
      return;
    }

    if (kIsWeb) {
      if (kDebugMode) {
        debugPrint(
          '[Monitoring] Skipped: Firebase web options are not configured',
        );
      }
      return;
    }

    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      _sink = FirebaseAnalyticsSink(FirebaseAnalytics.instance);
      // Firebase automatically records first_open for new installs. This
      // separate, PII-free event makes session volume easy to segment.
      await logEvent('app_session_start');

      FlutterError.onError = _handleFlutterError;

      PlatformDispatcher.instance.onError = (error, stack) {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        return true;
      };
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[Monitoring] Firebase initialization skipped: $e');
      }
    }
  }

  static FirebaseAnalytics get analytics => FirebaseAnalytics.instance;

  /// Returns true for framework errors that are expected when remote media
  /// cannot be fetched/decoded or when a layout reports an overflow.
  ///
  /// Keep this list narrow: all other Flutter errors remain fatal. Matching
  /// the exception type name avoids importing transitive cache/network
  /// packages, and the message checks only accept known image diagnostics.
  static bool isRecoverableFlutterError(FlutterErrorDetails details) {
    final exception = details.exception;
    if (_recoverableExceptionTypeNames.contains(
      exception.runtimeType.toString(),
    )) {
      return true;
    }

    final message = exception.toString().toLowerCase();
    if (exception is FlutterError &&
        message.contains('a renderflex overflowed by')) {
      return true;
    }

    return message.contains('invalid image uri') ||
        message.contains('invalid image url') ||
        message.contains('invalid image data') ||
        message.contains('failed to instantiate image codec');
  }

  static void _handleFlutterError(FlutterErrorDetails details) {
    if (isRecoverableFlutterError(details)) {
      // Do not attach Flutter diagnostic information or custom keys here:
      // those can contain URLs or other request context. The exception type
      // and originating stack are still useful for grouping
      // nonfatal failures without sending the exception's message or URI.
      unawaited(
        FirebaseCrashlytics.instance.recordError(
          'RecoverableFlutterError:${details.exception.runtimeType}',
          details.stack,
          fatal: false,
          printDetails: false,
        ),
      );
      return;
    }

    unawaited(FirebaseCrashlytics.instance.recordFlutterFatalError(details));
  }

  static void setSinkForTesting(AnalyticsSink? sink) => _sink = sink;

  static Future<void> logEvent(
    String name, {
    Map<String, Object>? parameters,
  }) async {
    final sink = _sink;
    if (sink == null) return;
    try {
      await sink.logEvent(name, parameters: parameters);
    } catch (e) {
      if (kDebugMode) debugPrint('[Analytics] $name skipped: $e');
    }
  }

  static Future<void> logScreenView(String screenName) async {
    final sink = _sink;
    if (sink == null) return;
    try {
      await sink.logScreenView(screenName);
    } catch (e) {
      if (kDebugMode) debugPrint('[Analytics] screen skipped: $e');
    }
  }
}
