import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mangabuddy/features/home/data/home_repository.dart';
import 'package:mangabuddy/features/tv/data/tv_repository.dart';

import '../../mocks.dart';

void main() {
  late HomeRepository realHomeRepo;
  late TVRepository realTVRepo;
  late MockApiClient mockApiClient;

  setUp(() {
    mockApiClient = MockApiClient();
    realHomeRepo = HomeRepository(mockApiClient);
    realTVRepo = TVRepository(mockApiClient);
  });

  group('FL-05: Home Repository', () {
    test('HomeRepository.getTrendingMovies returns parsed movies', () async {
      final movieJson = {
        'results': [
          {
            'id': 1,
            'title': 'Test Movie',
            'vote_average': 7.5,
            'poster_path': '/test.jpg',
            'release_date': '2024-01-01',
            'overview': 'A test movie.',
          },
        ],
      };

      when(
        () => mockApiClient.get('/api/movies/trending'),
      ).thenAnswer((_) async => movieJson);

      final movies = await realHomeRepo.getTrendingMovies();

      expect(movies.length, 1);
      expect(movies[0].id, 1);
      expect(movies[0].title, 'Test Movie');
      expect(movies[0].voteAverage, 7.5);
    });

    test('HomeRepository.getPopularMovies returns parsed movies', () async {
      final movieJson = {
        'results': [
          {
            'id': 2,
            'title': 'Popular Movie',
            'vote_average': 8.0,
            'poster_path': '/popular.jpg',
          },
        ],
      };

      when(
        () => mockApiClient.get('/api/movies/popular'),
      ).thenAnswer((_) async => movieJson);

      final movies = await realHomeRepo.getPopularMovies();

      expect(movies.length, 1);
      expect(movies[0].title, 'Popular Movie');
    });

    test('HomeRepository.getPopularTV returns parsed TV shows', () async {
      final tvJson = {
        'results': [
          {
            'id': 3,
            'name': 'Popular Show',
            'vote_average': 8.5,
            'poster_path': '/show.jpg',
            'first_air_date': '2024-01-01',
          },
        ],
      };

      when(
        () => mockApiClient.get('/api/tv/popular'),
      ).thenAnswer((_) async => tvJson);

      final shows = await realTVRepo.getPopularTV();

      expect(shows.length, 1);
      expect(shows[0].name, 'Popular Show');
    });
  });
}
