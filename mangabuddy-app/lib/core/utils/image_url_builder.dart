class ImageUrlBuilder {
  static const String _rawPrefix =
      'https://raw.githubusercontent.com/aoutifrak/movieapps/main/movie-app-config/';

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
    if (value == null || value.isEmpty) return null;
    final uri = Uri.tryParse(value);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host != 'raw.githubusercontent.com' ||
        !value.startsWith(_rawPrefix))
      return null;
    return value;
  }
}
