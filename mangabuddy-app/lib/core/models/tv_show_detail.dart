import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mangabuddy/core/models/genre.dart';

part 'tv_show_detail.freezed.dart';
part 'tv_show_detail.g.dart';

@freezed
sealed class TVShowDetail with _$TVShowDetail {
  const factory TVShowDetail({
    required int id,
    required String name,
    @JsonKey(name: 'original_name') String? originalName,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'backdrop_path') String? backdropPath,
    @JsonKey(name: 'first_air_date') String? firstAirDate,
    @JsonKey(name: 'last_air_date') String? lastAirDate,
    @JsonKey(name: 'number_of_seasons') @Default(0) int numberOfSeasons,
    @JsonKey(name: 'number_of_episodes') @Default(0) int numberOfEpisodes,
    @JsonKey(name: 'vote_average') @Default(0.0) num voteAverage,
    @JsonKey(name: 'vote_count') @Default(0) int voteCount,
    @Default('') String overview,
    @Default([]) List<Genre> genres,
    @JsonKey(name: 'original_language') String? originalLanguage,
    String? status,
    @Default([]) List<dynamic> networks,
  }) = _TVShowDetail;

  factory TVShowDetail.fromJson(Map<String, dynamic> json) =>
      _$TVShowDetailFromJson(json);
}
