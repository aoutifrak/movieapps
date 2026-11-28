import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mangabuddy/features/movies/data/movies_repository.dart';

import '../../mocks.dart';

void main() {
  late MoviesRepository realRepo;
  late MockApiClient mockApiClient;

  setUp(() {
    mockApiClient = MockApiClient();
    realRepo = MoviesRepository(mockApiClient);
  });

  group('FL-06: Movie Detail', () {
    test(
      'MoviesRepository.getMovieDetail returns parsed movie detail',
      () async {
        final detailJson = {
          'id': 1,
          'title': 'Sample Movie Title',
          'vote_average': 8.5,
          'vote_count': 1000,
          'runtime': 120,
          'overview': 'A great movie about testing.',
          'release_date': '2024-01-01',
          'poster_path': '/poster.jpg',
          'backdrop_path': '/backdrop.jpg',
        };

        when(
          () => mockApiClient.get('/api/movies/1'),
        ).thenAnswer((_) async => detailJson);

        final detail = await realRepo.getMovieDetail(1);

        expect(detail.id, 1);
        expect(detail.title, 'Sample Movie Title');
        expect(detail.voteAverage, 8.5);
        expect(detail.overview, 'A great movie about testing.');
      },
    );

    test('MoviesRepository.getMovieCredits returns cast list', () async {
      when(() => mockApiClient.get('/api/movies/1/credits')).thenAnswer(
        (_) async => {
          'cast': [
            {
              'id': 101,
              'name': 'Actor One',
              'character': 'Hero',
              'order': 0,
              'profile_path': '/actor.jpg',
            },
          ],
        },
      );

      final credits = await realRepo.getMovieCredits(1);

      expect(credits.length, 1);
      expect(credits[0].name, 'Actor One');
      expect(credits[0].character, 'Hero');
    });

    test(
      'MoviesRepository.getMovieRecommendations returns movie list',
      () async {
        when(
          () => mockApiClient.get('/api/movies/1/recommendations'),
        ).thenAnswer(
          (_) async => {
            'results': [
              {'id': 2, 'title': 'Recommended Movie', 'vote_average': 7.0},
            ],
          },
        );

        final recs = await realRepo.getMovieRecommendations(1);

        expect(recs.length, 1);
        expect(recs[0].title, 'Recommended Movie');
      },
    );
  });
}
