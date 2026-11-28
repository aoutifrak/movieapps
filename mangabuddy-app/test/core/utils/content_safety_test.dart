import 'package:flutter_test/flutter_test.dart';
import 'package:mangabuddy/core/utils/date_text.dart';
import 'package:mangabuddy/core/utils/image_url_builder.dart';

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
    test('rejects empty, malformed, and external paths', () {
      for (final path in <String?>[
        null,
        '',
        '   ',
        'poster.jpg',
        '/',
        '//poster.jpg',
        '/poster image.jpg',
        'https://example.com/poster.jpg',
      ]) {
        expect(ImageUrlBuilder.poster(path), isNull, reason: path);
      }
    });
    test('accepts only project raw GitHub assets', () {
      const url =
          'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/assets/poster.jpg';
      expect(ImageUrlBuilder.poster(url), url);
    });
  });
}
