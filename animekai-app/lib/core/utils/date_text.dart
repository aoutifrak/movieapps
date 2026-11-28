class DateText {
  const DateText._();

  static String? year(String? date) {
    if (date == null || date.length < 4) return null;
    return date.substring(0, 4);
  }
}
