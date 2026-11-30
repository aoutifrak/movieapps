class WatchUrlBuilder {
  static String _normalizeBase(String baseUrl) {
    var base = baseUrl.trim().replaceAll(RegExp(r'/+$'), '');
    if (base.isEmpty) throw const FormatException('Watch base URL is empty');
    if (base.endsWith('/api')) base = base.substring(0, base.length - 4);
    if (base.contains('/api/'))
      base = base.replaceAll('/api/', '/').replaceAll(RegExp(r'/+$'), '');
    if (!base.endsWith('/embed')) base = '$base/embed';
    return base;
  }

  static String movieUrl(String baseUrl, int movieId) =>
      '${_normalizeBase(baseUrl)}/movie/$movieId';
  static String tvEpisodeUrl(
    String baseUrl,
    int tvId,
    int season,
    int episode,
  ) => '${_normalizeBase(baseUrl)}/tv/$tvId/$season-$episode';
}
