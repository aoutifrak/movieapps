class ImageUrlBuilder {
  static const String _baseUrl = 'https://image.tmdb.org/t/p';

  static String? poster(String? path, {String size = 'w342'}) {
    return _build(path, size);
  }

  static String? backdrop(String? path, {String size = 'w780'}) {
    return _build(path, size);
  }

  static String? profile(String? path, {String size = 'w185'}) {
    return _build(path, size);
  }

  static String? _build(String? path, String size) {
    final value = path?.trim();
    if (value == null ||
        value.isEmpty ||
        value == '/' ||
        !value.startsWith('/') ||
        value.startsWith('//') ||
        value.contains(RegExp(r'\s')) ||
        value.contains('://')) {
      return null;
    }

    return '$_baseUrl/$size$value';
  }
}
