import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mangabuddy/core/models/remote_app_config.dart';
import 'package:mangabuddy/features/ads/data/ads_config.dart';
import 'package:mangabuddy/core/network/tmdb_client.dart';
import 'package:mangabuddy/core/services/config_cache_service.dart';
import 'package:mangabuddy/features/movies/data/movies_repository.dart';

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
    final repository = AnimeRepository(
      Future.value(_config(movies: false)),
      client,
    );
    expect(await repository.getAnimeByCategory('popular'), {
      'results': <dynamic>[],
      'total_pages': 0,
    });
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
