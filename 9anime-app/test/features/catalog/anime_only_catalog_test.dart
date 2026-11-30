import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nineanime/core/models/remote_app_config.dart';
import 'package:nineanime/core/network/tmdb_client.dart';
import 'package:nineanime/core/policy/anime_content_policy.dart';
import 'package:nineanime/core/services/config_cache_service.dart';
import 'package:nineanime/features/ads/data/ads_config.dart';
import 'package:nineanime/features/movies/data/movies_repository.dart';
import 'package:nineanime/features/search/data/search_repository.dart';
import 'package:nineanime/features/tv/data/tv_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

RemoteAppConfig _config() => RemoteAppConfig(
  ads: AdsConfig.disabled(),
  moviesEnabled: true,
  seriesEnabled: true,
  tmdbApiKey: 'public-key',
  tmdbBaseUrl: 'https://api.themoviedb.org/3',
  tmdbDirectModeEnabled: true,
  watchMoviesEnabled: false,
  watchSeriesEnabled: false,
  watchBaseUrl: '',
);

Future<TmdbClient> _client(_ResponseAdapter adapter) async {
  SharedPreferences.setMockInitialValues({});
  return TmdbClient(
    Future.value(_config()),
    ConfigCacheService(await SharedPreferences.getInstance()),
    dio: Dio()..httpClientAdapter = adapter,
  );
}

void main() {
  test(
    'every movie and TV category uses constrained discover endpoints',
    () async {
      final requests = <RequestOptions>[];
      final client = await _client(_ResponseAdapter(requests));
      const movieCategories = [
        'trending',
        'popular',
        'top_rated',
        'upcoming',
        'now_playing',
      ];
      const tvCategories = [
        'trending',
        'popular',
        'top_rated',
        'airing_today',
        'on_the_air',
      ];

      for (var index = 0; index < movieCategories.length; index++) {
        await client.movieCategory(movieCategories[index], page: index + 1);
      }
      for (var index = 0; index < tvCategories.length; index++) {
        await client.tvCategory(tvCategories[index], page: index + 1);
      }

      expect(requests, hasLength(10));
      for (final request in requests) {
        expect(request.uri.path, anyOf('/3/discover/movie', '/3/discover/tv'));
        expect(request.queryParameters['with_genres'], '16');
        expect(request.queryParameters['with_original_language'], 'ja');
        expect(request.queryParameters['page'], greaterThan(0));
      }
    },
  );

  test('category queries preserve sort and date semantics', () {
    final now = DateTime.utc(2026, 5, 10);
    expect(
      AnimeContentPolicy.categoryQuery(
        mediaType: 'movie',
        category: 'upcoming',
        now: now,
      ),
      containsPair('primary_release_date.gte', '2026-05-10'),
    );
    expect(
      AnimeContentPolicy.categoryQuery(
        mediaType: 'movie',
        category: 'top-rated',
        now: now,
      ),
      containsPair('sort_by', 'vote_average.desc'),
    );
    expect(
      AnimeContentPolicy.categoryQuery(
        mediaType: 'tv',
        category: 'airing-today',
        now: now,
      ),
      allOf(
        containsPair('first_air_date.gte', '2026-05-10'),
        containsPair('first_air_date.lte', '2026-05-10'),
      ),
    );
    expect(
      AnimeContentPolicy.categoryQuery(
        mediaType: 'tv',
        category: 'on-the-air',
        now: now,
      ),
      containsPair('first_air_date.gte', '2026-04-10'),
    );
  });

  test('anime filtering requires Animation and Japanese original language', () {
    final results = AnimeContentPolicy.filterAnimeMaps([
      {
        'id': 1,
        'genre_ids': [16],
        'original_language': 'ja',
      },
      {
        'id': 2,
        'genre_ids': [16],
        'original_language': 'en',
      },
      {
        'id': 3,
        'genre_ids': [18],
        'original_language': 'ja',
      },
      {
        'id': 4,
        'genre_ids': [16, 18],
        'original_language': 'ja',
      },
    ]);

    expect(results.map((item) => item['id']), [1, 4]);
  });

  test('mixed search results exclude people and non-anime titles', () async {
    final client = await _client(
      _ResponseAdapter(
        [],
        body: {
          'results': [
            {
              'id': 1,
              'media_type': 'movie',
              'genre_ids': [16],
              'original_language': 'ja',
            },
            {
              'id': 2,
              'media_type': 'tv',
              'genre_ids': [16],
              'original_language': 'ja',
            },
            {'id': 3, 'media_type': 'person'},
            {
              'id': 4,
              'media_type': 'movie',
              'genre_ids': [18],
              'original_language': 'ja',
            },
          ],
        },
      ),
    );
    final results = await SearchRepository(
      Future.value(_config()),
      client,
    ).searchMulti('one piece');

    expect((results['results'] as List).map((item) => item['id']), [1, 2]);
  });

  test('recommendations are filtered before model parsing', () async {
    final client = await _client(
      _ResponseAdapter(
        [],
        body: {
          'results': [
            {
              'id': 1,
              'title': 'Anime Movie',
              'genre_ids': [16],
              'original_language': 'ja',
            },
            {
              'id': 2,
              'title': 'Foreign Movie',
              'genre_ids': [16],
              'original_language': 'en',
            },
          ],
        },
      ),
    );
    final results = await AnimeRepository(
      Future.value(_config()),
      client,
    ).getMovieRecommendations(1);

    expect(results.map((movie) => movie.id), [1]);

    final tvClient = await _client(
      _ResponseAdapter(
        [],
        body: {
          'results': [
            {
              'id': 3,
              'name': 'Anime Series',
              'genre_ids': [16],
              'original_language': 'ja',
            },
            {
              'id': 4,
              'name': 'Foreign Series',
              'genre_ids': [16],
              'original_language': 'en',
            },
          ],
        },
      ),
    );
    final tvResults = await TVRepository(
      Future.value(_config()),
      tvClient,
    ).getTVRecommendations(1);

    expect(tvResults.map((show) => show.id), [3]);
  });

  test('movie and TV details fail closed unless they are anime', () async {
    final client = await _client(
      _ResponseAdapter(
        [],
        body: {
          'id': 1,
          'title': 'Not Anime',
          'name': 'Not Anime',
          'genres': [
            {'id': 18, 'name': 'Drama'},
          ],
          'original_language': 'en',
        },
      ),
    );

    expect(client.movieDetail(1), throwsA(isA<StateError>()));
    expect(client.tvDetail(1), throwsA(isA<StateError>()));
  });
}

class _ResponseAdapter implements HttpClientAdapter {
  final List<RequestOptions> requests;
  final Map<String, dynamic> body;

  _ResponseAdapter(
    this.requests, {
    this.body = const <String, dynamic>{'results': <dynamic>[]},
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
