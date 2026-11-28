import 'package:flutter_test/flutter_test.dart';
import 'package:mangabuddy/features/movies/data/movies_repository.dart';

void main() {
  test(
    'movie repository does not request external APIs without a catalog client',
    () async {
      final repository = MoviesRepository();
      expect(await repository.getAnimeByCategory('popular'), {
        'results': <dynamic>[],
        'total_pages': 0,
      });
    },
  );
}
