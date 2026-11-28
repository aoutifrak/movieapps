import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_result.freezed.dart';
part 'search_result.g.dart';

@freezed
sealed class SearchResult with _$SearchResult {
  const factory SearchResult.movie({
    required int id,
    required String title,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'release_date') String? releaseDate,
    @JsonKey(name: 'vote_average') @Default(0.0) double voteAverage,
    String? overview,
  }) = SearchResultMovie;

  const factory SearchResult.tv({
    required int id,
    required String name,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'first_air_date') String? firstAirDate,
    @JsonKey(name: 'vote_average') @Default(0.0) double voteAverage,
    String? overview,
  }) = SearchResultTV;

  const factory SearchResult.person({
    required int id,
    required String name,
    @JsonKey(name: 'profile_path') String? profilePath,
    @JsonKey(name: 'known_for_department') String? knownForDepartment,
  }) = SearchResultPerson;

  factory SearchResult.fromJson(Map<String, dynamic> json) =>
      _$SearchResultFromJson(json);
}

SearchResult searchResultFromJson(Map<String, dynamic> json) {
  final mediaType = json['media_type'] as String?;
  switch (mediaType) {
    case 'movie':
      return SearchResultMovie.fromJson(json);
    case 'tv':
      return SearchResultTV.fromJson(json);
    case 'person':
      return SearchResultPerson.fromJson(json);
    default:
      return SearchResultMovie.fromJson(json);
  }
}
