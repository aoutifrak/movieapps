import 'package:freezed_annotation/freezed_annotation.dart';

part 'tv_show.freezed.dart';
part 'tv_show.g.dart';

@freezed
sealed class TVShow with _$TVShow {
  const factory TVShow({
    required int id,
    required String name,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'backdrop_path') String? backdropPath,
    @JsonKey(name: 'first_air_date') String? firstAirDate,
    @JsonKey(name: 'vote_average') @Default(0.0) num voteAverage,
    String? overview,
    @JsonKey(name: 'genre_ids') @Default([]) List<int> genreIds,
  }) = _TVShow;

  factory TVShow.fromJson(Map<String, dynamic> json) => _$TVShowFromJson(json);
}
