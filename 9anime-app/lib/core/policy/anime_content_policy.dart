const int animeAnimationGenreId = 16;
const String animeOriginalLanguage = 'ja';

/// Central TMDB policy for the 9Anime catalog.
class AnimeContentPolicy {
  const AnimeContentPolicy._();

  static bool isAnimeMap(Map<Object?, Object?> item) {
    return item['original_language'] == animeOriginalLanguage &&
        _genreIds(item).contains(animeAnimationGenreId);
  }

  static List<Map<String, dynamic>> filterAnimeMaps(dynamic values) {
    if (values is! List) return const [];
    return values
        .whereType<Map<Object?, Object?>>()
        .where(isAnimeMap)
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  static Map<String, dynamic> filterAnimeResponse(
    Map<String, dynamic> response,
  ) {
    return {...response, 'results': filterAnimeMaps(response['results'])};
  }

  static void requireAnimeDetail(
    Map<String, dynamic> detail, {
    required String mediaType,
  }) {
    final genres = detail['genres'];
    final hasAnimationGenre =
        genres is List &&
        genres.whereType<Map<Object?, Object?>>().any(
          (genre) => genre['id'] == animeAnimationGenreId,
        );
    if (!hasAnimationGenre ||
        detail['original_language'] != animeOriginalLanguage) {
      throw StateError(
        'TMDB $mediaType detail is not a Japanese animation title',
      );
    }
  }

  static Map<String, dynamic> categoryQuery({
    required String mediaType,
    required String category,
    int page = 1,
    int? genreId,
    DateTime? now,
  }) {
    final query = <String, dynamic>{
      'with_genres': _genres(genreId),
      'with_original_language': animeOriginalLanguage,
      'sort_by': _sortBy(mediaType, category),
      'page': page,
    };
    final today = _date(now ?? DateTime.now());
    final categoryKey = category.replaceAll('-', '_');

    if (mediaType == 'movie') {
      switch (categoryKey) {
        case 'top_rated':
          query['vote_count.gte'] = 50;
        case 'upcoming':
          query['primary_release_date.gte'] = today;
        case 'now_playing':
          query['primary_release_date.gte'] = _date(
            (now ?? DateTime.now()).subtract(const Duration(days: 90)),
          );
          query['primary_release_date.lte'] = today;
      }
    } else {
      switch (categoryKey) {
        case 'top_rated':
          query['vote_count.gte'] = 50;
        case 'airing_today':
          query['first_air_date.gte'] = today;
          query['first_air_date.lte'] = today;
        case 'on_the_air':
          query['first_air_date.gte'] = _date(
            (now ?? DateTime.now()).subtract(const Duration(days: 30)),
          );
          query['first_air_date.lte'] = _date(
            (now ?? DateTime.now()).add(const Duration(days: 30)),
          );
      }
    }
    return query;
  }

  static String _genres(int? genreId) {
    if (genreId == null || genreId == animeAnimationGenreId) {
      return '$animeAnimationGenreId';
    }
    return '$animeAnimationGenreId,$genreId';
  }

  static String _sortBy(String mediaType, String category) {
    final categoryKey = category.replaceAll('-', '_');
    if (mediaType == 'movie') {
      return switch (categoryKey) {
        'top_rated' => 'vote_average.desc',
        'upcoming' => 'primary_release_date.asc',
        _ => 'popularity.desc',
      };
    }
    return switch (categoryKey) {
      'top_rated' => 'vote_average.desc',
      'airing_today' || 'on_the_air' => 'first_air_date.desc',
      _ => 'popularity.desc',
    };
  }

  static List<int> _genreIds(Map<Object?, Object?> item) {
    final raw = item['genre_ids'];
    if (raw is! List) return const [];
    return raw.whereType<num>().map((id) => id.toInt()).toList();
  }

  static String _date(DateTime value) {
    final date = value.toUtc();
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }
}
