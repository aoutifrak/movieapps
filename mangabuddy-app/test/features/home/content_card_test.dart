import 'package:flutter_test/flutter_test.dart';
import 'package:mangabuddy/core/models/movie.dart';
import 'package:mangabuddy/core/models/tv_show.dart';
import 'package:mangabuddy/features/home/widgets/content_card.dart';

void main() {
  group('ContentCard.movie year', () {
    test('handles null, empty, and short release dates', () {
      for (final releaseDate in <String?>[null, '', '202']) {
        final card = ContentCard.movie(
          Movie(id: 1, title: 'Movie', releaseDate: releaseDate),
        );

        expect(card.year, isNull);
      }
    });

    test('extracts the year from a valid release date', () {
      final card = ContentCard.movie(
        const Movie(id: 1, title: 'Movie', releaseDate: '2024-01-01'),
      );

      expect(card.year, '2024');
    });
  });

  group('ContentCard.tvShow year', () {
    test('handles null, empty, and short first air dates', () {
      for (final firstAirDate in <String?>[null, '', '202']) {
        final card = ContentCard.tvShow(
          TVShow(id: 1, name: 'Show', firstAirDate: firstAirDate),
        );

        expect(card.year, isNull);
      }
    });

    test('extracts the year from a valid first air date', () {
      final card = ContentCard.tvShow(
        const TVShow(id: 1, name: 'Show', firstAirDate: '2024-01-01'),
      );

      expect(card.year, '2024');
    });
  });
}
