class ImageUrlBuilder {
  static const String _base = 'https://image.tmdb.org/t/p';
  static String? poster(String? path, {String size = 'w342'}) =>
      _build(path, size);
  static String? backdrop(String? path, {String size = 'w780'}) =>
      _build(path, size);
  static String? profile(String? path, {String size = 'w185'}) =>
      _build(path, size);
  static String? _build(String? path, String size) {
    final value = path?.trim();
    if (value == null || value.isEmpty || !value.startsWith('/')) return null;
    if (!RegExp(r'^(w[0-9]+|original)$').hasMatch(size)) return null;
    return '$_base/$size$value';
  }
}
