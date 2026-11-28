class WatchUrlBuilder {
  static String _normalizeBase(String baseUrl) {
    var base = baseUrl.trim().replaceAll(RegExp(r'/+$'), '');
    if (base.endsWith('/api')) {
      base = base.substring(0, base.length - 4);
    }
    if (base.contains('/api/')) {
      base = base.replaceAll('/api/', '/');
      base = base.replaceAll(RegExp(r'/+$'), '');
    }
    if (!base.endsWith('/embed')) {
      base = '$base/embed';
    }
    return base;
  }

  static String movieUrl(String baseUrl, int movieId) {
    final base = _normalizeBase(baseUrl);
    return '$base/movie/$movieId';
  }

  static String tvEpisodeUrl(
    String baseUrl,
    int tvId,
    int season,
    int episode,
  ) {
    final base = _normalizeBase(baseUrl);
    return '$base/tv/$tvId/$season-$episode';
  }
}
