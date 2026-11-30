import 'dart:convert';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:goojara/core/models/remote_app_config.dart';
import 'package:goojara/features/ads/data/ads_config.dart';
import 'package:goojara/core/network/tmdb_client.dart';
import 'package:goojara/core/services/config_cache_service.dart';
import 'package:goojara/features/movies/data/movies_repository.dart';

RemoteAppConfig _config({
  String key = 'public-key',
  String base = 'https://api.themoviedb.org/3',
  bool movies = true,
  bool series = true,
}) => RemoteAppConfig(
  ads: AdsConfig.disabled(),
  moviesEnabled: movies,
  seriesEnabled: series,
  tmdbApiKey: key,
  tmdbBaseUrl: base,
  tmdbDirectModeEnabled: true,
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
    final repository = MoviesRepository(
      Future.value(_config(movies: false)),
      client,
    );
    expect(await repository.getMoviesByCategory('popular'), {
      'results': <dynamic>[],
      'total_pages': 0,
    });
  });
  test(
    'general movie and series requests inject the remote TMDB key',
    () async {
      SharedPreferences.setMockInitialValues({});
      final requests = <RequestOptions>[];
      final dio = Dio()..httpClientAdapter = _RecordingAdapter(requests);
      final client = TmdbClient(
        Future.value(_config()),
        ConfigCacheService(await SharedPreferences.getInstance()),
        dio: dio,
      );

      final response = await client.searchMulti('The Matrix');

      expect(response['results'], isEmpty);
      expect(requests.single.uri.path, '/3/search/multi');
      expect(requests.single.queryParameters['api_key'], 'public-key');
      expect(requests.single.queryParameters['query'], 'The Matrix');
    },
  );

  test('movie details are not restricted to anime metadata', () async {
    SharedPreferences.setMockInitialValues({});
    final dio =
        Dio()
          ..httpClientAdapter = _RecordingAdapter(
            [],
            body: {
              'id': 1,
              'title': 'General Drama',
              'genres': [
                {'id': 18, 'name': 'Drama'},
              ],
            },
          );
    final client = TmdbClient(
      Future.value(_config()),
      ConfigCacheService(await SharedPreferences.getInstance()),
      dio: dio,
    );

    expect((await client.movieDetail(1))['title'], 'General Drama');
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
}

class _RecordingAdapter implements HttpClientAdapter {
  final List<RequestOptions> requests;
  final Map<String, dynamic> body;

  _RecordingAdapter(
    this.requests, {
    this.body = const {'results': <dynamic>[]},
  });

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode(body),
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
