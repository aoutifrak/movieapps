// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tv_show.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TVShow _$TVShowFromJson(Map<String, dynamic> json) => _TVShow(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  posterPath: json['poster_path'] as String?,
  backdropPath: json['backdrop_path'] as String?,
  firstAirDate: json['first_air_date'] as String?,
  voteAverage: json['vote_average'] as num? ?? 0.0,
  overview: json['overview'] as String?,
  genreIds:
      (json['genre_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [],
);

Map<String, dynamic> _$TVShowToJson(_TVShow instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'poster_path': instance.posterPath,
  'backdrop_path': instance.backdropPath,
  'first_air_date': instance.firstAirDate,
  'vote_average': instance.voteAverage,
  'overview': instance.overview,
  'genre_ids': instance.genreIds,
};
