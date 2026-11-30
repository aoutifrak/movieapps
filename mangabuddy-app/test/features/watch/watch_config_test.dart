import 'package:flutter_test/flutter_test.dart';
import 'package:mangabuddy/features/watch/watch_url_builder.dart';

void main() {
  test('empty watch config fails closed', () {
    expect(() => WatchUrlBuilder.movieUrl('', 1), throwsFormatException);
  });
  test('configured watch URL preserves existing builder semantics', () {
    expect(
      WatchUrlBuilder.movieUrl('https://watch.example/api', 42),
      'https://watch.example/embed/movie/42',
    );
    expect(
      WatchUrlBuilder.tvEpisodeUrl('https://watch.example', 7, 2, 3),
      'https://watch.example/embed/tv/7/2-3',
    );
  });
}
