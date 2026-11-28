import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mangabuddy/core/models/genre.dart';

part 'movie_detail.freezed.dart';
part 'movie_detail.g.dart';

@freezed
sealed class MovieDetail with _$MovieDetail {
  const factory MovieDetail({
    required int id,
    required String title,
    @JsonKey(name: 'original_title') String? originalTitle,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'backdrop_path') String? backdropPath,
    @JsonKey(name: 'release_date') String? releaseDate,
    @JsonKey(name: 'vote_average') @Default(0.0) num voteAverage,
    @JsonKey(name: 'vote_count') @Default(0) int voteCount,
    @Default(0) int runtime,
    @Default('') String overview,
    @Default([]) List<Genre> genres,
    @JsonKey(name: 'original_language') String? originalLanguage,
    String? status,
    @JsonKey(name: 'production_countries')
    @Default([])
    List<dynamic> productionCountries,
    @JsonKey(name: 'production_companies')
    @Default([])
    List<dynamic> productionCompanies,
  }) = _MovieDetail;

  factory MovieDetail.fromJson(Map<String, dynamic> json) =>
      _$MovieDetailFromJson(json);
}
