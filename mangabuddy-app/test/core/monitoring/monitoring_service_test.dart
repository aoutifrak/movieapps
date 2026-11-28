import 'package:mangabuddy/core/monitoring/monitoring_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() => MonitoringService.setSinkForTesting(null));

  group('Flutter error classification', () {
    test('recognizes remote image/network failures as recoverable', () {
      final recoverable = <Object>[
        Exception('Invalid image data'),
        ArgumentError('Invalid image URI'),
        NetworkImageLoadException(
          statusCode: 404,
          uri: Uri.parse('https://example.test/poster.jpg'),
        ),
      ];

      for (final exception in recoverable) {
        expect(
          MonitoringService.isRecoverableFlutterError(
            FlutterErrorDetails(exception: exception),
          ),
          isTrue,
          reason: exception.toString(),
        );
      }
    });

    test('recognizes RenderFlex overflow diagnostics as recoverable', () {
      expect(
        MonitoringService.isRecoverableFlutterError(
          FlutterErrorDetails(
            exception: FlutterError(
              'A RenderFlex overflowed by 8.0 pixels on the right.',
            ),
          ),
        ),
        isTrue,
      );
    });

    test('keeps unrelated Flutter errors fatal', () {
      expect(
        MonitoringService.isRecoverableFlutterError(
          FlutterErrorDetails(exception: FlutterError('Application failure')),
        ),
        isFalse,
      );
      expect(
        MonitoringService.isRecoverableFlutterError(
          FlutterErrorDetails(exception: StateError('Application failure')),
        ),
        isFalse,
      );
    });
  });

  test(
    'forwards PII-free events and screen views to the analytics sink',
    () async {
      final sink = _FakeAnalyticsSink();
      MonitoringService.setSinkForTesting(sink);

      await MonitoringService.logEvent(
        'content_opened',
        parameters: {'content_type': 'movie', 'content_id': '42'},
      );
      await MonitoringService.logScreenView('home');

      expect(sink.events.single.name, 'content_opened');
      expect(sink.events.single.parameters, {
        'content_type': 'movie',
        'content_id': '42',
      });
      expect(sink.screens.single, 'home');
    },
  );

  group('MonitoringService fail-soft', () {
    test(
      'initialize() completes when Firebase is unavailable (default host)',
      () async {
        debugDefaultTargetPlatformOverride = null;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);

        await expectLater(MonitoringService.initialize(), completes);
      },
    );

    test(
      'initialize() completes when Firebase platform channel is unavailable',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);

        await expectLater(MonitoringService.initialize(), completes);
      },
    );
  });
}

class _FakeAnalyticsSink implements AnalyticsSink {
  final events = <({String name, Map<String, Object>? parameters})>[];
  final screens = <String>[];

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    events.add((name: name, parameters: parameters));
  }

  @override
  Future<void> logScreenView(String screenName) async {
    screens.add(screenName);
  }
}
