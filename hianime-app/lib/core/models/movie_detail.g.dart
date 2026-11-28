// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MovieDetail _$MovieDetailFromJson(Map<String, dynamic> json) => _MovieDetail(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  originalTitle: json['original_title'] as String?,
  posterPath: json['poster_path'] as String?,
  backdropPath: json['backdrop_path'] as String?,
  releaseDate: json['release_date'] as String?,
  voteAverage: json['vote_average'] as num? ?? 0.0,
  voteCount: (json['vote_count'] as num?)?.toInt() ?? 0,
  runtime: (json['runtime'] as num?)?.toInt() ?? 0,
  overview: json['overview'] as String? ?? '',
  genres:
      (json['genres'] as List<dynamic>?)
          ?.map((e) => Genre.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  originalLanguage: json['original_language'] as String?,
  status: json['status'] as String?,
  productionCountries:
      json['production_countries'] as List<dynamic>? ?? const [],
  productionCompanies:
      json['production_companies'] as List<dynamic>? ?? const [],
);

Map<String, dynamic> _$MovieDetailToJson(_MovieDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'original_title': instance.originalTitle,
      'poster_path': instance.posterPath,
      'backdrop_path': instance.backdropPath,
      'release_date': instance.releaseDate,
      'vote_average': instance.voteAverage,
      'vote_count': instance.voteCount,
      'runtime': instance.runtime,
      'overview': instance.overview,
      'genres': instance.genres,
      'original_language': instance.originalLanguage,
      'status': instance.status,
      'production_countries': instance.productionCountries,
      'production_companies': instance.productionCompanies,
    };
