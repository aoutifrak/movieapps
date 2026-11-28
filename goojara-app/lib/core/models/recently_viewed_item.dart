class RecentlyViewedItem {
  final int id;
  final String type;
  final String title;
  final String? posterPath;
  final DateTime viewedAt;

  RecentlyViewedItem({
    required this.id,
    required this.type,
    required this.title,
    this.posterPath,
    required this.viewedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'title': title,
    'posterPath': posterPath,
    'viewedAt': viewedAt.toIso8601String(),
  };

  factory RecentlyViewedItem.fromJson(Map<String, dynamic> json) =>
      RecentlyViewedItem(
        id: json['id'] as int,
        type: json['type'] as String,
        title: json['title'] as String,
        posterPath: json['posterPath'] as String?,
        viewedAt: DateTime.parse(json['viewedAt'] as String),
      );

  String get key => '${type}_$id';
}
