class FavoriteItem {
  final int id;
  final String type;
  final String title;
  final String? posterPath;
  final DateTime addedAt;

  FavoriteItem({
    required this.id,
    required this.type,
    required this.title,
    this.posterPath,
    required this.addedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'title': title,
    'posterPath': posterPath,
    'addedAt': addedAt.toIso8601String(),
  };

  factory FavoriteItem.fromJson(Map<String, dynamic> json) => FavoriteItem(
    id: json['id'] as int,
    type: json['type'] as String,
    title: json['title'] as String,
    posterPath: json['posterPath'] as String?,
    addedAt: DateTime.parse(json['addedAt'] as String),
  );

  String get key => '${type}_$id';
}
