import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nineanime/core/models/remote_app_config.dart';
import 'package:nineanime/features/ads/data/ads_config.dart';
import 'package:nineanime/core/network/tmdb_client.dart';
import 'package:nineanime/core/services/config_cache_service.dart';
import 'package:nineanime/features/movies/data/movies_repository.dart';

RemoteAppConfig _config({
  String key = 'public-key',
  String base = 'https://api.themoviedb.org/3',
  bool movies = true,
  bool series = true,
  bool directMode = true,
}) => RemoteAppConfig(
  ads: AdsConfig.disabled(),
  moviesEnabled: movies,
  seriesEnabled: series,
  tmdbApiKey: key,
  tmdbBaseUrl: base,
  tmdbDirectModeEnabled: directMode,
  watchMoviesEnabled: false,
  watchSeriesEnabled: false,
  watchBaseUrl: '',
);
void main() {
  test('TMDB host validation rejects arbitrary hosts', () async {
    SharedPreferences.setMockInitialValues({});
    final dio = Dio()..httpClientAdapter = _FailingAdapter();
    final client = TmdbClient(
      Future.value(_config(base: 'https://example.com/3')),
      ConfigCacheService(await SharedPreferences.getInstance()),
      dio: dio,
    );
    expect(
      () => client.movieCategory('popular'),
      throwsA(isA<FormatException>()),
    );
  });
  test('disabled movie feature prevents requests', () async {
    SharedPreferences.setMockInitialValues({});
    final dio = Dio()..httpClientAdapter = _FailingAdapter();
    final client = TmdbClient(
      Future.value(_config(movies: false)),
      ConfigCacheService(await SharedPreferences.getInstance()),
      dio: dio,
    );
    final repository = AnimeRepository(
      Future.value(_config(movies: false)),
      client,
    );
    expect(await repository.getAnimeByCategory('popular'), {
      'results': <dynamic>[],
      'total_pages': 0,
    });
  });
  test('disabled direct mode fails closed before Dio request', () async {
    SharedPreferences.setMockInitialValues({});
    final dio = Dio()..httpClientAdapter = _FailingAdapter();
    final client = TmdbClient(
      Future.value(_config(directMode: false)),
      ConfigCacheService(await SharedPreferences.getInstance()),
      dio: dio,
    );
    expect(() => client.movieCategory('popular'), throwsA(isA<StateError>()));
  });

  test('missing key fails closed before Dio request', () async {
    SharedPreferences.setMockInitialValues({});
    final dio = Dio()..httpClientAdapter = _FailingAdapter();
    final client = TmdbClient(
      Future.value(_config(key: '')),
      ConfigCacheService(await SharedPreferences.getInstance()),
      dio: dio,
    );
    expect(() => client.movieCategory('popular'), throwsA(isA<StateError>()));
  });

  test(
    'injects the configured API key into a validated TMDB request',
    () async {
      SharedPreferences.setMockInitialValues({});
      final requests = <RequestOptions>[];
      final dio = Dio()..httpClientAdapter = _CapturingAdapter(requests);
      final client = TmdbClient(
        Future.value(_config()),
        ConfigCacheService(await SharedPreferences.getInstance()),
        dio: dio,
      );

      final response = await client.movieCategory('popular');

      expect(response['results'], isEmpty);
      expect(requests.single.uri.host, 'api.themoviedb.org');
      expect(requests.single.uri.path, '/3/discover/movie');
      expect(requests.single.queryParameters['api_key'], 'public-key');
      expect(requests.single.queryParameters['with_genres'], '16');
      expect(
        requests.single.uri.queryParameters['with_original_language'],
        'ja',
      );
    },
  );
}

class _CapturingAdapter implements HttpClientAdapter {
  final List<RequestOptions> requests;

  _CapturingAdapter(this.requests);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      '{"results":[]}',
      200,
      headers: {
        'content-type': ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _FailingAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => throw StateError('network should not be called');
  @override
  void close({bool force = false}) {}
}
