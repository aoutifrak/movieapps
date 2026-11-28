import 'package:flutter_test/flutter_test.dart';
import 'package:mangabuddy/features/home/data/home_repository.dart';
import 'package:mangabuddy/features/tv/data/tv_repository.dart';

void main() {
  test(
    'home and series repositories return empty results without a catalog client',
    () async {
      expect(await HomeRepository().getTrendingMovies(), isEmpty);
      expect(await TVRepository().getPopularTV(), isEmpty);
    },
  );
}
