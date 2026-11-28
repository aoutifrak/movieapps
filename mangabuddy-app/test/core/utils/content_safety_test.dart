import 'package:mangabuddy/core/utils/date_text.dart';
import 'package:mangabuddy/core/utils/image_url_builder.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DateText.year', () {
    test('returns null for missing and short dates', () {
      for (final date in <String?>[null, '', '202']) {
        expect(DateText.year(date), isNull);
      }
    });

    test('returns the first four characters for a valid date', () {
      expect(DateText.year('2024-01-01'), '2024');
    });
  });

  group('ImageUrlBuilder', () {
    test('rejects empty and malformed TMDB paths', () {
      for (final path in <String?>[
        null,
        '',
        '   ',
        'poster.jpg',
        '/',
        '//poster.jpg',
        '/poster image.jpg',
      ]) {
        expect(ImageUrlBuilder.poster(path), isNull, reason: path);
      }
    });

    test('builds a URL for a valid TMDB path', () {
      expect(
        ImageUrlBuilder.poster('/poster.jpg', size: 'w92'),
        'https://image.tmdb.org/t/p/w92/poster.jpg',
      );
    });
  });
}
